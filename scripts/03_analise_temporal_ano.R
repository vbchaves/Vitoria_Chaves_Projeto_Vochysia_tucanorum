# ==================================================================================
# PROJETO: Distribuição geográfica de Vochysia tucanorum depositadas no Herbário UFG
# SCRIPT 03: Análise Temporal (Coletas por Ano e Década)
# ==================================================================================

library(tidyverse)

# 1. Ler os dados limpos (Tidy)
dados <- read_csv("dados_processados/vochysia_tucanorum_tidy.csv", 
                  show_col_types = FALSE)

# 2. Garantir que apenas registros com ano preenchido entrem na conta
dados_com_ano <- drop_na(dados, ano)

# 3. Criar tabela contando quantas coletas ocorreram em cada ano
tabela_ano <- count(dados_com_ano, ano, name = "total")

# Mostrar a tabela por ano no console
print("--- COLETAS POR ANO ---")
print(tabela_ano)

# Extra: Resumo agrupado por década
tabela_decada <- dados_com_ano %>%
  mutate(decada = floor(ano / 10) * 10) %>%
  count(decada, name = "total")

print("--- COLETAS POR DÉCADA ---")
print(tabela_decada)

# 4. Gerar o Gráfico por Ano
grafico_ano <- ggplot(tabela_ano, aes(x = ano, y = total)) +
  geom_col(fill = "#2b5c8f", width = 0.8) +
  geom_text(aes(label = total), vjust = -0.4, size = 3.5, fontface = "bold") +
  scale_x_continuous(breaks = seq(1965, 2025, by = 5)) +
  ylim(0, max(tabela_ano$total) * 1.15) +
  labs(
    title = expression(paste("Histórico de coletas de ", italic("Vochysia tucanorum"), " Mart. por Ano (Herbário UFG)")),
    subtitle = paste0("Total = ", sum(tabela_ano$total), " exsicatas com data registrada"),
    x = "Ano de Coleta",
    y = "Número de Exsicatas",
    caption = "Fonte: Acervo Herbário UFG (JABOT)"
  ) +
  theme_minimal(base_size = 13)

# Mostrar o gráfico na tela
print(grafico_ano)

# 5. Salvar o gráfico na pasta 'figuras'
ggsave("figuras/distribuicao_vochysia_anos.png", 
       plot = grafico_ano, 
       width = 9, height = 5, dpi = 300)