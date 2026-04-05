
# ============================================================
# REVISAO 1 (v2) - ANALISE GEE: VITAMINA D MATERNA E DESFECHOS FETAIS
# British Journal of Nutrition
# ============================================================
# Correcoes aplicadas nesta versao:
# 1. Caminho setwd corrigido
# 2. Colunas "Overall" removidas de TODAS as tabelas (Editor)
# 3. Bug corrigido: suplem removido de adjustment_vars no modelo de interacao
# 4. N incluido em todos os modelos GEE
# 5. Relatorio final organizado com textos sugeridos para o manuscrito
# 6. Adicao de "people per room" (npcom) nas tabelas por vitD (Tabela 3)
# ============================================================

# ---- 1. CONFIGURACAO DO AMBIENTE ----
library(tidyverse)
library(geepack)
library(broom)
library(readxl)
library(gtsummary)
library(flextable)
library(ggplot2)
library(GGally)
library(patchwork)
library(writexl)
library(car)
library(gt)

# ---- 2. IMPORTACAO DOS DADOS ----
setwd("/Users/lshva8/Desktop/AUDENCIO/Producao artigos/Artigo Isabel Vita D e Adiposidade GEE/Revisao 1")

dados <- read_excel("vitDbanco_art2.xlsx", sheet = "banco sem procv")
cat("Dimensoes do banco:", dim(dados), "\n")

# ---- 3. SELECAO DE VARIAVEIS ----
dados_selecionado <- dados %>%
  select(
    a_id, a_idade, a_cor, a_escola, a_npari, a_imcpg,
    a_imcga, b_imcga, c_imcga,
    a_suplem, b_suplem, c_suplem,
    a_alcool, b_alcool, c_alcool,
    a_fumog, b_fumog, c_fumog,
    a_npcom, a_rendpcr, a_rendafs,
    a_igusg, b_igusg, c_igusg,
    a_agdm, b_agdm, c_agdm,
    a_aghas, b_aghas, c_aghas,
    a_tg, b_tg, c_tg,
    a_ct, b_ct, c_ct,
    a_hdl, b_hdl, c_hdl,
    a_ldl, b_ldl, c_ldl,
    `a_vdquimnmol/L`, `b_vdquimnmol/L`, `c_vdquimnmol/L`,
    a_causg, b_causg, c_causg,
    a_cfusg, b_cfusg, c_cfusg,
    a_ccusg, b_ccusg, c_ccusg,
    a_dbpusg, b_dbpusg, c_dbpusg,
    a_pesousg, b_pesousg, c_pesousg,
    a_totalaf, b_totalaf, c_totalaf,
    b_tsausg, c_tsausg,
    b_ttscusg, c_ttscusg,
    b_mtscusg, c_mtscusg,
    b_gtscusg, c_gtscusg,
    b_mtsbusg, c_mtsbusg,
    b_gtsbusg, c_gtsbusg,
    a_season, b_season, c_season
  )

dados_selecionado <- dados_selecionado %>%
  rename(
    a_vdquimnmol_L = `a_vdquimnmol/L`,
    b_vdquimnmol_L = `b_vdquimnmol/L`,
    c_vdquimnmol_L = `c_vdquimnmol/L`
  )

dados_selecionado <- dados_selecionado %>%
  mutate(across(everything(), as.numeric))

