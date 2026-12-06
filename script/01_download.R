# 01_download.R: download TGE's monthly indices Excel file into data/raw/
# Optional: a copy of the file is already saved in data/raw/. Run from the script/ folder.

# Why: rvest reads web pages in R, so the script finds the file link by itself (no manual download).
library(rvest)
# Why: the TGE page that lists all statistics files; stored once so we do not type it twice.
url <- "https://tge.pl/Statistic-data"
# Why: download the page's HTML once, then search inside it.
page <- rvest::read_html(url)
# Why: every link on a web page is an <a> element, so we take all of them.
elements <- html_elements(page, "a")
# Why: the address of each link is stored in its "href" attribute.
hrefs <- html_attr(elements, "href")
# Why: keep only Excel links (.xlsx); !is.na() drops links with no address (the page has one).
hrefs_filtered <- stringr::str_detect(hrefs, "xlsx") & !is.na(hrefs)
# Why: the file path contains a space ("indeksy miesieczne"), which is not allowed in a URL, so it becomes %20.
encoded <- URLencode(hrefs[hrefs_filtered])
# Why: show the links found, to check by eye that the scraping worked.
print(encoded)
# Why: the links are relative ("pub/TGE/..."), so we add "https://tge.pl/" in front to make full addresses.
links <- xml2::url_absolute(encoded, url)
# Why: check the full addresses before downloading.
print(links)
# Why: download.file() fails if the folder does not exist; recursive = TRUE also creates data/, showWarnings = FALSE stays quiet if it exists.
dir.create("../data/raw", recursive = TRUE, showWarnings = FALSE)
# Why: keep only the monthly indices file among the Excel links; mode = "wb" (binary) so the Excel file is not corrupted on Windows.
download.file(links[stringr::str_detect(links, "monthly_indices")], "../data/raw/tge_monthly_indices.xlsx", mode = "wb")
