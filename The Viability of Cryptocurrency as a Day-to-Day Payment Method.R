#loading all the necessary packages
install.packages("plotrix")
install.packages("highcharter")

library(tidyverse)                                     # used for data manipulation and visualization
library(lmtest)                                        # used for OLS regression analysis
library(dplyr)                                        # used for data cleaning and manipulation
library(sandwich)
library(ggplot2)
library(lubridate)
library(stargazer)
library(broom)

library(readxl)
#(i) Hypotheses 4
Adoption_Index <- read_excel("Final Project/Adoption Index.xlsx")
View(Adoption_Index) 

df_ai <- data.frame (Adoption_Index)                #creating data into data frame

colnames(df_ai)

df_ai$Overall.index.ranking <- as.numeric(df_ai$Overall.index.ranking)
df_ai$Centralized.service.value.received.ranking <- 
                   as.numeric(df_ai$Centralized.service.value.received.ranking)
df_ai$Retail.centralized.service.value.received.ranking <- 
             as.numeric(df_ai$Retail.centralized.service.value.received.ranking)
df_ai$P2P.exchange.trade.volume.ranking <- 
                             as.numeric(df_ai$P2P.exchange.trade.volume.ranking)
df_ai$DeFi.value.received.ranking <- 
                                   as.numeric(df_ai$DeFi.value.received.ranking)
df_ai$Retail.DeFi.value.received.ranking <- 
                            as.numeric(df_ai$Retail.DeFi.value.received.ranking)

#Building a model for OLS Regression
df_ai_model <- lm(Overall.index.ranking ~ Centralized.service.value.received.ranking 
            + Retail.centralized.service.value.received.ranking
            + P2P.exchange.trade.volume.ranking + DeFi.value.received.ranking
            + Retail.DeFi.value.received.ranking, data = df_ai)

summary(df_ai_model)                                                                #summary method

coef(df_ai_model)

coeftest(df_ai_model, vcov = vcovHC(df_ai_model, type="HC1"))      #robust method


# Creating a scatter plot with regression line 
plot(df_ai$P2P.exchange.trade.volume.ranking, df_ai$Overall.index.ranking,
     xlab = "P2P Exchange Trade Volume Ranking",
     ylab = "Overall Index Ranking",
     main = "Scatter Plot with Country Labels",
     pch = 19, col = "blue")

# Adding country labels
text(df_ai$P2P.exchange.trade.volume.ranking, df_ai$Overall.index.ranking,
     labels = df_ai$Country, pos = 4, cex = 0.7, col = "darkred")

# Selecting key variables to summarise
descriptive_table <- df_ai %>%
summarise(
    Mean_Overall = mean(Overall.index.ranking, na.rm = TRUE),            # stats for Overall.index.ranking
    SD_Overall = sd(Overall.index.ranking, na.rm = TRUE),
    Min_Overall = min(Overall.index.ranking, na.rm = TRUE),
    Max_Overall = max(Overall.index.ranking, na.rm = TRUE),
    
    Mean_Centralized = mean(Centralized.service.value.received.ranking, na.rm = TRUE), # stats for Centralized.service
    SD_Centralized = sd(Centralized.service.value.received.ranking, na.rm = TRUE),
    Min_Centralized = min(Centralized.service.value.received.ranking, na.rm = TRUE),
    Max_Centralized = max(Centralized.service.value.received.ranking, na.rm = TRUE),
    
    Mean_Retail_Centralized = mean(Retail.centralized.service.value.received.ranking, na.rm = TRUE), # stats for Retail.centralized.
    SD_Retail_Centralized = sd(Retail.centralized.service.value.received.ranking, na.rm = TRUE),
    Min_Retail_Centralized = min(Retail.centralized.service.value.received.ranking, na.rm = TRUE),
    Max_Retail_Centralized = max(Retail.centralized.service.value.received.ranking, na.rm = TRUE),
    
    Mean_P2P = mean(P2P.exchange.trade.volume.ranking, na.rm = TRUE),             # stats for P2P.exchange.trade.volume.ranking
    SD_P2P = sd(P2P.exchange.trade.volume.ranking, na.rm = TRUE),
    Min_P2P = min(P2P.exchange.trade.volume.ranking, na.rm = TRUE),
    Max_P2P = max(P2P.exchange.trade.volume.ranking, na.rm = TRUE),
    
    Mean_DeFi = mean(DeFi.value.received.ranking, na.rm = TRUE),                  #stats for DeFi.value.received.ranking
    SD_DeFi = sd(DeFi.value.received.ranking, na.rm = TRUE),
    Min_DeFi = min(DeFi.value.received.ranking, na.rm = TRUE),
    Max_DeFi = max(DeFi.value.received.ranking, na.rm = TRUE),
    
    Mean_Retail_DeFi = mean(Retail.DeFi.value.received.ranking, na.rm = TRUE),    #stats for Retail.DeFi.value.received.ranking
    SD_Retail_DeFi = sd(Retail.DeFi.value.received.ranking, na.rm = TRUE),
    Min_Retail_DeFi = min(Retail.DeFi.value.received.ranking, na.rm = TRUE),
    Max_Retail_DeFi = max(Retail.DeFi.value.received.ranking, na.rm = TRUE)
  )