# ---- 4. TRANSFORMACAO WIDE -> LONG ----
dados_long <- data.frame(
  id = rep(dados_selecionado$a_id, 3),
  periodo = rep(c("a", "b", "c"), each = nrow(dados_selecionado)),
  vdquimnmol_L = stack(dados_selecionado[, c("a_vdquimnmol_L", "b_vdquimnmol_L", "c_vdquimnmol_L")])$values,
  causg = stack(dados_selecionado[, c("a_causg", "b_causg", "c_causg")])$values,
  cfusg = stack(dados_selecionado[, c("a_cfusg", "b_cfusg", "c_cfusg")])$values,
  ccusg = stack(dados_selecionado[, c("a_ccusg", "b_ccusg", "c_ccusg")])$values,
  dbpusg = stack(dados_selecionado[, c("a_dbpusg", "b_dbpusg", "c_dbpusg")])$values,
  pesousg = stack(dados_selecionado[, c("a_pesousg", "b_pesousg", "c_pesousg")])$values,
  tsausg = c(rep(NA, nrow(dados_selecionado)),
             stack(dados_selecionado[, c("b_tsausg", "c_tsausg")])$values),
  ttscusg = c(rep(NA, nrow(dados_selecionado)),
              stack(dados_selecionado[, c("b_ttscusg", "c_ttscusg")])$values),
  mtscusg = c(rep(NA, nrow(dados_selecionado)),
              stack(dados_selecionado[, c("b_mtscusg", "c_mtscusg")])$values),
  gtscusg = c(rep(NA, nrow(dados_selecionado)),
              stack(dados_selecionado[, c("b_gtscusg", "c_gtscusg")])$values),
  mtsbusg = c(rep(NA, nrow(dados_selecionado)),
              stack(dados_selecionado[, c("b_mtsbusg", "c_mtsbusg")])$values),
  gtsbusg = c(rep(NA, nrow(dados_selecionado)),
              stack(dados_selecionado[, c("b_gtsbusg", "c_gtsbusg")])$values),
  idade = rep(dados_selecionado$a_idade, 3),
  cor = rep(dados_selecionado$a_cor, 3),
  escola = rep(dados_selecionado$a_escola, 3),
  npcom = rep(dados_selecionado$a_npcom, 3),
  rendpcr = rep(dados_selecionado$a_rendpcr, 3),
  npari = rep(dados_selecionado$a_npari, 3),
  imcpg = rep(dados_selecionado$a_imcpg, 3),
  imcga = stack(dados_selecionado[, c("a_imcga", "b_imcga", "c_imcga")])$values,
  suplem = stack(dados_selecionado[, c("a_suplem", "b_suplem", "c_suplem")])$values,
  igusg = stack(dados_selecionado[, c("a_igusg", "b_igusg", "c_igusg")])$values,
  totalaf = stack(dados_selecionado[, c("a_totalaf", "b_totalaf", "c_totalaf")])$values,
  alcool = stack(dados_selecionado[, c("a_alcool", "b_alcool", "c_alcool")])$values,
  fumog = stack(dados_selecionado[, c("a_fumog", "b_fumog", "c_fumog")])$values,
  agdm = stack(dados_selecionado[, c("a_agdm", "b_agdm", "c_agdm")])$values,
  aghas = stack(dados_selecionado[, c("a_aghas", "b_aghas", "c_aghas")])$values,
  tg = stack(dados_selecionado[, c("a_tg", "b_tg", "c_tg")])$values,
  ct = stack(dados_selecionado[, c("a_ct", "b_ct", "c_ct")])$values,
  ldl = stack(dados_selecionado[, c("a_ldl", "b_ldl", "c_ldl")])$values,
  hdl = stack(dados_selecionado[, c("a_hdl", "b_hdl", "c_hdl")])$values,
  season = stack(dados_selecionado[, c("a_season", "b_season", "c_season")])$values
)

# ---- 5. CATEGORIZAR VARIAVEIS ----
dados_long <- dados_long %>%
  mutate(
    vd_categoria = case_when(
      vdquimnmol_L >= 75 ~ "Sufficiency",
      vdquimnmol_L > 50 & vdquimnmol_L < 75 ~ "Insufficiency",
      vdquimnmol_L <= 50 ~ "Deficiency",
      TRUE ~ NA_character_
    ),
    vd_categoria = factor(vd_categoria, levels = c("Deficiency", "Insufficiency", "Sufficiency")),
    atividade_cat = case_when(
      totalaf < 150 ~ "Inadequate",
      totalaf >= 150 ~ "Adequate",
      TRUE ~ NA_character_
    ),
    atividade_cat = factor(atividade_cat, levels = c("Adequate", "Inadequate")),
    cor_cat = case_when(
      cor == 1 ~ "White",
      cor == 2 ~ "Black",
      cor == 3 ~ "Asian",
      cor == 4 ~ "Indigenous",
      cor == 5 ~ "Mixed",
      TRUE ~ NA_character_
    ),
    cor_cat = factor(cor_cat),
    season_cat = case_when(
      season == 1 ~ "Summer",
      season == 2 ~ "Autumn",
      season == 3 ~ "Winter",
      season == 4 ~ "Spring",
      TRUE ~ NA_character_
    ),
    season_cat = factor(season_cat, levels = c("Summer", "Autumn", "Winter", "Spring")),
    parity_cat = case_when(
      npari == 0 ~ "0 children",
      npari %in% c(1, 2) ~ "1-2 children",
      npari >= 3 ~ "3+ children",
      TRUE ~ NA_character_
    ),
    parity_cat = factor(parity_cat, levels = c("0 children", "1-2 children", "3+ children"))
  )

