# Załaduj niezbędne pakiety
library(paletteer)

# Zakładam, że masz dataframe vsd z kolumną 'timepoint'
# Ustal unikalne timepointy
unique_timepoints <- unique(vsd$timepoint)

# Użyj palety z paletteer
colors <- paletteer_d("dichromat::DarkRedtoBlue_12", n = length(unique_timepoints))

# Upewnij się, że kolory są pobierane z odpowiedniej palety
print(colors)  # To sprawdza, jakie kolory są przypisywane

# Skonfiguruj nazwy kolorów dla unikalnych timepointów
time <- setNames(colors, unique_timepoints)

# Wyświetl wynik
print(time)