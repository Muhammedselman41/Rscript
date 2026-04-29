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
                 fill="gray",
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

glimpse(df)

plot_sex_bar <- ggplot (df,aes(x = sex, fill = sex))+
  geom_bar()+
  labs(title="cinsiyet grafi??i",
       x="cinsiyet",
       y="Ki??i Say??s?? ")+
  theme_light()+
  theme(legend.position = "none")
plot_sex_bar

Sys.setlocale("LC_ALL", "Turkish")

plot_smoker_bar <- ggplot(df, aes(x = smoker, fill = smoker)) +
  geom_bar() +
  scale_fill_manual(values = c(
    "no" = "#2ca02c",
    "yes" = "#d62728"
  )) +
  labs(
    title = "sigara i??me durumu",
    x = "sigara i??iyormu",
    y = "Ki??i Say??s??"
  ) +
  theme_light() +
  theme(legend.position = "none")

plot_smoker_bar


Sys.setlocale("LC_ALL", "Turkish")
plot_region_bar <- ggplot(df, aes(x = region, fill = region)) +
  geom_bar() +
  scale_fill_manual(values = c(
    "southwest" = "#1f77b4",
    "southeast" = "#ff7f0e",
    "northwest" = "#2ca02c",
    "northeast" = "#9467bd"
  )) +
  labs(
    title = "b??lgelere g??re da??al??m",
    x = "b??lge",
    y = "Ki??i Say??s??"
  ) +
  theme_light() +
  theme(legend.position = "none")

plot_region_bar

(plot_yas_dagilim+ plot_bmi_hist)/
  (plot_children_hist+ plot_expenses_hist)

(plot_region_bar+ plot_smoker_bar)/
  (plot_sex_bar)
