#' Horrible Theme
#'
#' @returns
#' @export
#'
#' @examples
#' ggplot(data=penguins, aes(x = flipper_length_mm, y = body_mass_g))+
#' geom_point()+
#' my_theme()
my_theme <- function(){
  theme(panel.grid.major = element_blank(), 
        panel.background = element_rect(fill= "yellow"), 
        panel.grid.minor.x = element_line(color = "red"), 
        axis.title = element_text(color = "purple"), 
        axis.text = element_text(color = "brown"))
}