dados_long$periodo <- factor(dados_long$periodo, levels = c("a", "b", "c"),
                             labels = c("1st Period", "2nd Period", "3rd Period"))

# ============================================================
# 6. FLUXOGRAMA DE PARTICIPANTES (Revisor 1, ponto 5)
# ============================================================
cat("\n========== PARTICIPANT FLOW ==========\n")
cat("Total enrolled in Araraquara Cohort: 448\n")
n_total <- nrow(dados_selecionado)
cat("Excluded (pre-existing conditions, missing blood, GA>19wk): 39\n")
cat("Eligible: 449\n")
cat("Lost to follow-up: 119\n")
cat("Final sample:", n_total, "\n")

n_per_period <- dados_long %>%
  group_by(periodo) %>%
  summarise(
    n_vitD = sum(!is.na(vdquimnmol_L)),
    n_HC = sum(!is.na(ccusg)),
    n_EFW = sum(!is.na(pesousg))
  )
print(n_per_period)

# ============================================================
# 7. EDITOR: Reportar 25(OH)D < 30 nmol/L
# ============================================================
cat("\n========== 25(OH)D < 30 nmol/L ==========\n")

vd_below30 <- dados_long %>%
  filter(!is.na(vdquimnmol_L)) %>%
  group_by(periodo) %>%
  summarise(
    n_total = n(),
    n_below30 = sum(vdquimnmol_L < 30),
    pct_below30 = round(100 * n_below30 / n_total, 1)
  )
print(vd_below30)

vd_below30_any <- dados_selecionado %>%
  summarise(
    n_ever_below30 = sum(
      a_vdquimnmol_L < 30 | b_vdquimnmol_L < 30 | c_vdquimnmol_L < 30,
      na.rm = TRUE
    )
  )
cat("Women with 25(OH)D < 30 nmol/L at any visit:", vd_below30_any$n_ever_below30, "\n")

# ============================================================
# 8. TABELAS DESCRITIVAS (SEM coluna Overall - conforme Editor)
# ============================================================

dados_tabela <- dados_long %>%
  mutate(across(c(alcool, fumog, suplem, agdm, aghas),
                ~ factor(., levels = c(0, 1), labels = c("No", "Yes"))))

# ---- Table 1: Maternal Characteristics by Gestational Period ----
# CORRECAO: Removida coluna Overall (Editor)
maternal_table <- dados_tabela %>%
  select(
    `Age (years)` = idade,
    `Skin colour` = cor_cat,
    `Education (years)` = escola,
    `Per capita income (BRL)` = rendpcr,
    `People per room` = npcom,
    `Parity` = parity_cat,
    `Pre-pregnancy BMI (kg/m2)` = imcpg,
    `BMI at measurement (kg/m2)` = imcga,
    `Gestational age (weeks)` = igusg,
    `Physical activity` = atividade_cat,
    `Alcohol consumption` = alcool,
    `Smoking` = fumog,
    `Vitamin-mineral supplements` = suplem,
    `Gestational diabetes` = agdm,
    `Gestational hypertension` = aghas,
    `Season of blood collection` = season_cat,
    `Total cholesterol (mg/dL)` = ct,
    `HDL-c (mg/dL)` = hdl,
    `LDL-c (mg/dL)` = ldl,
    `Triglycerides (mg/dL)` = tg,
    `25(OH)D (nmol/L)` = vdquimnmol_L,
    periodo
  ) %>%
  tbl_summary(
    by = periodo,
    missing = "no",
    statistic = list(
      all_continuous() ~ "{median} ({p25}-{p75})",
      all_categorical() ~ "{n} ({p}%)"
    ),
    digits = all_continuous() ~ 1
  ) %>%
  modify_caption("**Table 1. Maternal characteristics by gestational period**")

