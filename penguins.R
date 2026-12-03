library(tidyverse)
library(palmerpenguins)

glimpse(penguins)

# Count missing values in every column
penguins %>%
  summarise(across(everything(), ~ sum(is.na(.))))

#tidying data
penguins_clean <- penguins %>%
  drop_na(body_mass_g, flipper_length_mm, sex)

nrow(penguins_clean)

#summary 
penguins_clean %>%
  group_by(species) %>%
  summarise(
    n = n(),
    mean_mass = mean(body_mass_g),
    sd_mass = sd(body_mass_g)
  )

#plot
species_plot <- ggplot(penguins_clean, aes(species, body_mass_g, fill = species)) +
  geom_boxplot(show.legend = FALSE) +
  geom_jitter(width = 0.15, alpha = 0.4, show.legend = FALSE) +
  scale_x_discrete(labels = c(
    Adelie    = expression(italic("Pygoscelis adeliae")),
    Chinstrap = expression(italic("Pygoscelis antarcticus")),
    Gentoo    = expression(italic("Pygoscelis papua"))
  )) +
  labs(x = "Species", y = "Body mass (g)")


ggsave("Body mass by species.png", species_plot,
       width = 6, height = 5, dpi = 300)
#anova
penguins_clean %>%
  aov(body_mass_g ~ species, data = .) %>%
  summary()

#tukey's test
penguins_clean %>%
  aov(body_mass_g ~ species, data = .) %>%
  TukeyHSD()

penguins_clean %>%
  aov(body_mass_g ~ species, data = .) %>%
  plot(which = 1:2)


