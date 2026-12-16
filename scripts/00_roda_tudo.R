# ==================================================================
# SCRIPT 00: Roda todas as análises em sequência
# ==================================================================

library(tidyverse)

source("scripts/01_limpeza_tidy.R",         encoding = "UTF-8")
source("scripts/02_analise_estatistica.R",  encoding = "UTF-8")
source("scripts/03_analise_temporal_ano.R", encoding = "UTF-8")
source("scripts/04_graficos_municipios.R",  encoding = "UTF-8")
source("scripts/05_grafico_coletores.R",    encoding = "UTF-8")
