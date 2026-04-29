df <-read.csv("insurance.csv")

head(df)

getwd()

summary(df)


df[df$sex=="male",]

table(df$sex)

erkek <- df[df$sex=="male",]

View(erkek)

kadin <- df[df$sex=="female",]

View(kadin)

colSums(is.na(df))


library(tidyverse)


install.packages("ggplot2")
library(ggplot2)

plot_yas_dagilim <-ggplot (df,aes(x = age))+
  geom_histogram(binwidth=5,
                 fill="pink",
                 color="white",
                 alpha=0.8)+
  labs(title="ya?? grafi??i",
       x="ya??",
       y="ki??i say??s??")+
  theme_light()









plot_children_hist <-ggplot (df,aes(x = children))+
  geom_histogram(binwidth=2,
                 fill="green",
                 color="black",
                 alpha=0.8)+
  labs(title="??ocuk say??s??n??n da????l??m grafi??i",
       x="??ocuk Say??s??",
       y="Ki??i Say??s?? ")+
  theme_light()

plot_bmi_hist <-ggplot (df,aes(x = bmi))+
  geom_histogram(binwidth=5,
                 fill="purple",
                 color="white",
                 alpha=0.8)+
  labs(title="v??cud kitle endeksi grafi??i",
       x="vki",
       y="ki??i say??s??")+
  theme_light()



plot_expenses_hist <- ggplot (df,aes(x = expenses))+
  geom_histogram(binwidth=1000,
                 fill="red",
                 color="black",
                 alpha=0.8)+
  labs(title="Maliyet grafi??i",
       x="Maliyetler($)",
       y="Ki??i Say??s?? ")+
  theme_light()



install.packages("patchwork")

library(patchwork)

(plot_yas_dagilim+ plot_bmi_hist)/
  (plot_children_hist+ plot_expenses_hist)