# Converting the summarized table 
summary_data <- data.frame(
  Variable = c(
    "Overall Index", "Centralized Service", "Retail Centralized Service", "P2P Exchange", 
    "DeFi", "Retail DeFi"
  ),
  Mean = c(
    descriptive_table$Mean_Overall,
    descriptive_table$Mean_Centralized,
    descriptive_table$Mean_Retail_Centralized,
    descriptive_table$Mean_P2P,
    descriptive_table$Mean_DeFi,
    descriptive_table$Mean_Retail_DeFi
  ),
  Standard_Deviation = c(
    descriptive_table$SD_Overall,
    descriptive_table$SD_Centralized,
    descriptive_table$SD_Retail_Centralized,
    descriptive_table$SD_P2P,
    descriptive_table$SD_DeFi,
    descriptive_table$SD_Retail_DeFi
  ),
  Minimum = c(
    descriptive_table$Min_Overall,
    descriptive_table$Min_Centralized,
    descriptive_table$Min_Retail_Centralized,
    descriptive_table$Min_P2P,
    descriptive_table$Min_DeFi,
    descriptive_table$Min_Retail_DeFi
  ),
  Maximum = c(
    descriptive_table$Max_Overall,
    descriptive_table$Max_Centralized,
    descriptive_table$Max_Retail_Centralized,
    descriptive_table$Max_P2P,
    descriptive_table$Max_DeFi,
    descriptive_table$Max_Retail_DeFi
  )
)

# Using stargazer to display the table
stargazer(
  summary_data, 
  type = "text", 
  title = "Descriptive Statistics for Selected Variables", 
  summary = FALSE
)

# Using stargazer to display the Regression model
stargazer(df_ai_model, type = "text", title = "Regression Results", digits = 3)

#(ii) Hypotheses 2
library(readxl)
Crypto_Taxes <- read_excel("Final Project/Crypto Taxes.xlsx")
View(Crypto_Taxes)   

df_ct <- data.frame (Crypto_Taxes)                  #creating data into data frame

colnames(df_ct)

str(df_ct)

colSums(is.na(df_ct))

# Converting numeric percentages to decimals
df_ct$Long.term.crypto.tax.average.2023 <- df_ct$Long.term.crypto.tax.average.2023 / 100
df_ct$Long.term.crypto.tax.average.2024 <- df_ct$Long.term.crypto.tax.average.2024 / 100

head(df_ct)

df_ct$TaxChange <- df_ct$Long.term.crypto.tax.average.2024 - df_ct$Long.term.crypto.tax.average.2023

head(df_ct$TaxChange)

df_ct_model <- lm(TaxChange ~ Long.term.crypto.tax.average.2023, data = df_ct)

summary(df_ct_model)

coef(df_ct_model)

coeftest(df_ct_model, vcov = vcovHC(df_ai_model, type="HC1"))                       #robust method

par(mfrow=c(2,2))
plot(df_ct_model)

