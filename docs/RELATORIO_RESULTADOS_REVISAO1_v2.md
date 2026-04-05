# RELATORIO DE RESULTADOS - REVISAO 1 (v2)
## British Journal of Nutrition
## "The impact of maternal 25(OH)D on foetal growth and adiposity: The Araraquara Cohort Study"

Data da analise: 05/04/2026
Banco de dados: vitDbanco_art2.xlsx (330 participantes, 167 variaveis)
Script: Artigo_final_revisao1_v2.R

### Correcoes aplicadas nesta versao (v2):
- Colunas "Overall" removidas das Tables 1, 3 e 4 (conforme Editor)
- Bug corrigido: `suplem` removido de `adjustment_vars` no modelo de interacao (evita duplicacao)
- N (observacoes e sujeitos) incluido em todos os modelos GEE
- Caminho setwd corrigido

---

## 1. FLUXOGRAMA DE PARTICIPANTES (Revisor 1, ponto 5; Revisor 2)

- Total de mulheres inscritas no Projeto Coorte Araraquara: **448**
- Excluidas pelos criterios de exclusao: **39**
  - (diabetes pre-existente, doenca cardiovascular, gestacao multipla, amostra de sangue nao coletada, IG > 19 semanas)
- Elegiveis: **449**
- Perdas de seguimento: **119**
  - (desistencia, aborto espontaneo, natimorto, parto prematuro antes da 3a visita)
- **Amostra final incluida na analise: 330 mulheres**

Observacoes com dados completos por periodo:

| Periodo       | 25(OH)D | HC  | EFW |
|---------------|---------|-----|-----|
| 1o Trimestre  | 330     | 320 | 323 |
| 2o Trimestre  | 329     | 324 | 327 |
| 3o Trimestre  | 330     | 318 | 322 |

**PENDENTE:** Tabela S1 (comparacao incluidas vs excluidas) necessita do banco completo com as 448 mulheres. Solicitar a Isabel.

---

## 2. REPORTE DE 25(OH)D < 30 nmol/L (Solicitado pelo Editor)

| Periodo       | N total | n < 30 nmol/L | %   |
|---------------|---------|---------------|-----|
| 1o Trimestre  | 330     | 6             | 1.8 |
| 2o Trimestre  | 329     | 3             | 0.9 |
| 3o Trimestre  | 330     | 5             | 1.5 |

- **14 mulheres** (4.2%) apresentaram 25(OH)D < 30 nmol/L em pelo menos uma visita.

**Texto sugerido para o manuscrito (Results):**
> "Only 14 women (4.2%) had 25(OH)D concentrations below 30 nmol/L at any assessment, confirming the relatively sufficient vitamin D status of this population."

---

## 3. TABLE 5: MODELOS GEE - ASSOCIACAO ENTRE 25(OH)D MATERNA E DESFECHOS FETAIS

### 3.1 Modelo Crude (nao ajustado)

| Desfecho                              | N obs | Beta (IC 95%)                    | P-valor  |
|---------------------------------------|-------|----------------------------------|----------|
| Femur length (cm)                     | 967   | 0.0105 (0.0055, 0.0156)         | < 0.001  |
| Abdominal circumference (cm)         | 961   | 0.0368 (0.0103, 0.0633)         | 0.006    |
| Head circumference (cm)              | 961   | 0.0436 (0.0202, 0.0670)         | < 0.001  |
| Biparietal diameter (cm)             | 960   | 0.0117 (0.0057, 0.0178)         | < 0.001  |
| Estimated foetal weight (g)          | 971   | 6.71 (4.47, 8.95)               | < 0.001  |
| Abdominal subcutaneous thickness (mm)| 646   | 0.0008 (-0.0013, 0.0028)        | 0.471    |
| Thigh subcut. area - Total (cm3)     | 641   | 0.0106 (-0.0007, 0.0219)        | 0.065    |
| Thigh subcut. area - Muscle (cm3)    | 641   | 0.0074 (0.0004, 0.0144)         | 0.039    |
| Thigh subcut. area - Fat (cm3)       | 640   | 0.0033 (-0.0019, 0.0084)        | 0.212    |
| Arm subcut. area - Muscle (cm3)      | 640   | 0.0031 (-0.0002, 0.0064)        | 0.063    |
| Arm subcut. area - Fat (cm3)         | 640   | 0.0035 (-0.0060, 0.0130)        | 0.465    |