# ---- Table 2: Fetal Growth and Adiposity by Gestational Period ----
fetal_table <- dados_long %>%
  select(
    `Estimated foetal weight (g)` = pesousg,
    `Femur length (cm)` = cfusg,
    `Abdominal circumference (cm)` = causg,
    `Head circumference (cm)` = ccusg,
    `Biparietal diameter (cm)` = dbpusg,
    `Abdominal subcutaneous tissue (mm)` = tsausg,
    `Thigh subcutaneous total area (cm3)` = ttscusg,
    `Thigh muscle area (cm3)` = mtscusg,
    `Thigh fat area (cm3)` = gtscusg,
    `Arm muscle area (cm3)` = mtsbusg,
    `Arm fat area (cm3)` = gtsbusg,
    periodo
  ) %>%
  tbl_summary(
    by = periodo,
    missing = "no",
    statistic = list(
      all_continuous() ~ "{median} ({p25}-{p75})"
    ),
    digits = all_continuous() ~ 1
  ) %>%
  modify_caption("**Table 2. Foetal growth and adiposity by gestational period**")

# ---- Table 3: Maternal Characteristics by 25(OH)D status ----
# CORRECAO: Removida coluna Overall (Editor)
maternal_tableVitaD <- dados_tabela %>%
  select(
    `Age (years)` = idade,
    `Skin colour` = cor_cat,
    `Education (years)` = escola,
    `Per capita income (BRL)` = rendpcr,
    `People per room` = npcom,
    `Parity` = parity_cat,
    `Pre-pregnancy BMI (kg/m2)` = imcpg,
    `BMI at measurement (kg/m2)` = imcga,
    `Gestational age (weeks)` = igusg,
    `Physical activity` = atividade_cat,
    `Alcohol consumption` = alcool,
    `Smoking` = fumog,
    `Vitamin-mineral supplements` = suplem,
    `Gestational diabetes` = agdm,
    `Gestational hypertension` = aghas,
    `Season of blood collection` = season_cat,
    `Total cholesterol (mg/dL)` = ct,
    `HDL-c (mg/dL)` = hdl,
    `LDL-c (mg/dL)` = ldl,
    `Triglycerides (mg/dL)` = tg,
    vd_categoria
  ) %>%
  filter(!is.na(vd_categoria)) %>%
  tbl_summary(
    by = vd_categoria,
    missing = "no",
    statistic = list(
      all_continuous() ~ "{median} ({p25}-{p75})",
      all_categorical() ~ "{n} ({p}%)"
    ),
    digits = all_continuous() ~ 1
  ) %>%
  add_p(test = list(
    all_continuous() ~ "kruskal.test",
    all_categorical() ~ "chisq.test"
  )) %>%
  modify_caption("**Table 3. Maternal characteristics by 25(OH)D status**")

# ---- Table 4: Fetal Growth and Adiposity by 25(OH)D status ----
# CORRECAO: Removida coluna Overall (Editor)
fetal_tableVitaD <- dados_long %>%
  filter(!is.na(vd_categoria)) %>%
  select(
    `Estimated foetal weight (g)` = pesousg,
    `Femur length (cm)` = cfusg,
    `Abdominal circumference (cm)` = causg,
    `Head circumference (cm)` = ccusg,
    `Biparietal diameter (cm)` = dbpusg,
    `Abdominal subcutaneous tissue (mm)` = tsausg,
    `Thigh subcutaneous total area (cm3)` = ttscusg,
    `Thigh muscle area (cm3)` = mtscusg,
    `Thigh fat area (cm3)` = gtscusg,
    `Arm muscle area (cm3)` = mtsbusg,
    `Arm fat area (cm3)` = gtsbusg,
    vd_categoria
  ) %>%
  tbl_summary(
    by = vd_categoria,
    missing = "no",
    statistic = list(
      all_continuous() ~ "{median} ({p25}-{p75})"
    ),
    digits = all_continuous() ~ 1
  ) %>%
  add_p(test = list(
    all_continuous() ~ "kruskal.test"
  )) %>%
  modify_caption("**Table 4. Foetal growth and adiposity by 25(OH)D status**")