# Creating scatter plot for tax rates
plot(
  df_ct$Long.term.crypto.tax.average.2023,  
  df_ct$Long.term.crypto.tax.average.2024,  
  xlab = "Long-term Crypto Tax Average (2023)",  
  ylab = "Long-term Crypto Tax Average (2024)",  
  main = "Relationship Between Tax Rates (2023 vs. 2024)",  
  col = "blue",  # Point color
  pch = 19       # Point shape
)

# Adding a regression line to highlight the trend
abline(
  lm(Long.term.crypto.tax.average.2024 ~ Long.term.crypto.tax.average.2023, data = df_ct),
  col = "red",
  lwd = 2,
  lty = 2  
)

# Creating Descriptive Statistics
df_ct_summary <- df_ct %>%
  summarise(
    Mean_Tax_2023 = mean(Long.term.crypto.tax.average.2023, na.rm = TRUE),
    SD_Tax_2023 = sd(Long.term.crypto.tax.average.2023, na.rm = TRUE),
    Min_Tax_2023 = min(Long.term.crypto.tax.average.2023, na.rm = TRUE),
    Max_Tax_2023 = max(Long.term.crypto.tax.average.2023, na.rm = TRUE),
    
    Mean_Tax_2024 = mean(Long.term.crypto.tax.average.2024, na.rm = TRUE),
    SD_Tax_2024 = sd(Long.term.crypto.tax.average.2024, na.rm = TRUE),
    Min_Tax_2024 = min(Long.term.crypto.tax.average.2024, na.rm = TRUE),
    Max_Tax_2024 = max(Long.term.crypto.tax.average.2024, na.rm = TRUE)
  )

# Creating summary data frame for stargazer
df_ct_summary_data <- data.frame(
  Tax_Rate = c("2023", "2024"),
  Mean = c(df_ct_summary$Mean_Tax_2023, df_ct_summary$Mean_Tax_2024),
  SD = c(df_ct_summary$SD_Tax_2023, df_ct_summary$SD_Tax_2024),
  Min = c(df_ct_summary$Min_Tax_2023, df_ct_summary$Min_Tax_2024),
  Max = c(df_ct_summary$Max_Tax_2023, df_ct_summary$Max_Tax_2024)
)

# Using stargazer to display the Crypto Taxes table
stargazer(df_ct_summary_data, 
          type = "text", 
          title = "Descriptive Statistics for Crypto Taxes (2023 vs 2024)", 
          summary = FALSE, 
          rownames = FALSE)

# Using stargazer to display the Regression model
stargazer(df_ct_model, type = "text", title = "Regression Results", digits = 3)

#(iii) Hypotheses 3
library(readxl)
BP <- read_excel("Final Project/BP.xlsx")
View(BP)                             

df_bp <- data.frame (BP)

colnames(df_bp)
str(df_bp)

df_bp$Date <- as.Date(df_bp$Date, format = "%Y-%m-%d")

any(is.na(df_bp))

df_bp$Price <- as.numeric(df_bp$Price)

df_bp$Date_numeric <- as.numeric(df_bp$Date)

df_bp_model <- lm(Price ~ Date_numeric, data = df_bp)

summary(df_bp_model)

coef(df_bp_model)

coeftest(df_bp_model, vcov = vcovHC(df_bp_model, type="HC1"))                         #robust method

#Predicting Values for Visualization
df_bp$predicted_price <- predict(df_bp_model)

#Plotting Actual vs Predicted Price Growth Over Time
ggplot(df_bp, aes(x = Date)) +
  geom_line(aes(y = Price), color = "steelblue", size = 1) +                           # Actual prices
  geom_line(aes(y = predicted_price), color = "red", linetype = "dashed", size = 1) +  # Predicted prices
  labs(title = "Bitcoin Price Growth Over Time (2023)",
       x = "Date",
       y = "Price (USD)") +
  theme_minimal()

#Creating descriptive statistics table 
df_bp_summary <- df_bp %>%
  summarise(
    Mean_Price = mean(Price, na.rm = TRUE),
    SD_Price = sd(Price, na.rm = TRUE),
    Min_Price = min(Price, na.rm = TRUE),
    Max_Price = max(Price, na.rm = TRUE)
  )

