avisar <- function(mensajes, ...) if (isTRUE(mensajes)) cli::cli_inform(c(...), .envir = parent.frame())

necesita <- function(...) {
  for (p in c(...)) if (!requireNamespace(p, quietly = TRUE))
    cli::cli_abort("Para usar esta funci\u00f3n instala el paquete {.pkg {p}}.")
}

y_lista <- function(x) {
  x <- unique(as.character(x))
  if (length(x) < 2) return(x)
  paste(paste(x[-length(x)], collapse = ", "), "y", x[length(x)])
}

num <- function(x) formatC(x, format = "d", big.mark = ",")