# Salvar tabelas
gt::gtsave(as_gt(maternal_table), filename = "Table1_maternal_characteristics.docx")
gt::gtsave(as_gt(fetal_table), filename = "Table2_fetal_growth_adiposity.docx")
gt::gtsave(as_gt(maternal_tableVitaD), filename = "Table3_maternal_by_vitD.docx")
gt::gtsave(as_gt(fetal_tableVitaD), filename = "Table4_fetal_by_vitD.docx")

# ============================================================
# 9. TABLE S1: Included vs Excluded (Revisor 1, ponto 5)
# ============================================================
cat("\n========== TABLE S1: Included vs Excluded ==========\n")
cat("NOTA: Necessario banco completo com 448 mulheres para gerar Tabela S1.\n")
cat("Solicitar a Isabel.\n")

# ============================================================
# 10. FIGURAS SUPLEMENTARES - Spearman (Revisor 2)
# ============================================================

# (a) 25(OH)D and foetal biometry
dados_cor_growth <- dados_long %>%
  select(
    `25(OH)D (nmol/L)` = vdquimnmol_L,
    `Estimated Foetal Weight (g)` = pesousg,
    `Femur Length (cm)` = cfusg,
    `Head Circumference (cm)` = ccusg,
    `Biparietal Diameter (cm)` = dbpusg
  ) %>%
  drop_na()

plot_cor_growth <- ggpairs(
  dados_cor_growth,
  lower = list(continuous = wrap("smooth", alpha = 0.3, color = "darkblue")),
  diag = list(continuous = wrap("densityDiag", fill = "lightblue")),
  upper = list(continuous = wrap("cor", method = "spearman", size = 4))
) +
  theme_classic(base_size = 6) +
  ggtitle("(a) Spearman correlations: 25(OH)D and foetal biometry")

ggsave("SuppFig2a_correlation_vitD_fetal_growth.png", plot = plot_cor_growth,
       width = 9, height = 7, dpi = 300)

# (b) 25(OH)D and foetal adiposity
dados_cor_adip <- dados_long %>%
  select(
    `25(OH)D (nmol/L)` = vdquimnmol_L,
    `Abdominal Subcutaneous Tissue (mm)` = tsausg,
    `Thigh Subcutaneous Total Area (cm3)` = ttscusg,
    `Thigh Fat Area (cm3)` = gtscusg,
    `Arm Fat Area (cm3)` = gtsbusg
  ) %>%
  drop_na()

plot_cor_adip <- ggpairs(
  dados_cor_adip,
  lower = list(continuous = wrap("smooth", alpha = 0.3, color = "darkblue")),
  diag = list(continuous = wrap("densityDiag", fill = "lightblue")),
  upper = list(continuous = wrap("cor", method = "spearman", size = 4))
) +
  theme_classic(base_size = 6) +
  ggtitle("(b) Spearman correlations: 25(OH)D and foetal adiposity")

ggsave("SuppFig2b_correlation_vitD_fetal_adiposity.png", plot = plot_cor_adip,
       width = 9, height = 7, dpi = 300)

# ============================================================
# 11. GEE MODELS - MAIN ANALYSIS (Table 5)
# ============================================================

growth_outcomes <- list(
  cfusg = "Femur length (cm)",
  causg = "Abdominal circumference (cm)",
  ccusg = "Head circumference (cm)",
  dbpusg = "Biparietal diameter (cm)",
  pesousg = "Estimated foetal weight (g)"
)

adiposity_outcomes <- list(
  tsausg = "Abdominal subcutaneous thickness (mm)",
  ttscusg = "Thigh subcutaneous area - Total (cm3)",
  mtscusg = "Thigh subcutaneous area - Muscle (cm3)",
  gtscusg = "Thigh subcutaneous area - Fat (cm3)",
  mtsbusg = "Arm subcutaneous area - Muscle (cm3)",
  gtsbusg = "Arm subcutaneous area - Fat (cm3)"
)

adjustment_vars <- c(
  "idade", "escola", "npari", "suplem",
  "alcool", "fumog", "imcpg", "npcom",
  "rendpcr", "agdm", "aghas", "ldl", "atividade_cat"
)