# Creating summary data frame 
df_bp_summary_data <- data.frame(
  Statistic = c("Bitcoin Price"),
  Mean = df_bp_summary$Mean_Price,
  SD = df_bp_summary$SD_Price,
  Min = df_bp_summary$Min_Price,
  Max = df_bp_summary$Max_Price
)

# Using stargazer to display the Bitcoin Prices table
stargazer(df_bp_summary_data, 
          type = "text", 
          title = "Descriptive Statistics for Bitcoin Prices", 
          summary = FALSE, 
          rownames = FALSE)

# Using stargazer to display the Regression model
stargazer(df_bp_model, type = "text", title = "Regression Results", digits = 3)


##Combining model 
df_combined <- merge(df_ai, df_ct, by = "Country", all = TRUE)
df_combined <- merge(df_combined, df_bp, by = NULL, all = TRUE)

# Verifying the combined data set
str(df_combined)
head(df_combined)

combined_df_model <- lm(Overall.index.ranking ~ P2P.exchange.trade.volume.ranking + 
                       TaxChange + Price, data = df_combined)

summary(combined_df_model)

coeftest(combined_df_model, vcov = vcovHC(combined_df_model, type = "HC1"))

df_sorted <- df_combined[order(df_combined$Overall.index.ranking),]

#Creating a bar chart
ggplot(df_sorted, aes(x = Country, y = Overall.index.ranking)) +
  geom_bar(stat = "identity", fill = "steelblue") +
  labs(title = "Country-Wise Cryptocurrency Adoption Index",
       x = "Country", y = "Overall Index Ranking") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

df_combined_clean <- df_combined %>%
  filter(!is.na(P2P.exchange.trade.volume.ranking) & !is.na(Overall.index.ranking))

# Plot with clean data
ggplot(df_combined_clean, aes(x = P2P.exchange.trade.volume.ranking, y = Overall.index.ranking)) +
  geom_point(color = "blue") +
  geom_smooth(method = "lm", color = "red", linetype = "dashed") +
  labs(title = "P2P Activity vs Adoption Index",
       x = "P2P Exchange Trade Volume Ranking",
       y = "Overall Index Ranking") +
  theme_minimal()

#summarising the combined data
df_combined_summary <- df_combined %>%
  select(Country, Overall.index.ranking, P2P.exchange.trade.volume.ranking, TaxChange, Price) %>%
  head()

summary_stats <- df_combined_summary %>%
  summarise(
    Mean_Overall = mean(Overall.index.ranking, na.rm = TRUE),
    SD_Overall = sd(Overall.index.ranking, na.rm = TRUE),
    Mean_P2P = mean(P2P.exchange.trade.volume.ranking, na.rm = TRUE),
    SD_P2P = sd(P2P.exchange.trade.volume.ranking, na.rm = TRUE),
    Mean_TaxChange = mean(TaxChange, na.rm = TRUE),
    SD_TaxChange = sd(TaxChange, na.rm = TRUE),
    Mean_Price = mean(Price, na.rm = TRUE),
    SD_Price = sd(Price, na.rm = TRUE)
  )

# Converting to data frame for stargazer
summary_data <- data.frame(
  Statistic = c("Mean", "Standard Deviation"),
  Overall_Index = c(summary_stats$Mean_Overall, summary_stats$SD_Overall),
  P2P_Exchange_Volume = c(summary_stats$Mean_P2P, summary_stats$SD_P2P),
  Tax_Change = c(summary_stats$Mean_TaxChange, summary_stats$SD_TaxChange),
  Bitcoin_Price = c(summary_stats$Mean_Price, summary_stats$SD_Price)
)

# Using stargazer to display summary
stargazer(summary_data, 
          type = "text", 
          title = "Summary Statistics for Combined Dataset", 
          summary = FALSE, 
          rownames = TRUE)

# Using stargazer to display regression result
stargazer(df_combined_clean, 
          type = "text", 
          title = "Regression Results for Cryptocurrency Adoption Model",
          out = NULL, 
          digits = 3)