### 3.2 Modelo Adjusted

Ajustado para: idade, escolaridade, paridade, suplementacao vitaminico-mineral, consumo de alcool, tabagismo, IMC pre-gestacional, pessoas por comodo, renda per capita, diabetes gestacional, hipertensao gestacional, LDL-colesterol e atividade fisica.

| Desfecho                              | N obs | Beta (IC 95%)                    | P-valor  |
|---------------------------------------|-------|----------------------------------|----------|
| **Femur length (cm)**                 | 903   | 0.0117 (0.0065, 0.0169)         | < 0.001  |
| **Abdominal circumference (cm)**     | 897   | 0.0467 (0.0224, 0.0710)         | < 0.001  |
| **Head circumference (cm)**          | 897   | 0.0558 (0.0351, 0.0766)         | < 0.001  |
| **Biparietal diameter (cm)**         | 896   | 0.0108 (0.0030, 0.0185)         | 0.006    |
| **Estimated foetal weight (g)**      | 907   | 6.24 (3.81, 8.67)               | < 0.001  |
| Abdominal subcutaneous thickness (mm)| 615   | 0.0003 (-0.0020, 0.0026)        | 0.795    |
| **Thigh subcut. area - Total (cm3)**  | 610   | 0.0149 (0.0032, 0.0266)         | 0.013    |
| **Thigh subcut. area - Muscle (cm3)** | 610   | 0.0104 (0.0032, 0.0176)         | 0.005    |
| Thigh subcut. area - Fat (cm3)        | 609   | 0.0045 (-0.0011, 0.0100)        | 0.119    |
| **Arm subcut. area - Muscle (cm3)**   | 609   | 0.0047 (0.0012, 0.0082)         | 0.009    |
| Arm subcut. area - Fat (cm3)          | 609   | 0.0045 (-0.0074, 0.0165)        | 0.455    |

### Interpretacao:

Apos ajuste para potenciais confundidores:
- **TODOS os parametros biometricos** (FL, AC, HC, BPD, EFW) permaneceram significativos (P < 0.007)
- **Adiposidade:** TTA (P=0.013), TMA (P=0.005) e AMA (P=0.009) tambem significativos
- **Nao significativos:** AST (P=0.795), TFA (P=0.119) e AFA (P=0.455)

---

## 4. DIAGNOSTICOS DE MULTICOLINEARIDADE (Revisor 1, pontos 6 e 9)

VIF para o modelo ajustado de HC:

| Variavel       | VIF  |
|----------------|------|
| 25(OH)D        | 1.07 |
| Idade          | 1.57 |
| Escolaridade   | 1.60 |
| Paridade       | 1.96 |
| Suplementacao  | 1.14 |
| Alcool         | 1.10 |
| Tabagismo      | 1.14 |
| IMC pre-gest.  | 1.18 |
| Pessoas/comodo | 1.50 |
| Renda per cap. | 1.84 |
| Diabetes gest. | 1.12 |
| Hipertensao g. | 1.19 |
| LDL-colesterol | 1.06 |
| Atividade fis. | 1.04 |

**Conclusao:** Todos os VIF < 2.0. Nao ha evidencia de multicolinearidade.

**Texto sugerido para o manuscrito (Methods):**
> "Multicollinearity among covariates was assessed using variance inflation factors (VIF) derived from linear regression models. All VIF values were below 2.0, indicating no evidence of multicollinearity (Supplementary Table X)."

