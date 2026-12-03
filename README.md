# Body mass difference between penguin species

## Introduction
Penguin species live in different environments and have different body sizes. This project asks whether mean body mass differs among the three species in the Palmer Archipelago penguin dataset: Adelie, Chinstrap, and Gentoo. It is a simple exploratory analysis, aimed at practicing data cleaning, summary statistics and one-way ANOVA in R.

## Methods
- Data - `Penguins` dataset from the `palmerpenguins` R package. It contains 344 penguins from three islands, measured in 2007-09 (Gorman, Williams & Fraser, 2014, _PLoS ONE_ 9(3): e90081). The analysis used body mass in grams.
- Cleaning - 11 penguins with missing sex were removed, which also exlcuded two penguins with missing body mass or flipper length. This left 333 penguins (Adelie(*Pygoscelis adelia*e) 146, Chinstrap(*Pygoscelis antarcticus*) 68, Gentoo(*Pygoscelis papua*) 119). The original data object was kept unchanged, and the cleaned data was stored as a separate table.
- Analysis - All work was done in R with the tidyverse package. I summarised body mass by species(mean and standard deviation), then ran a one-way ANOVA with `aov()` to test whether mean body mass differs among species. Where the ANOVA was significant, `TukeyHSD()` was used(Tukey's honest significant difference test) to compare each pair of the species. ANOVA assumptions were checked with residual plots and a normal Q-Q plot. Significance was α = 0.005.

## Results
- Mean body mass differed among species. Gentoo penguins were the heaviest, averaging 5,092 ( SD 501 g). Adelie penguins averaged 3,706 g (SD 459 g), and Chinstrap penguins averaged 3,733 g (SD 384 g)
- The one-way ANOVA was significant (F(2,330))=341.9, p < $2x10^{-16}$).
- Tukey's Test :

| Comparison         | Difference | 95% CI(g)      | Adjusted p |
| ------------------ | ---------- | -------------- | ---------- |
| Chinstrap - Adelie | 27         | -132 to 186    | 0.92       |
| Gentoo - Adelie    | 1,386      | 1,252 to 1,520 | < 0.001    |
| Gentoo - Chinstrap | 1,359      | 1,194 to 1,524 | < 0.001    |

Gentoo penguins were about 1.360 to 1,390 g heavier than either of the other two species. Adelie and chinstrap penguins didnot differ detectably.
The residual plots showed no clear pattern, and the residuals were roughly normal with similar spread in each species.

![[figure 1.png|582]]

_Figure 1._ - Body mass by species. Boxes show the median and the interquartile range; each point is one penguin.

## Limitations
This is an observational comparison, so it describes differences among species but does not explain them. Body mass is also dependent on sex, and the model does not include sex, so within- species spread can be explained by sex differences. The penguins were measured on three islands during three years, and the analysis does not account for island or year.