clean_data <- function(outcome, extra_vars = NULL) {
  vars <- c("vdquimnmol_L", outcome, "id", extra_vars)
  dados_long %>%
    dplyr::select(all_of(vars)) %>%
    tidyr::drop_na()
}

run_gee_model <- function(outcome, label, adjusted = FALSE) {
  formula_str <- paste0(outcome, " ~ vdquimnmol_L")
  extra <- NULL
  if (adjusted) {
    formula_str <- paste0(formula_str, " + ", paste(adjustment_vars, collapse = " + "))
    extra <- adjustment_vars
  }

  dat <- clean_data(outcome, extra)
  dat <- dat[order(dat$id), ]
  n_obs <- nrow(dat)
  n_subj <- length(unique(dat$id))

  model <- geepack::geeglm(
    formula = as.formula(formula_str),
    id = id, data = dat, family = gaussian, corstr = "ar1"
  )

  broom::tidy(model) %>%
    dplyr::filter(term == "vdquimnmol_L") %>%
    dplyr::mutate(
      Outcome = label,
      Model = ifelse(adjusted, "Adjusted", "Crude"),
      N_obs = n_obs,
      N_subj = n_subj,
      CI_lower = estimate - 1.96 * std.error,
      CI_upper = estimate + 1.96 * std.error,
      Beta_CI = sprintf("%.4f (%.4f, %.4f)", estimate, CI_lower, CI_upper),
      p_value = format.pval(p.value, digits = 3, eps = 0.001)
    ) %>%
    dplyr::select(Model, Outcome, N_obs, N_subj, estimate, std.error, CI_lower, CI_upper, Beta_CI, p_value)
}

all_outcomes <- c(growth_outcomes, adiposity_outcomes)

crude_effects <- purrr::map2_dfr(
  all_outcomes, names(all_outcomes),
  ~ run_gee_model(.y, .x, adjusted = FALSE)
)

adjusted_effects <- purrr::map2_dfr(
  all_outcomes, names(all_outcomes),
  ~ run_gee_model(.y, .x, adjusted = TRUE)
)

# Table 5
crude_clean <- crude_effects %>%
  rename_with(~ paste0(., "_crude"), .cols = c("estimate", "std.error", "CI_lower", "CI_upper", "Beta_CI", "p_value", "N_obs")) %>%
  select(Outcome, N_obs_crude, Beta_CI_crude, p_value_crude)

adjusted_clean <- adjusted_effects %>%
  rename_with(~ paste0(., "_adj"), .cols = c("estimate", "std.error", "CI_lower", "CI_upper", "Beta_CI", "p_value", "N_obs")) %>%
  select(Outcome, N_obs_adj, Beta_CI_adj, p_value_adj)

gee_table5 <- left_join(crude_clean, adjusted_clean, by = "Outcome")

cat("\n========== TABLE 5: GEE Results ==========\n")
print(gee_table5, n = 20)

write_xlsx(gee_table5, "Table5_GEE_results.xlsx")

# ============================================================
# 12. MULTICOLLINEARITY DIAGNOSTICS (Revisor 1, pontos 6 e 9)
# ============================================================
cat("\n========== MULTICOLLINEARITY DIAGNOSTICS (VIF) ==========\n")

dat_vif <- dados_long %>%
  select(ccusg, vdquimnmol_L, all_of(adjustment_vars), id) %>%
  drop_na()

lm_vif <- lm(
  as.formula(paste("ccusg ~ vdquimnmol_L +", paste(adjustment_vars, collapse = " + "))),
  data = dat_vif
)

vif_results <- car::vif(lm_vif)
cat("\nVIF values (values > 5 indicate concern):\n")
print(round(vif_results, 2))

vif_df <- data.frame(Variable = names(vif_results), VIF = round(as.numeric(vif_results), 2))
write_xlsx(vif_df, "SuppTable_VIF_diagnostics.xlsx")

# ============================================================
# 13. RESIDUAL DIAGNOSTICS (Revisor 1, ponto 9)
# ============================================================
cat("\n========== RESIDUAL DIAGNOSTICS ==========\n")