---

## 5. DIAGNOSTICOS DE RESIDUOS (Revisor 1, ponto 9)

Graficos de diagnostico de residuos para o modelo GEE ajustado de HC (SuppFig_residual_diagnostics.png):
- (a) Residuos vs valores ajustados
- (b) QQ-plot dos residuos de Pearson
- (c) Histograma dos residuos
- (d) Scale-Location plot

**Texto sugerido para o manuscrito (Methods):**
> "Model adequacy was assessed through examination of Pearson residuals, including residual vs. fitted plots, Q-Q plots, and scale-location plots (Supplementary Figure X)."

---

## 6. ANALISES DE SENSIBILIDADE (Revisor 1, ponto 7)

### 6.1 Modelo Reduzido (sem alcool, tabagismo, diabetes e hipertensao gestacional)

| Desfecho                          | N   | Beta (IC 95%)               | P-valor  |
|-----------------------------------|-----|------------------------------|----------|
| Femur length (cm)                 | 903 | 0.0128 (0.0074, 0.0182)    | < 0.001  |
| Abdominal circumference (cm)     | 897 | 0.0505 (0.0257, 0.0754)    | < 0.001  |
| Head circumference (cm)          | 897 | 0.0600 (0.0385, 0.0814)    | < 0.001  |
| Biparietal diameter (cm)         | 896 | 0.0119 (0.0040, 0.0198)    | 0.003    |
| Estimated foetal weight (g)      | 907 | 6.73 (4.22, 9.23)          | < 0.001  |
| Abdom. subcut. thickness (mm)    | 615 | 0.0005 (-0.0018, 0.0028)   | 0.682    |
| Thigh subcut. area - Total (cm3) | 610 | 0.0154 (0.0034, 0.0273)    | 0.012    |
| Thigh subcut. area - Muscle (cm3)| 610 | 0.0107 (0.0033, 0.0180)    | 0.004    |
| Thigh subcut. area - Fat (cm3)   | 609 | 0.0047 (-0.0008, 0.0103)   | 0.097    |
| Arm subcut. area - Muscle (cm3)  | 609 | 0.0047 (0.0011, 0.0083)    | 0.011    |
| Arm subcut. area - Fat (cm3)     | 609 | 0.0045 (-0.0073, 0.0162)   | 0.456    |

### 6.2 Modelo com Estacao do Ano (season)

| Desfecho                          | N   | Beta (IC 95%)               | P-valor  |
|-----------------------------------|-----|------------------------------|----------|
| Femur length (cm)                 | 903 | 0.0107 (0.0056, 0.0158)    | < 0.001  |
| Abdominal circumference (cm)     | 897 | 0.0424 (0.0185, 0.0662)    | < 0.001  |
| Head circumference (cm)          | 897 | 0.0510 (0.0307, 0.0714)    | < 0.001  |
| Biparietal diameter (cm)         | 896 | 0.0102 (0.0029, 0.0174)    | 0.006    |
| Estimated foetal weight (g)      | 907 | 5.60 (3.22, 7.97)          | < 0.001  |
| Abdom. subcut. thickness (mm)    | 615 | -0.0002 (-0.0025, 0.0021)  | 0.863    |
| Thigh subcut. area - Total (cm3) | 610 | 0.0137 (0.0016, 0.0258)    | 0.026    |
| Thigh subcut. area - Muscle (cm3)| 610 | 0.0097 (0.0023, 0.0171)    | 0.010    |
| Thigh subcut. area - Fat (cm3)   | 609 | 0.0037 (-0.0021, 0.0094)   | 0.210    |
| Arm subcut. area - Muscle (cm3)  | 609 | 0.0044 (0.0009, 0.0079)    | 0.013    |
| Arm subcut. area - Fat (cm3)     | 609 | 0.0037 (-0.0084, 0.0157)   | 0.551    |

