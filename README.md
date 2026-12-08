# ⚡ Home Electricity Analyzer – Electricity Consumption and Cost Analysis

## 📌 Project Overview

Home Electricity Analyzer is an interactive application developed using R Programming to analyze household electricity consumption and calculate electricity costs based on appliance usage.

The project helps users understand how much electricity their household appliances consume, identify high-energy-consuming appliances, and estimate their electricity expenses.

It provides useful insights through data analysis, calculations, and visualizations, helping users make better decisions about electricity usage and energy conservation.

## 🎯 Objectives

- Calculate electricity consumption of household appliances.
- Estimate monthly electricity expenses.
- Identify appliances with the highest power consumption.
- Analyze daily and monthly electricity usage.
- Provide insights to reduce electricity consumption.
- Promote energy awareness and efficient electricity usage.

## 🛠️ Technologies Used

- **R Programming** – Data analysis and calculations.
- **Shiny** – Interactive application development.
- **ggplot2** – Data visualization.
- **dplyr** – Data manipulation.
- **readr** – CSV data importing.

## ✨ Key Features

- **Appliance Analysis:** Analyze electricity consumption for different household appliances.
- **Energy Consumption:** Calculate electricity usage in kilowatt-hours (kWh).
- **Cost Estimation:** Estimate electricity bills based on consumption.
- **Highest Consumption:** Identify the appliance consuming the most electricity.
- **Daily Average:** Calculate average daily electricity consumption.
- **Usage Percentage:** Display each appliance's contribution to total electricity usage.
- **Energy Saving Insights:** Provide suggestions to reduce electricity consumption.
- **Interactive Dashboard:** Present results through charts and summary statistics.

## 📊 Electricity Consumption Calculation

Electricity consumption is calculated using the formula:

```text
Energy Consumption (kWh) =
(Power (Watts) × Hours Used × Number of Days) / 1000
```

Electricity cost is calculated using:

```text
Electricity Cost = Total Energy Consumption × Unit Rate
```

## 📁 Dataset Details

The project uses a CSV dataset containing household appliance information.

| Column | Description |
|---|---|
| Appliance | Name of the electrical appliance |
| Hours_Per_Day | Daily usage hours |
| Power_Watts | Power rating of the appliance |
| Days | Number of days used |

### Sample Dataset

| Appliance | Hours/Day | Power (W) | Days |
|---|---:|---:|---:|
| Fan | 8 | 75 | 30 |
| AC | 5 | 1500 | 30 |
| TV | 4 | 120 | 30 |
| Refrigerator | 24 | 200 | 30 |
| Washing Machine | 1 | 500 | 12 |

## 📁 Project Structure

```text
Home-Electricity-Analyzer/
│
├── app.R
├── electricity_data.csv
└── README.md
```

## ⚙️ Installation and Setup

### Step 1: Install R and RStudio

Download and install R and RStudio.

### Step 2: Install Required Packages

Run the following commands in RStudio:

```r
install.packages("shiny")
install.packages("ggplot2")
install.packages("dplyr")
install.packages("readr")
```

### Step 3: Download the Project

Clone or download this repository from GitHub.

### Step 4: Run the Application

Open the project folder in RStudio and execute:

```r
shiny::runApp()
```

The application will open in your default web browser.

## 🌍 Applications

- Monitoring household electricity consumption.
- Estimating electricity expenses.
- Identifying high-energy-consuming appliances.
- Improving energy-saving habits.
- Promoting efficient electricity usage.

## 🔮 Future Enhancements

- Real-time electricity monitoring.
- Integration with smart energy meters.
- AI-based electricity consumption prediction.
- Personalized energy-saving recommendations.
- Electricity bill comparison across months.

## 👩‍💻 Developer

**Tejaswini B**

B.Tech – Artificial Intelligence and Data Science

## 📜 License

This project is developed for educational and academic purposes.
