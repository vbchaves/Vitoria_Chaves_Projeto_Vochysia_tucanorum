# ==================================================================================
# PROJETO: Distribuição geográfica de Vochysia tucanorum depositadas no Herbário UFG
# SCRIPT 05: Principais Coletores dessa amostragem
# ==================================================================================

library(tidyverse)

# 1. Ler os dados limpos (Tidy)
dados <- read_csv("dados_processados/vochysia_tucanorum_tidy.csv", 
                  show_col_types = FALSE)

# 2. Contar exsicatas por coletor (mantendo todos os registros)
tabela_coletores <- dados %>%
  mutate(coletor = replace_na(coletor, "Sem coletor registrado")) %>%
  count(coletor, name = "total") %>%
  arrange(desc(total))

print("--- TODOS OS COLETORES DA AMOSTRAGEM ---")
print(tabela_coletores)

# 3. Gerar o Gráfico de Barras Horizontais com TODOS os coletores
grafico_coletores <- ggplot(tabela_coletores, aes(x = reorder(coletor, total), y = total)) +
  geom_col(fill = "#1b9e77", width = 0.7) +
  geom_text(aes(label = total), hjust = -0.25, size = 3.5, fontface = "bold") +
  coord_flip() +
  ylim(0, max(tabela_coletores$total) * 1.15) +
  labs(
    title = expression(paste("Coletores de ", italic("Vochysia tucanorum"), " Mart. na amostragem (Herbário UFG)")),
    subtitle = paste0("Total = ", sum(tabela_coletores$total), " exsicatas distribuídas entre ", nrow(tabela_coletores), " coletores"),
    x = "Coletor",
    y = "Número de Exsicatas",
    caption = "Fonte: Acervo Herbário UFG (JABOT)"
  ) +
  theme_minimal(base_size = 11) +
  theme(
    plot.title.position = "plot",
    plot.title = element_text(size = 13, face = "bold")
  )

print(grafico_coletores)

# 4. Salvar na pasta 'figuras' (altura maior para caber todos os 20 coletores sem apertar)
ggsave("figuras/distribuicao_vochysia_coletores.png", 
       plot = grafico_coletores, 
       width = 9.5, height = 7.5, dpi = 300)