**Conclusao:** Resultados consistentes em todas as analises de sensibilidade.

**Texto sugerido para o manuscrito (Results):**
> "Sensitivity analyses confirmed the robustness of the findings. Removing covariates with low frequencies (alcohol consumption, smoking, gestational diabetes, and gestational hypertension) from the adjusted models did not materially change the results (Supplementary Table X). Additionally, further adjustment for season of blood collection yielded consistent estimates (Supplementary Table X)."

---

## 7. TABELA SUPLEMENTAR 1: INTERACAO COM SUPLEMENTACAO

*Nota: Nesta versao (v2), `suplem` foi removido das covariaveis de ajuste para evitar duplicacao com o termo de interacao.*

| Desfecho                          | Efeito principal (beta) | P      | Interacao (beta) | P       |
|-----------------------------------|------------------------|--------|------------------|---------|
| Femur length (cm)                 | 0.0140                 | <0.001 | -0.0110          | 0.064   |
| Abdominal circumference (cm)     | 0.0543                 | <0.001 | -0.0373          | 0.119   |
| **Head circumference (cm)**      | 0.0661                 | <0.001 | **-0.0498**      | **0.040** |
| **Biparietal diameter (cm)**     | 0.0168                 | <0.001 | **-0.0290**      | **0.029** |
| Estimated foetal weight (g)      | 7.32                   | <0.001 | -5.20            | 0.068   |
| Abdom. subcut. thickness (mm)    | 0.0009                 | 0.467  | -0.0025          | 0.379   |
| Thigh subcut. area - Total (cm3) | 0.0190                 | 0.009  | -0.0162          | 0.227   |
| Thigh subcut. area - Muscle (cm3)| 0.0136                 | 0.003  | -0.0128          | 0.096   |
| Thigh subcut. area - Fat (cm3)   | 0.0053                 | 0.123  | -0.0035          | 0.611   |
| **Arm subcut. area - Muscle (cm3)** | 0.0065              | 0.005  | **-0.0074**      | **0.039** |
| Arm subcut. area - Fat (cm3)     | 0.0128                 | 0.009  | -0.0355          | 0.115   |

**Conclusao:** A suplementacao modificou significativamente a associacao entre 25(OH)D e HC (P=0.040), BPD (P=0.029) e AMA (P=0.039). Os coeficientes negativos indicam que a associacao e mais forte em mulheres nao suplementadas.

---

## 8. CORRELACOES DE SPEARMAN (Revisor 2)

Metodo Spearman conforme solicitado. Arquivos:
- SuppFig2a_correlation_vitD_fetal_growth.png
- SuppFig2b_correlation_vitD_fetal_adiposity.png

**Texto sugerido para o manuscrito (Methods):**
> "Spearman rank correlation coefficients were calculated to assess the bivariate association between maternal 25(OH)D concentrations and foetal biometric and adiposity measures (Supplementary Figure 2)."

---

## 9. VARIAVEIS INCLUIDAS NAS TABELAS (Revisores 1 e 2)

- **Cor da pele (skin colour):** Incluida nas Tables 1 e 3
- **Estacao do ano (season):** Incluida nas Tables 1 e 3
- **Atividade fisica:** Mantida

---

## 10. CHECKLIST DE RESPOSTA AOS REVISORES

### Editor
| Item | Descricao | Status |
|------|-----------|--------|
| E1 | Referencia transporte placentario 1,25(OH)2D3 | Respondido no texto |
| E2 | Typo 1,25(OH)2D3 | Respondido no texto |
| E3 | Remover colunas "Overall" | **FEITO (v2)** |
| E4 | Testes apropriados para medidas repetidas | Tables 3/4 usam KW (adequado para variaveis fixas) |
| E5 | Reportar 25(OH)D < 30 nmol/L | **FEITO** |

