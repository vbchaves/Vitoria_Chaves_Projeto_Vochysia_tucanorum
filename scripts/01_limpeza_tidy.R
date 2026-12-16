# ==================================================================================
# PROJETO: Distribuição geográfica de Vochysia tucanorum depositadas no Herbário UFG
# SCRIPT 01: Organização e limpeza dos dados (Formato Tidy)
# ==================================================================================

# 1. Instalar (se necessário)
# install.packages("tidyverse")

# 2. Carregar pacotes
library(tidyverse)

# 3. Ler os dados brutos (separador ';' padrão do JABOT)
dados_brutos <- read_delim("dados_brutos/dados_jabot.csv", 
                           delim = ";", 
                           locale = locale(encoding = "UTF-8"),
                           show_col_types = FALSE)

# 4. Deixar a tabela limpa e organizada (Formato Tidy)
# Passo A: Escolher apenas as colunas que vamos usar
dados_tidy <- select(dados_brutos, codbarras, genus, sp1, majorarea, minorarea, collyy, collector)

# Passo B: Renomear as colunas para facilitar a leitura
dados_tidy <- rename(dados_tidy,
                     codigo = codbarras,
                     genero = genus,
                     especie = sp1,
                     estado = majorarea,
                     municipio = minorarea,
                     ano = collyy,
                     coletor = collector)

# Passo C: Remover linhas que não têm informação de estado
dados_tidy <- drop_na(dados_tidy, estado)

# Passo D: Padronizar nomes de coletores duplicados com grafias diferentes
dados_tidy <- dados_tidy %>%
  mutate(coletor = recode(coletor,
                          "Irene da Costa Alvarenga Mendes" = "Irene Costa A. Mendes", "Rizzo" = "J.A.Rizzo"))

# 5. Salvar os dados limpos na pasta 'dados_processados'
write_csv(dados_tidy, "dados_processados/vochysia_tucanorum_tidy.csv")

# Conferir a tabela final
head(dados_tidy)
