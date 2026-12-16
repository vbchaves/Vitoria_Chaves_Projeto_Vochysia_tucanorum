# ==================================================================================
# PROJETO: Distribuição geográfica de Vochysia tucanorum depositadas no Herbário UFG
# SCRIPT 02: Estatística descritiva, Teste de Hipótese e Gráfico por Estado
# ==================================================================================

library(tidyverse)

# 1. Ler os dados limpos (Tidy)
dados <- read_csv("dados_processados/vochysia_tucanorum_tidy.csv", 
                  show_col_types = FALSE)

# 2. Estatística Descritiva: Contar exsicatas por estado
# Passo A: Contar quantas vezes cada estado aparece
tabela_estados <- count(dados, estado, name = "total")

# Passo B: Calcular a porcentagem automaticamente (Parte / Total x 100)
total_geral <- sum(tabela_estados$total)
tabela_estados$porcentagem <- round((tabela_estados$total / total_geral) * 100, 1)

# Passo C: Ordenar do maior para o menor
tabela_estados <- arrange(tabela_estados, desc(total))

# Mostrar a tabela de estados no console
print("--- RESUMO POR ESTADO ---")
print(tabela_estados)

# Extra: Top 5 municípios com mais coletas
tabela_municipios <- count(dados, municipio, estado, name = "total")
tabela_municipios <- arrange(tabela_municipios, desc(total))

print("--- TOP 5 MUNICÍPIOS ---")
print(head(tabela_municipios, 5))

# 3. Testes de Hipótese: Qui-quadrado
# 3.1 Por Estado 
teste_chi2 <- chisq.test(tabela_estados$total)
print("--- RESULTADO DO TESTE QUI-QUADRADO (ESTADOS) ---")
print(teste_chi2)

# 3.2 Por Município
set.seed(123)
teste_mun <- chisq.test(tabela_municipios$total, 
                        simulate.p.value = TRUE, B = 10000)
print("--- RESULTADO DO TESTE QUI-QUADRADO (MUNICÍPIOS) ---")
print(teste_mun)

# 4. Gerar o Gráfico de Barras por Estado (com números atualizados automaticamente)
valor_chi2 <- round(teste_chi2$statistic, 2)

grafico_estados <- ggplot(tabela_estados, aes(x = reorder(estado, total), y = total)) +
  geom_col(fill = "#2e8b57", width = 0.7) +
  geom_text(aes(label = paste0(total, " (", porcentagem, "%)")),
            hjust = -0.15, size = 4, fontface = "bold") +
  coord_flip() +
  ylim(0, max(tabela_estados$total) * 1.2) +
  labs(
    title = expression(paste("Coletas de ", italic("Vochysia tucanorum"), " Mart. por Estado (Herbário UFG)")),
    subtitle = paste0("Total = ", total_geral, " exsicatas | Qui-quadrado: χ² = ", valor_chi2, "; p < 0,001"),
    x = "Estado",
    y = "Número de Exsicatas",
    caption = "Fonte: Acervo Herbário UFG (JABOT)"
  ) +
  theme_minimal(base_size = 13)

# Mostrar o gráfico na tela
print(grafico_estados)

# 5. Salvar o gráfico na pasta 'figuras'
ggsave("figuras/distribuicao_vochysia_estados.png", 
       plot = grafico_estados, 
       width = 8.5, height = 5, dpi = 300)