### Revisor 1
| Item | Descricao | Status |
|------|-----------|--------|
| R1.1 | Tamanho amostral / flowchart | Flowchart FEITO. **Tabela S1 PENDENTE** |
| R1.2 | Detalhes laboratoriais 25(OH)D | Respondido no texto |
| R1.3 | Metodos de coleta de covariaveis | Respondido no texto |
| R1.4 | Estacao, cor da pele, GWG | Estacao e cor FEITO. GWG nao calculado |
| R1.5 | Excluidas e perdas de seguimento | Flowchart FEITO. **Tabela S1 PENDENTE** |
| R1.6 | Multicolinearidade (VIF) | **FEITO** |
| R1.7 | Sensibilidade (covariaveis sparse) | **FEITO** |
| R1.8 | Justificativa suplementacao como confundidora | Respondido no texto |
| R1.9 | Adequacao do modelo (VIF + residuos) | **FEITO** |

### Revisor 2
| Item | Descricao | Status |
|------|-----------|--------|
| R2.1-R2.6 | Terminologia metabolitos vitamina D | Respondido no texto |
| R2.7 | Relacao bidirecional vitD-adiposidade | Respondido no texto |
| R2.8 | Evidencia de trials/meta-analises | Respondido no texto |
| R2.9-R2.10 | Detalhes laboratoriais e covariaveis | Respondido no texto |
| R2.11 | Reduzir texto redundante com Table 1 | Respondido no texto |
| R2.12 | Spearman nos Methods | **FEITO** |
| R2.13 | KW inadequado para medidas repetidas | Ver E4 |
| R2.14 | "25(OH)D" em vez de "vitamin D" na Table 5 | Respondido |
| R2.15 | Descrever interacao nos Methods | **PENDENTE** |
| R2.16 | Nao repetir estimativas; descrever atenuacao | **REESCREVER (resultados mudaram)** |
| R2.17 | Especificar "unadjusted analysis" | Respondido no texto |
| R2.18 | Interpretacao cautelosa (CI, erro tipo I) | **REESCREVER (resultados mudaram)** |
| R2.19 | Terminologia metabolitos na Discussion | **PENDENTE** |
| R2.20 | Trials MAVIDOS e HC ao nascer | **PENDENTE** |

---

## 11. LISTA DE ARQUIVOS GERADOS

| Arquivo | Descricao |
|---------|-----------|
| Table1_maternal_characteristics.docx | Tabela 1 - sem Overall |
| Table2_fetal_growth_adiposity.docx | Tabela 2 (desfechos fetais por periodo) |
| Table3_maternal_by_vitD.docx | Tabela 3 - sem Overall |
| Table4_fetal_by_vitD.docx | Tabela 4 - sem Overall |
| Table5_GEE_results.xlsx | Tabela 5 (GEE crude e adjusted, com N) |
| SuppTable1_GEE_interaction.xlsx | Supl. 1 (interacao, corrigida) |
| SuppTable_VIF_diagnostics.xlsx | VIF |
| SuppTable_sensitivity_reduced_model.xlsx | Sensibilidade: modelo reduzido |
| SuppTable_sensitivity_season.xlsx | Sensibilidade: modelo + estacao |
| SuppFig2a_correlation_vitD_fetal_growth.png | Fig Supl. 2a (Spearman biometria) |
| SuppFig2b_correlation_vitD_fetal_adiposity.png | Fig Supl. 2b (Spearman adiposidade) |
| SuppFig_residual_diagnostics.png | Fig Supl. (diagnostico residuos) |

---

## 12. PENDENCIAS FINAIS

1. **Tabela S1 (incluidas vs excluidas):** Necessario banco completo com 448 mulheres
2. **Reescrita do manuscrito:** Abstract, Results, Discussion e Conclusions
3. **Carta resposta aos revisores**
4. **R2.15:** Descrever analise de interacao nos Methods
5. **R2.19:** Revisar terminologia metabolitos na Discussion
6. **R2.20:** Adicionar trials MAVIDOS na Discussion