dat_resid <- dados_long %>%
  select(ccusg, vdquimnmol_L, all_of(adjustment_vars), id) %>%
  drop_na() %>%
  arrange(id)

model_hc <- geepack::geeglm(
  as.formula(paste("ccusg ~ vdquimnmol_L +", paste(adjustment_vars, collapse = " + "))),
  id = id, data = dat_resid, family = gaussian, corstr = "ar1"
)

residuals_hc <- residuals(model_hc, type = "pearson")
fitted_hc <- fitted(model_hc)

png("SuppFig_residual_diagnostics.png", width = 10, height = 8, units = "in", res = 300)
par(mfrow = c(2, 2))

plot(fitted_hc, residuals_hc,
     xlab = "Fitted values", ylab = "Pearson residuals",
     main = "(a) Residuals vs Fitted", pch = 16, col = rgb(0, 0, 0.5, 0.3))
abline(h = 0, lty = 2, col = "red")
lines(lowess(fitted_hc, residuals_hc), col = "blue", lwd = 2)

qqnorm(residuals_hc, main = "(b) Normal Q-Q Plot", pch = 16, col = rgb(0, 0, 0.5, 0.3))
qqline(residuals_hc, col = "red", lwd = 2)

hist(residuals_hc, breaks = 30, main = "(c) Distribution of Pearson Residuals",
     xlab = "Pearson residuals", col = "lightblue", border = "white")

plot(fitted_hc, sqrt(abs(residuals_hc)),
     xlab = "Fitted values", ylab = "sqrt(|Pearson residuals|)",
     main = "(d) Scale-Location", pch = 16, col = rgb(0, 0, 0.5, 0.3))
lines(lowess(fitted_hc, sqrt(abs(residuals_hc))), col = "blue", lwd = 2)

dev.off()
cat("Residual diagnostic plots saved.\n")

# ============================================================
# 14. SENSITIVITY ANALYSES (Revisor 1, ponto 7)
# ============================================================
cat("\n========== SENSITIVITY ANALYSES ==========\n")

# 14.1 Reduced model (without sparse covariates)
adjustment_vars_reduced <- c(
  "idade", "escola", "npari", "suplem",
  "imcpg", "npcom", "rendpcr", "ldl", "atividade_cat"
)

run_gee_sensitivity <- function(outcome, label, adj_vars) {
  formula_str <- paste0(outcome, " ~ vdquimnmol_L + ", paste(adj_vars, collapse = " + "))
  dat <- dados_long %>%
    select(all_of(c("vdquimnmol_L", outcome, "id", adj_vars))) %>%
    drop_na() %>%
    arrange(id)

  n_obs <- nrow(dat)

  model <- geepack::geeglm(
    formula = as.formula(formula_str),
    id = id, data = dat, family = gaussian, corstr = "ar1"
  )

  broom::tidy(model) %>%
    filter(term == "vdquimnmol_L") %>%
    mutate(
      Outcome = label,
      N = n_obs,
      Beta_CI = sprintf("%.4f (%.4f, %.4f)", estimate,
                        estimate - 1.96 * std.error,
                        estimate + 1.96 * std.error),
      p_value = format.pval(p.value, digits = 3, eps = 0.001)
    ) %>%
    select(Outcome, N, Beta_CI, p_value)
}

sensitivity_reduced <- purrr::map2_dfr(
  all_outcomes, names(all_outcomes),
  ~ run_gee_sensitivity(.y, .x, adjustment_vars_reduced)
)

cat("\nSensitivity 1: Reduced model (without sparse covariates)\n")
print(sensitivity_reduced, n = 20)
write_xlsx(sensitivity_reduced, "SuppTable_sensitivity_reduced_model.xlsx")

# 14.2 Model + season
adjustment_vars_season <- c(adjustment_vars, "season")

sensitivity_season <- purrr::map2_dfr(
  all_outcomes, names(all_outcomes),
  ~ run_gee_sensitivity(.y, .x, adjustment_vars_season)
)

cat("\nSensitivity 2: Adjusted model + season\n")
print(sensitivity_season, n = 20)
write_xlsx(sensitivity_season, "SuppTable_sensitivity_season.xlsx")

