
# ============================================================
# SPOJENÍ PDF SOUBORŮ OBSAHUJÍCÍCH "masozravky"
# SEŘAZENÍ PODLE ČÍSLA 1–6
# ============================================================

# 1. Instalace a načtení balíčku
if (!requireNamespace("qpdf", quietly = TRUE)) {
  install.packages("qpdf")
}

library(qpdf)

# 2. Nastavení složky
folder <- choose.dir(
  default = "C:/Users/Martinkova/Desktop/EKOEVO/",
  caption = "Vyber složku s PDF soubory"
)

# Kontrola výběru složky
if (is.na(folder) || folder == "") {
  stop("Nebyla vybrána žádná složka.")
}

# 3. Vyhledání PDF souborů obsahujících "masozravky"
pdf_files <- list.files(
  path = folder,
  pattern = "masozravky.*\\.pdf$",
  full.names = TRUE,
  ignore.case = TRUE
)

# 4. Kontrola počtu souborů
cat("Nalezeno PDF souborů:", length(pdf_files), "\n")

if (length(pdf_files) != 6) {
  stop("POZOR: Nebylo nalezeno přesně 6 PDF souborů!")
}

# 5. Získání čísel z názvů souborů
file_names <- basename(pdf_files)

numbers <- as.numeric(
  sub(
    ".*masozravky[^0-9]*([0-9]+).*",
    "\\1",
    file_names,
    ignore.case = TRUE
  )
)

# Kontrola, zda se podařilo získat čísla
if (any(is.na(numbers))) {
  stop("POZOR: U některého souboru nebylo možné rozpoznat číslo!")
}

# Kontrola, zda jsou přítomna všechna čísla 1–6
if (!setequal(numbers, 1:6)) {
  stop("POZOR: Soubory neobsahují přesně čísla 1–6!")
}

# 6. Seřazení souborů podle čísla vzestupně
pdf_files <- pdf_files[order(numbers)]

# Výpis pořadí spojovaných souborů
cat("\nPořadí spojovaných souborů:\n")
print(basename(pdf_files))

# 7. Výsledný soubor
output_file <- file.path(
  folder,
  "masozravky_complete.pdf"
)

# 8. Spojení PDF
qpdf::pdf_combine(
  input = pdf_files,
  output = output_file
)

# 9. Kontrola výsledku
if (file.exists(output_file)) {
  cat("\nHOTOVO!\n")
  cat("Výsledný soubor:", output_file, "\n")
} else {
  stop("Spojení PDF se nezdařilo.")
}
