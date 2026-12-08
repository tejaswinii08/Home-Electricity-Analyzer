# ============================================================
# HOME ELECTRICITY ANALYZER
# R SHINY DASHBOARD
# ============================================================


# ------------------------------------------------------------
# 1. LOAD LIBRARIES
# ------------------------------------------------------------

library(shiny)
library(shinydashboard)
library(ggplot2)
library(dplyr)
library(DT)

# ------------------------------------------------------------
# 2. READ CSV FILE
# ------------------------------------------------------------

data <- read.csv("home_electricity_data.csv")

# ------------------------------------------------------------
# 3. CALCULATE ENERGY CONSUMPTION
# ------------------------------------------------------------

data$Energy_kWh <- 
  data$Power_Watts * data$Hours_Per_Day * data$Days / 1000

# Total energy
total_energy <- sum(data$Energy_kWh)

# Average daily energy
average_daily <- total_energy / max(data$Days)

# Highest consuming appliance
highest_appliance <- data$Appliance[
  which.max(data$Energy_kWh)
]

# Percentage consumption
data$Percentage <- 
  (data$Energy_kWh / total_energy) * 100

# ------------------------------------------------------------
# 4. USER INTERFACE
# ------------------------------------------------------------

ui <- dashboardPage(
  
  # ----------------------------------------------------------
  # HEADER
  # ----------------------------------------------------------
  
  dashboardHeader(
    title = "Home Electricity Analyzer"
  ),
  
  # ----------------------------------------------------------
  # SIDEBAR
  # ----------------------------------------------------------
  
  dashboardSidebar(
    
    sidebarMenu(
      
      menuItem(
        "Overview",
        tabName = "overview",
        icon = icon("home")
      ),
      
      menuItem(
        "Appliance Analysis",
        tabName = "appliance",
        icon = icon("plug")
      ),
      
      menuItem(
        "Consumption Trends",
        tabName = "trends",
        icon = icon("chart-line")
      ),
      
      menuItem(
        "Energy Saving",
        tabName = "saving",
        icon = icon("leaf")
      ),
      
      menuItem(
        "Data",
        tabName = "data",
        icon = icon("table")
      )
      
    )
  ),
  
  # ----------------------------------------------------------
  # BODY
  # ----------------------------------------------------------
  
  dashboardBody(
    
    # Custom CSS
    tags$head(
      
      tags$style(HTML("

        .content-wrapper {
          background-color: #f4f6f9;
        }

        .box {
          border-radius: 10px;
        }

        .small-box {
          border-radius: 10px;
        }

        .main-header .logo {
          font-weight: bold;
        }

      "))
      
    ),
    
    tabItems(
      
      # ======================================================
      # 1. OVERVIEW
      # ======================================================
      
      tabItem(
        tabName = "overview",
        
        h2("Home Electricity Overview"),
        
        fluidRow(
          
          valueBoxOutput(
            "total_energy_box",
            width = 3
          ),
          
          valueBoxOutput(
            "bill_box",
            width = 3
          ),
          
          valueBoxOutput(
            "highest_box",
            width = 3
          ),
          
          valueBoxOutput(
            "daily_box",
            width = 3
          )
          
        ),
        
        fluidRow(
          
          box(
            title = "Energy Consumption by Appliance",
            status = "primary",
            solidHeader = TRUE,
            width = 7,
            
            plotOutput(
              "energy_bar",
              height = "400px"
            )
          ),
          
          box(
            title = "Consumption Percentage",
            status = "success",
            solidHeader = TRUE,
            width = 5,
            
            plotOutput(
              "percentage_plot",
              height = "400px"
            )
          )
          
        ),
        
        fluidRow(
          
          box(
            title = "Quick Energy Insight",
            status = "warning",
            solidHeader = TRUE,
            width = 12,
            
            uiOutput("quick_insight")
            
          )
          
        )
        
      ),
      
      # ======================================================
      # 2. APPLIANCE ANALYSIS
      # ======================================================
      
      tabItem(
        tabName = "appliance",
        
        h2("Appliance Analysis"),
        
        fluidRow(
          
          box(
            title = "Electricity Rate",
            status = "primary",
            solidHeader = TRUE,
            width = 4,
            
            numericInput(
              "rate",
              "Electricity Rate (₹ per kWh):",
              value = 7,
              min = 1,
              max = 50,
              step = 0.5
            )
            
          ),
          
          box(
            title = "Selected Appliance",
            status = "success",
            solidHeader = TRUE,
            width = 4,
            
            selectInput(
              "selected_appliance",
              "Choose an appliance:",
              choices = data$Appliance
            )
            
          )
          
        ),
        
        fluidRow(
          
          box(
            title = "Appliance Details",
            status = "info",
            solidHeader = TRUE,
            width = 12,
            
            tableOutput(
              "appliance_details"
            )
            
          )
          
        ),
        
        fluidRow(
          
          box(
            title = "Energy Consumption",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            
            plotOutput(
              "appliance_energy_chart",
              height = "450px"
            )
            
          )
          
        )
        
      ),
      
      # ======================================================
      # 3. CONSUMPTION TRENDS
      # ======================================================
      
      tabItem(
        tabName = "trends",
        
        h2("Consumption Trends"),
        
        fluidRow(
          
          box(
            title = "Daily Energy Consumption",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            
            plotOutput(
              "daily_chart",
              height = "450px"
            )
            
          )
          
        ),
        
        fluidRow(
          
          box(
            title = "Appliance Energy Comparison",
            status = "success",
            solidHeader = TRUE,
            width = 12,
            
            plotOutput(
              "comparison_chart",
              height = "450px"
            )
            
          )
          
        )
        
      ),
      
      # ======================================================
      # 4. ENERGY SAVING
      # ======================================================
      
      tabItem(
        tabName = "saving",
        
        h2("Energy Saving - What If Analysis"),
        
        fluidRow(
          
          box(
            title = "Select Appliance",
            status = "primary",
            solidHeader = TRUE,
            width = 4,
            
            selectInput(
              "saving_appliance",
              "Appliance:",
              choices = data$Appliance
            )
            
          ),
          
          box(
            title = "Reduce Usage",
            status = "warning",
            solidHeader = TRUE,
            width = 4,
            
            sliderInput(
              "reduction",
              "Reduce usage by:",
              min = 0,
              max = 100,
              value = 20,
              step = 5,
              post = "%"
            )
            
          ),
          
          box(
            title = "Electricity Rate",
            status = "info",
            solidHeader = TRUE,
            width = 4,
            
            numericInput(
              "saving_rate",
              "Rate (₹ per kWh):",
              value = 7,
              min = 1,
              max = 50,
              step = 0.5
            )
            
          )
          
        ),
        
        fluidRow(
          
          valueBoxOutput(
            "original_energy",
            width = 4
          ),
          
          valueBoxOutput(
            "new_energy",
            width = 4
          ),
          
          valueBoxOutput(
            "energy_saved",
            width = 4
          )
          
        ),
        
        fluidRow(
          
          valueBoxOutput(
            "money_saved",
            width = 4
          ),
          
          valueBoxOutput(
            "new_bill",
            width = 4
          ),
          
          valueBoxOutput(
            "saving_percent",
            width = 4
          )
          
        ),
        
        fluidRow(
          
          box(
            title = "Energy Saving Comparison",
            status = "success",
            solidHeader = TRUE,
            width = 12,
            
            plotOutput(
              "saving_chart",
              height = "400px"
            )
            
          )
          
        )
        
      ),
      
      # ======================================================
      # 5. DATA
      # ======================================================
      
      tabItem(
        tabName = "data",
        
        h2("Electricity Consumption Data"),
        
        fluidRow(
          
          box(
            title = "Home Appliance Dataset",
            status = "primary",
            solidHeader = TRUE,
            width = 12,
            
            DTOutput(
              "data_table"
            )
            
          )
          
        )
        
      )
      
    )
    
  )
  
)

# ============================================================
# 5. SERVER
# ============================================================

server <- function(input, output, session) {
  
  # ----------------------------------------------------------
  # OVERVIEW VALUE BOXES
  # ----------------------------------------------------------
  
  output$total_energy_box <- renderValueBox({
    
    valueBox(
      paste0(round(total_energy, 2), " kWh"),
      "Total Energy Consumption",
      icon = icon("bolt"),
      color = "blue"
    )
    
  })
  
  
  output$bill_box <- renderValueBox({
    
    bill <- total_energy * input$rate
    
    valueBox(
      paste0("₹", round(bill, 2)),
      "Estimated Electricity Bill",
      icon = icon("money-bill"),
      color = "green"
    )
    
  })
  
  
  output$highest_box <- renderValueBox({
    
    valueBox(
      highest_appliance,
      "Highest Energy Consumer",
      icon = icon("plug"),
      color = "yellow"
    )
    
  })
  
  
  output$daily_box <- renderValueBox({
    
    valueBox(
      paste0(round(average_daily, 2), " kWh"),
      "Average Daily Consumption",
      icon = icon("calendar-day"),
      color = "purple"
    )
    
  })
  
  
  # ----------------------------------------------------------
  # ENERGY BAR CHART
  # ----------------------------------------------------------
  
  output$energy_bar <- renderPlot({
    
    ggplot(
      data,
      aes(
        x = reorder(Appliance, Energy_kWh),
        y = Energy_kWh
      )
    ) +
      
      geom_col(
        fill = "steelblue"
      ) +
      
      coord_flip() +
      
      labs(
        x = "Appliance",
        y = "Energy Consumption (kWh)",
        title = "Energy Consumption by Appliance"
      ) +
      
      theme_minimal()
    
  })
  
  
  # ----------------------------------------------------------
  # PERCENTAGE CHART
  # ----------------------------------------------------------
  
  output$percentage_plot <- renderPlot({
    
    ggplot(
      data,
      aes(
        x = "",
        y = Percentage,
        fill = Appliance
      )
    ) +
      
      geom_bar(
        stat = "identity",
        width = 1
      ) +
      
      coord_polar("y") +
      
      labs(
        title = "Percentage of Total Energy Consumption"
      ) +
      
      theme_void()
    
  })
  
  
  # ----------------------------------------------------------
  # QUICK INSIGHT
  # ----------------------------------------------------------
  
  output$quick_insight <- renderUI({
    
    highest_value <- max(data$Energy_kWh)
    
    percentage <- 
      highest_value / total_energy * 100
    
    HTML(
      paste0(
        "<h4>💡 Energy Insight</h4>",
        "<p><b>",
        highest_appliance,
        "</b> is the highest energy-consuming appliance ",
        "with <b>",
        round(highest_value, 2),
        " kWh</b>.",
        "</p>",
        "<p>It contributes approximately <b>",
        round(percentage, 1),
        "%</b> of the total household electricity consumption.</p>",
        "<p>Reducing the usage of this appliance can help lower ",
        "overall electricity consumption.</p>"
      )
    )
    
  })
  
  
  # ----------------------------------------------------------
  # APPLIANCE DETAILS
  # ----------------------------------------------------------
  
  output$appliance_details <- renderTable({
    
    selected <- data[
      data$Appliance == input$selected_appliance,
    ]
    
    data.frame(
      
      Appliance = selected$Appliance,
      
      `Power (Watts)` = selected$Power_Watts,
      
      `Hours per Day` = selected$Hours_Per_Day,
      
      `Days Used` = selected$Days,
      
      `Energy (kWh)` =
        round(selected$Energy_kWh, 2),
      
      `Estimated Cost (₹)` =
        round(
          selected$Energy_kWh * input$rate,
          2
        )
      
    )
    
  })
  
  
  # ----------------------------------------------------------
  # APPLIANCE ENERGY CHART
  # ----------------------------------------------------------
  
  output$appliance_energy_chart <- renderPlot({
    
    ggplot(
      data,
      aes(
        x = reorder(Appliance, Energy_kWh),
        y = Energy_kWh
      )
    ) +
      
      geom_col(
        fill = "darkgreen"
      ) +
      
      coord_flip() +
      
      labs(
        x = "Appliance",
        y = "Energy (kWh)",
        title = "Energy Consumption of Appliances"
      ) +
      
      theme_minimal()
    
  })
  
  
  # ----------------------------------------------------------
  # DAILY CONSUMPTION
  # ----------------------------------------------------------
  
  output$daily_chart <- renderPlot({
    
    daily_data <- data.frame(
      
      Appliance = data$Appliance,
      
      Daily_Energy =
        data$Power_Watts *
        data$Hours_Per_Day /
        1000
      
    )
    
    ggplot(
      daily_data,
      aes(
        x = reorder(Appliance, Daily_Energy),
        y = Daily_Energy
      )
    ) +
      
      geom_col(
        fill = "orange"
      ) +
      
      coord_flip() +
      
      labs(
        x = "Appliance",
        y = "Daily Energy (kWh)",
        title = "Average Daily Energy Consumption"
      ) +
      
      theme_minimal()
    
  })
  
  
  # ----------------------------------------------------------
  # COMPARISON CHART
  # ----------------------------------------------------------
  
  output$comparison_chart <- renderPlot({
    
    ggplot(
      data,
      aes(
        x = reorder(Appliance, Energy_kWh),
        y = Energy_kWh
      )
    ) +
      
      geom_col(
        fill = "purple"
      ) +
      
      coord_flip() +
      
      labs(
        x = "Appliance",
        y = "Energy (kWh)",
        title = "Monthly Appliance Energy Comparison"
      ) +
      
      theme_minimal()
    
  })
  
  
  # ==========================================================
  # WHAT-IF ENERGY SAVING ANALYSIS
  # ==========================================================
  
  saving_data <- reactive({
    
    selected <- data[
      data$Appliance == input$saving_appliance,
    ]
    
    original <- selected$Energy_kWh
    
    reduction <- input$reduction / 100
    
    new_energy <- original * (1 - reduction)
    
    saved <- original - new_energy
    
    list(
      
      original = original,
      
      new = new_energy,
      
      saved = saved
      
    )
    
  })
  
  
  # ----------------------------------------------------------
  # ORIGINAL ENERGY
  # ----------------------------------------------------------
  
  output$original_energy <- renderValueBox({
    
    valueBox(
      
      paste0(
        round(saving_data()$original, 2),
        " kWh"
      ),
      
      "Original Energy",
      
      icon = icon("bolt"),
      
      color = "blue"
      
    )
    
  })
  
  
  # ----------------------------------------------------------
  # NEW ENERGY
  # ----------------------------------------------------------
  
  output$new_energy <- renderValueBox({
    
    valueBox(
      
      paste0(
        round(saving_data()$new, 2),
        " kWh"
      ),
      
      "Energy After Reduction",
      
      icon = icon("leaf"),
      
      color = "green"
      
    )
    
  })
  
  
  # ----------------------------------------------------------
  # ENERGY SAVED
  # ----------------------------------------------------------
  
  output$energy_saved <- renderValueBox({
    
    valueBox(
      
      paste0(
        round(saving_data()$saved, 2),
        " kWh"
      ),
      
      "Energy Saved",
      
      icon = icon("arrow-down"),
      
      color = "yellow"
      
    )
    
  })
  
  
  # ----------------------------------------------------------
  # MONEY SAVED
  # ----------------------------------------------------------
  
  output$money_saved <- renderValueBox({
    
    money <- 
      saving_data()$saved *
      input$saving_rate
    
    valueBox(
      
      paste0(
        "₹",
        round(money, 2)
      ),
      
      "Estimated Money Saved",
      
      icon = icon("money-bill"),
      
      color = "green"
      
    )
    
  })
  
  
  # ----------------------------------------------------------
  # NEW BILL
  # ----------------------------------------------------------
  
  output$new_bill <- renderValueBox({
    
    original_bill <- 
      saving_data()$original *
      input$saving_rate
    
    new_bill <- 
      saving_data()$new *
      input$saving_rate
    
    valueBox(
      
      paste0(
        "₹",
        round(new_bill, 2)
      ),
      
      "New Appliance Cost",
      
      icon = icon("receipt"),
      
      color = "blue"
      
    )
    
  })
  
  
  # ----------------------------------------------------------
  # SAVING PERCENTAGE
  # ----------------------------------------------------------
  
  output$saving_percent <- renderValueBox({
    
    valueBox(
      
      paste0(
        input$reduction,
        "%"
      ),
      
      "Usage Reduction",
      
      icon = icon("percent"),
      
      color = "purple"
      
    )
    
  })
  
  
  # ----------------------------------------------------------
  # SAVING COMPARISON CHART
  # ----------------------------------------------------------
  
  output$saving_chart <- renderPlot({
    
    comparison <- data.frame(
      
      Type = c(
        "Original Energy",
        "After Reduction"
      ),
      
      Energy = c(
        saving_data()$original,
        saving_data()$new
      )
      
    )
    
    ggplot(
      comparison,
      aes(
        x = Type,
        y = Energy
      )
    ) +
      
      geom_col(
        fill = "steelblue",
        width = 0.6
      ) +
      
      labs(
        title = paste(
          "Energy Saving Analysis:",
          input$saving_appliance
        ),
        
        x = "",
        
        y = "Energy Consumption (kWh)"
      ) +
      
      theme_minimal()
    
  })
  
  
  # ----------------------------------------------------------
  # DATA TABLE
  # ----------------------------------------------------------
  
  output$data_table <- renderDT({
    
    display_data <- data
    
    display_data$Energy_kWh <-
      round(
        display_data$Energy_kWh,
        2
      )
    
    display_data$Percentage <-
      round(
        display_data$Percentage,
        2
      )
    
    datatable(
      
      display_data,
      
      options = list(
        
        pageLength = 10,
        
        scrollX = TRUE
        
      ),
      
      rownames = FALSE
      
    )
    
  })
  
}

# ============================================================
# 6. RUN APPLICATION
# ============================================================

shinyApp(
  ui = ui,
  server = server
)