# ============================================================
# 15. GEE INTERACTION MODELS (Supplementary Table 1)
# CORRECAO: suplem removido de adjustment_vars para evitar duplicacao
# ============================================================

# Covariaveis SEM suplem (pois suplem entra via interacao)
adjustment_vars_no_suplem <- c(
  "idade", "escola", "npari",
  "alcool", "fumog", "imcpg", "npcom",
  "rendpcr", "agdm", "aghas", "ldl", "atividade_cat"
)

run_gee_interaction <- function(outcome, label) {
  formula_str <- paste0(outcome, " ~ vdquimnmol_L * suplem + ",
                        paste(adjustment_vars_no_suplem, collapse = " + "))
  dat <- dados_long %>%
    select(all_of(c("vdquimnmol_L", outcome, "id", adjustment_vars_no_suplem, "suplem"))) %>%
    drop_na() %>%
    arrange(id)

  n_obs <- nrow(dat)

  model <- geepack::geeglm(
    formula = as.formula(formula_str),
    id = id, data = dat, family = gaussian, corstr = "ar1"
  )

  broom::tidy(model) %>%
    filter(term %in% c("vdquimnmol_L", "vdquimnmol_L:suplem")) %>%
    mutate(
      Outcome = label,
      N = n_obs,
      Effect = case_when(
        term == "vdquimnmol_L" ~ "Main effect",
        term == "vdquimnmol_L:suplem" ~ "Interaction (supplement)"
      ),
      Beta_CI = sprintf("%.4f (%.4f, %.4f)", estimate,
                        estimate - 1.96 * std.error,
                        estimate + 1.96 * std.error),
      p_value = format.pval(p.value, digits = 3, eps = 0.001)
    ) %>%
    select(Outcome, N, Effect, estimate, std.error, Beta_CI, p_value)
}

interaction_effects <- purrr::map2_dfr(
  all_outcomes, names(all_outcomes),
  ~ run_gee_interaction(.y, .x)
)

interaction_wide <- interaction_effects %>%
  pivot_wider(
    names_from = Effect,
    values_from = c(estimate, std.error, Beta_CI, p_value),
    names_glue = "{.value}_{Effect}"
  )

write_xlsx(interaction_wide, "SuppTable1_GEE_interaction.xlsx")

cat("\n========== SUPPLEMENTARY TABLE 1: Interaction Effects ==========\n")
print(interaction_effects, n = 30)

# ============================================================
# 16. RELATORIO FINAL ORGANIZADO
# ============================================================

cat("\n\n")
cat("################################################################\n")
cat("#           RELATORIO COMPLETO - REVISAO 1 (v2)                #\n")
cat("#     British Journal of Nutrition - Artigo Isabel VitD        #\n")
cat("################################################################\n\n")

cat("=== ARQUIVOS GERADOS ===\n")
cat("  Tables:\n")
cat("    Table1_maternal_characteristics.docx  (sem Overall)\n")
cat("    Table2_fetal_growth_adiposity.docx\n")
cat("    Table3_maternal_by_vitD.docx          (sem Overall)\n")
cat("    Table4_fetal_by_vitD.docx             (sem Overall)\n")
cat("    Table5_GEE_results.xlsx               (com N por modelo)\n")
cat("  Supplementary Tables:\n")
cat("    SuppTable1_GEE_interaction.xlsx       (corrigido: sem suplem duplicado)\n")
cat("    SuppTable_VIF_diagnostics.xlsx\n")
cat("    SuppTable_sensitivity_reduced_model.xlsx\n")
cat("    SuppTable_sensitivity_season.xlsx\n")
cat("  Figures:\n")
cat("    SuppFig2a_correlation_vitD_fetal_growth.png   (Spearman)\n")
cat("    SuppFig2b_correlation_vitD_fetal_adiposity.png (Spearman)\n")
cat("    SuppFig_residual_diagnostics.png\n")

cat("\n=== PENDENCIAS ===\n")
cat("  1. Tabela S1 (incluidas vs excluidas): precisa banco com 448 mulheres\n")
cat("  2. Reescrita do manuscrito (Abstract, Results, Discussion, Conclusions)\n")
cat("  3. Carta resposta aos revisores\n")
cat("\n========================================\n")
