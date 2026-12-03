library(tidyverse)

# simulation de données
n_reps<- 10
cond<- c("A", "B")
b0 <- 10
b1 <- 5
sd <- 2


df<-data.frame(
  cond = as.factor(c(rep(cond[1], n_reps), rep(cond[2], n_reps))),
  cond_bin = c(rep(0, n_reps), rep(1, n_reps))
)

#créer variable var avec un pipe (avec alt gr 6)
*on applique une fonction à chaque ligne de notre jeu de données mutata fait des opérations entre variables existantes ou crée des colonnes*
  
df <- df |>
  mutate(yhat =  b0 + b1 * cond_bin, val = rnorm(n(), yhat, sd))  

str(df)

# représentation graphique avec base
plot(val~cond, df)

# représentation graphique avec ggplt2
fig <- df|>
  ggplot(aes(x = cond, y = val))+
  geom_boxplot() +
  geom_point(size = 4, alpha = .2)

#exporter df et figures
write.csv(df, "data/data_sim.csv")

ggsave(filename = "outputs/figs/figure.png", fig)
