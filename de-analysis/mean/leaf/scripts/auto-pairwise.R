#!/usr/bin/env Rscript

# ==============================================================================
# Skrypt: analiza_danych.R
# Opis: Przykład uruchomienia w trybie wsadowym z obsługą błędów
# ==============================================================================

# Pobranie argumentów z linii poleceń
args <- commandArgs(trailingOnly = TRUE)

# Walidacja argumentów
if (length(args) < 5) {
  stop("Potrzebne argumenty: work_dir input_dds input_range output tkanka")
}

kat_rob <- args[1] # working dir /media/mj/ANTIX-LIVE/project1-ctrl-stat/scripts
obj4dds <- args[2] # objects for dds ../../../../eda/scripts/rdata-saved/curve-ctrl_MEAN_data.RDa
range_data <- args[3] # range data ../../../../../project1-stat/input-data/rdata/ranges.RDa
out_data <- args[4] # output data (result files)
tkanka <- args[5] # tkanka sam/leaf

# ==============================================================================
# KONFIGURACJA LOGOWANIA
# ==============================================================================

# Nazwy plików logów
error_log <- "error_log.txt"
info_log <- "info_log.txt"

# Funkcja logująca informacje
log_info <- function(msg) {
  timestamp <- format(Sys.time(), "%Y-%m-%d %H:%M:%S")
  message <- paste0("[INFO] ", timestamp, " - ", msg, "\n")
  cat(message, file = info_log, append = TRUE)
  cat(message, file = stdout())
}

# Funkcja logująca błędy
log_error <- function(msg) {
  timestamp <- format(Sys.time(), "%Y-%m-%d %H:%M:%S")
  message <- paste0("[ERROR] ", timestamp, " - ", msg, "\n")
  cat(message, file = error_log, append = TRUE)
  cat(message, file = stderr())
}

# ==============================================================================
# OBSŁUGA BŁĘDÓW Z tryCatch
# ==============================================================================

main <- function() {
  
  log_info("=== ROZPOCZĘCIE SKRYPTU ===")
  log_info(paste("Katalog roboczy:", kat_rob))
  log_info(paste("Dane do dds:", obj4dds))
  log_info(paste("Zakresy:", range_data))
  log_info(paste("Plik wyjściowy:", out_data))
  log_info(paste("Tkanka:", tkanka))
  
  # Próba wykonania głównego zadania
  result <- tryCatch({
    
    # KROK 1: Sprawdzenie czy plik wejściowy istnieje
    if (!file.exists(kat_rob)) {
      stop(paste("Nie ma takiej ścieżki:", kat_rob))
    }
    
    if (!file.exists(obj4dds)) {
      stop(paste("Plik wejściowy z dds nie istnieje:", obj4dds))
    }
    
    if (!file.exists(range_data)) {
      stop(paste("Plik z zakresami nie istnieje:", range_data))
    }
    
    if (!file.exists(out_data)) {
      stop(paste("Plik wejściowy nie istnieje:", out_data))
    }
    
    dopuszczalne_tkanki = c("sam", "leaf")
    
    if (tkanka %in% dopuszczalne_tkanki) {
      message("Nazwa tkanki jest poprawna")
    } else {
      message("Nie ma takiej tkanki")
    }
    
    wymagane_pakiety <- c("GenomicRanges", "DESeq2", "dplyr", "BiocParallel", "tibble")
    
    # Ładowanie pakietów
    invisible(lapply(wymagane_pakiety, library, character.only = TRUE))
    
    message("Wszystkie pakiety załadowane")
    
    # 1. Subsetting is done at the level of raw data (counts and coldata).
      
      load(obj4dds)
      load(range_data)
    
      # subset coldata to contain only sam data
      coldata=subset(coldata.mean2, tissue == tkanka)
      
      # check
      dim(coldata)
      
      # vector of sample names to keep - needed to select columns from count file
      keep=rownames(coldata)
      
      # check - only samples from one tissue (s/l) should remain
      keep
      length(keep)
      
      # subsetting counts
      cts=subset(cts.mean2, select=keep)
      
      # check
      dim(cts)
      colnames(cts)
      
      # Check if counts and coldata are in concert
      all(rownames(coldata) %in% colnames(cts))
      all(rownames(coldata) == colnames(cts))
    ```
    
    log_info("=== SKRYPT ZAKOŃCZONY SUKCESEM ===")
    return(0)  # Kod sukcesu
    
  }, warning = function(w) {
    log_error(paste("OSTRZEŻENIE:", w$message))
    return(1)  # Kod ostrzeżenia
  }, error = function(e) {
    log_error(paste("BŁĄD:", e$message))
    log_error(paste("Stack trace:", paste(conditionCall(e), collapse = " -> ")))
    return(1)  # Kod błędu
  })
  
  return(result)
}

# ==============================================================================
# URUCHOMIENIE GŁÓWNE
# ==============================================================================

exit_code <- main()
quit(status = exit_code)