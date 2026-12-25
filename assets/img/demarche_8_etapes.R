# ============================================================================
# DÉMARCHE EN 8 ÉTAPES : 12 régions du Maroc, 2015-2023 (108 observations)
# Données corrigées (bd_corrigee.xlsx) ; régions dans le même ordre que W
# ============================================================================
# install.packages(c("readxl", "sf", "sp", "spdep", "spatialreg", "plm"))
library(readxl); library(sf); library(sp); library(spdep); library(spatialreg); library(plm)

setwd("C:/Users/HP/Downloads")          # adapter si besoin

# --- Préparation ------------------------------------------------------------
# Un mot propre à chaque région donne le même code 1..12 à la carte et aux données
cles <- c("tanger", "oriental", "mekn", "rabat", "mellal", "casablanca",
          "marrakech", "tafilalet", "souss", "guelmim", "hamra", "dakhla")
code_region <- function(x) sapply(tolower(iconv(x, "", "ASCII", sub = " ")),
  function(s) which(sapply(cles, grepl, x = s, fixed = TRUE)), USE.NAMES = FALSE)

d <- as.data.frame(read_excel("bd_corrigee.xlsx", sheet = 1))
names(d) <- c("Region", "Annee", "POP", "PIB", "taux_chomage")
d$Region <- factor(code_region(d$Region), labels = cles)
d <- d[d$Annee >= 2015, ]
d <- d[order(d$Annee, d$Region), ]      # empilé par année, comme W_panel
d$Annee <- factor(d$Annee)

carte <- st_read("projet/UE Maroc.shp", quiet = TRUE)
carte <- carte[carte$CNTR_CODE == "MA", ]
carte <- carte[order(code_region(carte$NUTS_NAME)), ]

# W : trois plus proches voisines, lignes normalisées à 1
W <- nb2mat(knn2nb(knearneigh(coordinates(as_Spatial(carte)), k = 3)), style = "W")
lw <- mat2listw(W, style = "W")
W_panel <- mat2listw(kronecker(diag(9), W), style = "W")   # W répétée pour 9 années

pdata <- pdata.frame(d, index = c("Region", "Annee"))
Eq <- log(PIB) ~ log(POP) + taux_chomage

#@ etape1_modele_groupe
modele_pooled <- plm(Eq, data = pdata, model = "pooling")
summary(modele_pooled)

#@ etape2_effets_fixes
modele_EF <- plm(Eq, data = pdata, model = "within", effect = "individual")
summary(modele_EF)

#@ etape2_test_fisher_regions
pFtest(modele_EF, modele_pooled)

#@ etape3_test_hausman
modele_EA <- plm(Eq, data = pdata, model = "random", effect = "individual")
phtest(modele_EF, modele_EA)

#@ etape4_test_moran
set.seed(1)
logPIB_2022 <- log(d$PIB[d$Annee == 2022])
moran.mc(logPIB_2022, lw, nsim = 9999)

#@ etape4_carte_PIB_2022
carte$PIB_2022 <- d$PIB[d$Annee == 2022] / 1000
png("etape4_carte_PIB_2022.png", width = 1200, height = 1100, res = 150)
plot(carte["PIB_2022"], main = "PIB régional en 2022 (milliards de DH)",
     breaks = c(0, 50, 100, 150, 250, 450), pal = hcl.colors(5, "Blues", rev = TRUE))
dev.off()

#@ etape5_tests_LM
EF <- lm(log(PIB) ~ log(POP) + taux_chomage + Region, data = d)
summary(lm.RStests(EF, W_panel, test = c("RSlag", "RSerr", "adjRSlag", "adjRSerr")))

#@ etape6_SAR
SAR <- lagsarlm(formula(EF), data = d, listw = W_panel)
coef(summary(SAR))[c("log(POP)", "taux_chomage"), ]
LR1.Sarlm(SAR)

#@ etape6_SEM
SEM <- errorsarlm(formula(EF), data = d, listw = W_panel)
coef(summary(SEM))[c("log(POP)", "taux_chomage"), ]
LR1.Sarlm(SEM)

#@ etape6_SARAR
SARAR <- sacsarlm(formula(EF), data = d, listw = W_panel)
data.frame(Estimate = c(SARAR$rho, SARAR$lambda),
           Std.Error = c(SARAR$rho.se, SARAR$lambda.se))

#@ etape6_comparaison_AIC
AIC(EF, SEM, SAR, SARAR)

#@ etape7_test_fisher_annees
modele_EF2 <- plm(Eq, data = pdata, model = "within", effect = "twoways")
pFtest(modele_EF2, modele_EF)

#@ etape7_modeles_spatiaux_effets_annuels
EF2 <- lm(log(PIB) ~ log(POP) + taux_chomage + Region + Annee, data = d)
SAR2 <- lagsarlm(formula(EF2), data = d, listw = W_panel)
SEM2 <- errorsarlm(formula(EF2), data = d, listw = W_panel)
SARAR2 <- sacsarlm(formula(EF2), data = d, listw = W_panel)
c(SAR2$rho, SEM2$lambda)
c(SARAR2$rho, SARAR2$lambda)

#@ etape7_tests_LR
LR1.Sarlm(SAR2)
LR1.Sarlm(SEM2)
LR.Sarlm(SARAR2, EF2)

#@ etape7_comparaison_AIC
AIC(EF2, SEM2, SAR2, SARAR2)

#@ etape8_modele_final
summary(modele_EF2)

#@ limite_modeles_durbin
SDM  <- lagsarlm(formula(EF2), data = d, listw = W_panel, Durbin = ~ log(POP) + taux_chomage)
SDEM <- errorsarlm(formula(EF2), data = d, listw = W_panel, Durbin = ~ log(POP) + taux_chomage)
AIC(EF2, SDM, SDEM)
coef(summary(SDEM))[c("log(POP)", "lag.log(POP)"), ]
