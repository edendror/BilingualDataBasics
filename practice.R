
#how many years?


SinY <- function(x) {

seconds <- x*60*60*24*365

string <- paste0("there are ", seconds, " in ", x, " years")

stringreplace <- str_replace_all(string, "0", "o")

stringreplace
  
}


SinY(2)

