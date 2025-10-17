packageLoad <-
  function(x) {
    for (i in 1:length(x)) {
      if (!x[i] %in% installed.packages()) {
        install.packages(x[i])
      }
      library(x[i], character.only = TRUE)
    }
  }

# 创建一个包含所需包名的向量
packages <- c(
  'tidyverse',
  'palmerpenguins',
  'rmarkdown',
  'lterdatasampler',
  'rstatix',
  'lubridate',
  'dataRetrieval',
  'httr',
  'jsonlite'
  
  
)

# 使用自定义函数加载这些包
packageLoad(packages)