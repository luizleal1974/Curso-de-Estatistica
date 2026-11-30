# Carregar pacote
library(plotly)

# Atributos dos eixos
ax   = list(title = list(text = TeX("\\Huge x")                     , font = list(size = 15, color = 'black')),                     tickfont = list(size = 35, color = "black"), zerolinecolor = 'rgb(255, 255, 255)', zerolinewidth = 2, gridcolor = 'rgb(255, 255, 255)')
ay   = list(title = list(text = TeX("\\Huge f \\left ( x \\right )"), font = list(size = 15, color = 'black')),                     tickfont = list(size = 35, color = "black"), zerolinecolor = 'rgb(255, 255, 255)', zerolinewidth = 2, gridcolor = 'rgb(255, 255, 255)')

# Distribuição de Maxwell–Boltzmann
# install.packages("VGAM")
sigma = c(1, 2, 3, 5, 7)
x = seq(from = 0, to = 25, by = 0.1)
fx1 = VGAM::dmaxwell(x, rate = 1/sigma[1]^2)
fx2 = VGAM::dmaxwell(x, rate = 1/sigma[2]^2)
fx3 = VGAM::dmaxwell(x, rate = 1/sigma[3]^2)
fx4 = VGAM::dmaxwell(x, rate = 1/sigma[4]^2)
fx5 = VGAM::dmaxwell(x, rate = 1/sigma[5]^2)
dfr = data.frame(x, fx1, fx2, fx3, fx4, fx5)
titulo_grafico = list(text = "<b>Distribuição de Maxwell–Boltzmann</b> &nbsp; &nbsp;", font = list(color = 'black'))
titulo_legenda = list(xref = 'paper', x = 1, y = 0.57, xanchor = 'left', yanchor = 'middle', text = '&nbsp; <b>Parâmetros</b>', font = list(size = 25, color = 'black'), showarrow = FALSE)
plot_ly(data = dfr, x = ~x) %>%
add_trace(y = ~fx1, name = TeX('\\Huge \\sigma = 1'), type = 'scatter', mode = 'lines', line = list(width = 5)) %>%
add_trace(y = ~fx2, name = TeX('\\Huge \\sigma = 2'), type = 'scatter', mode = 'lines', line = list(width = 5)) %>%
add_trace(y = ~fx3, name = TeX('\\Huge \\sigma = 3'), type = 'scatter', mode = 'lines', line = list(width = 5)) %>%
add_trace(y = ~fx4, name = TeX('\\Huge \\sigma = 5'), type = 'scatter', mode = 'lines', line = list(width = 5)) %>%
add_trace(y = ~fx5, name = TeX('\\Huge \\sigma = 7'), type = 'scatter', mode = 'lines', line = list(width = 5)) %>%
layout(plot_bgcolor = 'rgb(240, 240, 240)', title = titulo_grafico, legend = list(x = 10, y = 0.88, font = list(size = 13, color = 'black')), annotations = titulo_legenda, xaxis = ax, yaxis = ay,
margin = list(autoexpand = FALSE, b = 100, l = 150, r = 200)) %>%
config(mathjax = 'cdn')
