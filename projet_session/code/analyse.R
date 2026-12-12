donnees_identite <- read.csv("data/violence_identite_2018.csv")
donnees_itinerance <- read.csv("data/violence_itinerance_2018.csv")

library(ggplot2)

ggplot(donnees_identite, aes(x = identite, y = pourcentage)) +
  geom_col(fill = "steelblue") +
  geom_text(aes(label = paste0(pourcentage, " %")), vjust = -0.5) +
  ylim(0, 100) +
  labs(
    title = "Violence physique ou sexuelle déclarée",
    subtitle = "Depuis l’âge de 15 ans, Canada, enquête de 2018",
    x = NULL,
    y = "Proportion de femmes (%)",
    caption = "Source : Statistique Canada, ESEPP de 2018, tableau 1A"
  ) +
  theme_minimal()
donnees_identite$pourcentage[donnees_identite$identite == "Femmes autochtones"] -
  donnees_identite$pourcentage[donnees_identite$identite == "Femmes non autochtones"]

ggplot(donnees_itinerance, aes(x = itinerance, y = pourcentage)) +
  geom_col(fill = "steelblue") +
  geom_text(aes(label = paste0(pourcentage, " %")), vjust = -0.5) +
  scale_x_discrete(labels = c(
    "Oui" = "Oui",
    "Non" = "Non"
  )) +
  ylim(0, 100) +
  labs(
    title = "Violence déclarée et expérience d’itinérance",
    subtitle = "Femmes autochtones, violence depuis 15 ans, enquête de 2018",
    x = "A déjà vécu une situation d’itinérance",
    y = "Proportion ayant subi de la violence (%)",
    caption = "Source : Statistique Canada, ESEPP de 2018, tableau 6"
  ) +
  theme_minimal()

donnees_itinerance$pourcentage[donnees_itinerance$itinerance == "Oui"] -
  donnees_itinerance$pourcentage[donnees_itinerance$itinerance == "Non"]
