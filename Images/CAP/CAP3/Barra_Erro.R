
setwd("F:\\Consultoria_Estatistica\\PPGMT\\MEAM")

# Carregar pacotes
library(openxlsx)
library(plotly)

# Dados
dados = read.xlsx("MEAM.xlsx", sheet = 3)

# Barra de erro (Error bar)
m = apply(X = dados[,3:6], MARGIN = 2, FUN = mean, na.rm = TRUE)
s = apply(X = dados[,3:6], MARGIN = 2, FUN = sd  , na.rm = TRUE)
dfr = data.frame(Grupo = names(m), m, s)
ax = list(title =  list(text = "<b>Grupo</b>",
                          font = list(family = "Calibri", size = 40, color = 'black')
                          ),
          tickfont = list(family = "Calibri", size = 40, color = "black"),
          showticklabels = TRUE,
          gridcolor = 'rgb(211, 211, 211)',
          gridwidth = 4
          )
ay = list(title =  list(text = "<b>m</b>",
                          font = list(family = "Calibri", size = 40, color = 'black')
                          ),
          tickfont = list(family = "Calibri", size = 40, color = "black"),
          showticklabels = TRUE,
          gridcolor = 'rgb(211, 211, 211)',
          gridwidth = 3
          )
plot_ly(data = dfr,
        x = ~Grupo,
        y = ~m,
        type = 'scatter',
        mode = 'markers',
        marker = list(size = 20),
        error_y = list(array = s, thickness = 5, width = 14)
        ) %>%
layout(xaxis = ax,
       yaxis = ay
       )
