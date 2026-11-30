# Carregar pacote
library(plotly)

# Atributos dos eixos
ax   = list(title = list(text = TeX("\\Huge x")                     , font = list(size = 25, color = 'black')),                     tickfont = list(size = 35, color = "black"), zerolinecolor = 'rgb(255, 255, 255)', zerolinewidth = 2, gridcolor = 'rgb(255, 255, 255)')
ay   = list(title = list(text = TeX("\\Huge f \\left ( x \\right )"), font = list(size = 25, color = 'black')),                     tickfont = list(size = 35, color = "black"), zerolinecolor = 'rgb(255, 255, 255)', zerolinewidth = 2, gridcolor = 'rgb(255, 255, 255)')

# Distribuição Exponencial: Função de densidade de probabilidade
l = c(1, 2, 3)
x = seq(from = 0, to = 5, by = 0.1)
fx1 = dexp(x, rate = l[1])
fx2 = dexp(x, rate = l[2])
fx3 = dexp(x, rate = l[3])
dfr = data.frame(x, fx1, fx2, fx3)
titulo_grafico = list(text = "<b>Distribuição Exponencial</b> &nbsp; &nbsp; &nbsp;", font = list(color = 'black'))
titulo_legenda = list(xref = 'paper', x = 1, y = 2.9, xanchor = 'left', yanchor = 'middle', text = '<b>Parâmetros</b>', font = list(size = 25, color = 'black'), showarrow = FALSE)
plot_ly(data = dfr, x = ~x) %>%
add_trace(y = ~fx1, name = TeX('\\Huge \\lambda = 1'), type = 'scatter', mode = 'lines', line = list(width = 5)) %>%
add_trace(y = ~fx2, name = TeX('\\Huge \\lambda = 2'), type = 'scatter', mode = 'lines', line = list(width = 5)) %>%
add_trace(y = ~fx3, name = TeX('\\Huge \\lambda = 3'), type = 'scatter', mode = 'lines', line = list(width = 5)) %>%
layout(plot_bgcolor = 'rgb(240, 240, 240)', title = titulo_grafico, legend = list(x = 10, y = 0.88, font = list(size = 13, color = 'black')), annotations = titulo_legenda, xaxis = ax, yaxis = ay,
       margin = list(autoexpand = FALSE, b = 100, l = 150, r = 200)) %>%
config(mathjax = 'cdn')

