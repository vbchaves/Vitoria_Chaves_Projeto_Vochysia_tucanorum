# ==================================================================================
# PROJETO: Distribuição geográfica de Vochysia tucanorum depositadas no Herbário UFG
# SCRIPT 04: Gráficos de distribuição por Município (Completo e Top 10)
# ==================================================================================

library(tidyverse)

# 1. Ler os dados limpos (Tidy)
dados <- read_csv("dados_processados/vochysia_tucanorum_tidy.csv", 
                  show_col_types = FALSE)

# 2. Preparar a tabela de municípios
# Passo A: Contar exsicatas por município e estado
tabela_municipios <- count(dados, municipio, estado, name = "total")

# Passo B: Criar coluna "Município (Estado)" para evitar dúvidas no gráfico
tabela_municipios$local <- paste0(tabela_municipios$municipio, " (", tabela_municipios$estado, ")")

# Passo C: Ordenar do maior para o menor
tabela_municipios <- arrange(tabela_municipios, desc(total))

# Mostrar tabela completa no console
print("--- TODOS OS MUNICÍPIOS ---")
print(tabela_municipios)

# ==============================================================================
# GRÁFICO 1: Todos os 23 municípios
# ==============================================================================
grafico_todos_mun <- ggplot(tabela_municipios, aes(x = reorder(local, total), y = total)) +
  geom_col(fill = "#d95f02", width = 0.75) +
  geom_text(aes(label = total), hjust = -0.25, size = 3.5, fontface = "bold") +
  coord_flip() +
  ylim(0, max(tabela_municipios$total) * 1.15) +
  labs(
    title = expression(paste("Coletas de ", italic("Vochysia tucanorum"), " Mart. por Município (Completo)")),
    subtitle = paste0("Total = ", sum(tabela_municipios$total), " exsicatas em ", nrow(tabela_municipios), " municípios"),
    x = "Município (Estado)",
    y = "Número de Exsicatas",
    caption = "Fonte: Acervo Herbário UFG (JABOT)"
  ) +
  theme_minimal(base_size = 11)

print(grafico_todos_mun)

ggsave("figuras/distribuicao_municipios_completo.png", 
       plot = grafico_todos_mun, 
       width = 9, height = 7, dpi = 300)

# ==============================================================================
# GRÁFICO 2: Top 10 municípios com mais coletas
# ==============================================================================
top10_municipios <- head(tabela_municipios, 10)

grafico_top10_mun <- ggplot(top10_municipios, aes(x = reorder(local, total), y = total)) +
  geom_col(fill = "#7570b3", width = 0.7) +
  geom_text(aes(label = total), hjust = -0.25, size = 4, fontface = "bold") +
  coord_flip() +
  ylim(0, max(top10_municipios$total) * 1.15) +
  labs(
    title = expression(paste("Top 10 Municípios com mais coletas de ", italic("Vochysia tucanorum"), " Mart.")),
    subtitle = "Acervo do Herbário UFG",
    x = "Município (Estado)",
    y = "Número de Exsicatas",
    caption = "Fonte: Acervo Herbário UFG (JABOT)"
  ) +
  theme_minimal(base_size = 13)

print(grafico_top10_mun)

ggsave("figuras/distribuicao_municipios_top10.png", 
       plot = grafico_top10_mun, 
       width = 8.5, height = 5.5, dpi = 300)

# ==============================================================================
# GRÁFICO 3: Top 5 municípios com mais coletas
# ==============================================================================
top5_municipios <- head(tabela_municipios, 5)

grafico_top5_mun <- ggplot(top5_municipios, aes(x = reorder(local, total), y = total)) +
  geom_col(fill = "#e6ab02", width = 0.65) +
  geom_text(aes(label = total), hjust = -0.25, size = 4, fontface = "bold") +
  coord_flip() +
  ylim(0, max(top5_municipios$total) * 1.15) +
  labs(
    title = expression(paste("Top 5 Municípios com mais coletas de ", italic("Vochysia tucanorum"), " Mart.")),
    subtitle = "Acervo do Herbário UFG",
    x = "Município (Estado)",
    y = "Número de Exsicatas",
    caption = "Fonte: Acervo Herbário UFG (JABOT)"
  ) +
  theme_minimal(base_size = 13)

print(grafico_top5_mun)

ggsave("figuras/distribuicao_municipios_top5.png", 
       plot = grafico_top5_mun, 
       width = 8.5, height = 4.5, dpi = 300)
