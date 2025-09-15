library("plotly")
#bargraph using plotly basic
  x <- c('January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December')
  product1 <- c(20, 14, 25, 16, 18, 22, 19, 15, 12, 16, 14, 17)
  product2<- c(19, 14, 22, 14, 16, 19, 15, 14, 10, 12, 12, 16)
  data <- data.frame(x, product1, product2)
plotly::plot_ly(data=data,x=~x,y=~product2,type='bar')  
#grouped bar chart 
bargraph<-plotly::plot_ly(data=data,x=~x,y=~product1,type='bar',name='product1')
bargraph%>%plotly::add_trace(y=~product2,name='product2')%>%
  plotly::layout(title="soaps over 2025",xaxis=list(title=" months"),yaxis=list(title='products'))
#stacked bar graph
bargraph%>%plotly::add_trace(y=~product2,name='product2')%>%
  plotly::layout(barmode = 'stack',title="soaps over 2025",xaxis=list(title=" months"),yaxis=list(title='products'))
