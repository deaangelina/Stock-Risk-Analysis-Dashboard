#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.
#
# Find out more about building applications with Shiny here:
#
#    https://shiny.posit.co/
#


library(shiny)
library(shinydashboard)
library(ggplot2)
library(moments)

ui <- dashboardPage(
  skin = "blue",
  
  dashboardHeader(title = "📊 VaR Saham"),
  
  dashboardSidebar(
    sidebarMenu(
      menuItem("Home", tabName = "home", icon = icon("home")),
      menuItem("Statistik & EDA", tabName = "stat", icon = icon("chart-bar")),
      menuItem("Uji Asumsi", tabName = "uji", icon = icon("check")),
      menuItem("VaR", tabName = "var", icon = icon("chart-line")),
      
      tags$hr(),
      
      fileInput("file", "Upload Data Saham (CSV)"),
      selectInput("stock", "Pilih Saham:", choices = NULL),
      
      helpText("Format CSV:"),
      helpText("• Kolom numerik = harga saham"),
      helpText("• Opsional: kolom Date"),
      
      numericInput("invest", "Nilai Investasi (Rp)", 10000000),
      numericInput("conf", "Confidence Level (%)", 95),
      
      selectInput("method", "Metode VaR",
                  c("Historical","Variance-Covariance","Monte Carlo","Cornish-Fisher")),
      
      numericInput("nSim", "Simulasi Monte Carlo", 1000)
    )
  ),
  
  dashboardBody(
    
    tags$style(HTML("
    
    body {background:#f5f6fa;}
    
    /* SIDEBAR */
    .main-sidebar {
      background:#0f1c2e !important;
    }
    .sidebar-menu>li>a {color:#cbd5e1;}
    .sidebar-menu>li.active>a {
      background:linear-gradient(90deg,#5f6edc,#8e44ad);
      color:white;
      border-radius:8px;
    }

    /* HEADER */
    .main-header .logo {
      background:linear-gradient(90deg,#5f6edc,#8e44ad);
      color:white;
    }

    /* HERO */
    .hero {
      background:linear-gradient(135deg,#5f6edc,#8e44ad);
      color:white;
      padding:30px;
      border-radius:20px;
      text-align:center;
      margin-bottom:20px;
    }

    /* CARD */
    .card {
      background:white;
      border-radius:15px;
      padding:20px;
      box-shadow:0 4px 15px rgba(0,0,0,0.08);
      margin-bottom:20px;
    }

    /* ICON BULAT */
    .icon {
      width:50px;height:50px;border-radius:50%;
      display:flex;align-items:center;justify-content:center;
      color:white;font-size:20px;margin-right:15px;
    }

    .blue{background:#5f6edc;}
    .green{background:#27ae60;}
    .orange{background:#f39c12;}

    .flex{display:flex;align-items:center;}

    /* BUBBLE */
    .bubble-card{
      padding:15px;
      border-radius:20px;
      text-align:center;
      margin:10px 5px;
      font-weight:600;
      }

    /* warna pastel mirip gambar */
      .b1{background:#e3e9ff; color:#2f55d4;}
      .b2{background:#d8f8e8; color:#1e8449;}
      .b3{background:#efe3ff; color:#6c3483;}
      .b4{background:#ffe3e3; color:#c0392b;}
      .b5{background:#fff2cc; color:#b7950b;}

      .nim{
       font-size:12px;
       opacity:0.7;
      }

    /* STAT CARD */
      .stat-card{
      display:flex;
      justify-content:space-between;
      align-items:center;
      padding:20px;
      border-radius:15px;
      margin-bottom:15px;
      }

      .stat-left{
      display:flex;
      align-items:center;
      gap:15px;
      } 

      .stat-left p{
      margin:0;
      font-size:12px;
      opacity:0.7;
      }

      .stat-value{
      font-size:20px;
      font-weight:bold;
      }

    /* ICON BULAT */
      .icon-circle{
      width:45px;
      height:45px;
      border-radius:50%;
      display:flex;
      align-items:center;
      justify-content:center;
      color:white;
      }

    /* WARNA */
      .sc1{background:#e3e9ff;}
      .sc2{background:#e0f7ea;}
      .sc3{background:#fff4d6;}
      .sc4{background:#f2e9ff;}

      .ic1{background:#4a6cf7;}
      .ic2{background:#27ae60;}
      .ic3{background:#f39c12;}
      .ic4{background:#8e44ad;}

    /* INTERPRETASI UNGU */
      .interpret-card{
      background:#f2e9ff;
      border-radius:15px;
      padding:20px;
      margin-top:10px;
      }

    /* VALUE TEXT */
    .value{
      font-size:20px;
      font-weight:bold;
    }

    /* VAR BOX */
    .varbox{
      border-radius:15px;
      padding:15px;
    }
    .v1{background:#e3e9ff;}
    .v2{background:#e0f7ea;}
    
    /* TAMBAHAN BARU DI SINI */
    .card table {
    width:100%;
    text-align:center;
    }
    
    /* TAMBAHAN BARU */
    .interpret-card{
      background:#f2e9ff;
      border-radius:15px;
      padding:20px;
      margin-top:10px;
      margin-bottom:25px; /* jarak ke bawah */
    }

    .shiny-plot-output {
      margin-bottom:20px;
    }
    
    /* BOX DESKRIPTIF */
    .desc-card{
      background:#eef2ff;  /* warna soft ungu kebiruan */
      border-radius:15px;
    }
    
    /* TABLE CENTER */
    .desc-card table{
      width:100%;
      text-align:center;
      border-collapse:collapse;
    }
    
    /* HEADER TABLE */
    .desc-card th{
      font-weight:bold;
      text-align:center;
      padding:10px;
    }
    
    /* ISI TABLE */
    .desc-card td{
      padding:10px;
      text-align:center;
    }
    
    /* BIAR LEBIH RAPI */
    .desc-card table tr{
      border-bottom:1px solid #ddd;
    }
    
    .desc-card th{
      background:#dfe6ff;
    }
    
    /* CARD UJI */
    .uji-card{
      display:flex;
      justify-content:space-between;
      align-items:center;
      padding:20px;
      border-radius:15px;
      margin-bottom:10px;
    }
    
    .uji-blue{
      background:#e3e9ff;
    }
    
    .uji-green{
      background:#e0f7ea;
    }
    
    .uji-left{
      display:flex;
      align-items:center;
      gap:15px;
    }
    
    .uji-left p{
      margin:0;
      font-size:12px;
      opacity:0.7;
    }
    
    /* ICON BULAT */
    .uji-icon{
      width:45px;
      height:45px;
      border-radius:50%;
      background:#4a6cf7;
      color:white;
      display:flex;
      align-items:center;
      justify-content:center;
      font-weight:bold;
    }
    
    .uji-icon.green{
      background:#27ae60;
    }
    
    /* P-VALUE */
    .uji-right{
      background:white;
      padding:10px 20px;
      border-radius:10px;
      font-weight:bold;
    }
    
    .green-text{
      color:#27ae60;
    }
    
    /* INTERPRETASI */
    .uji-interpret{
      margin-bottom:15px;
      font-size:13px;
    }
    
    /* VAR CARD */
    .var-card{
      border-radius:15px;
      padding:20px;
    }
    
    .vblue{
      background:#e3e9ff;
    }
    
    .vgreen{
      background:#e0f7ea;
    }
    
    .var-value{
      font-size:22px;
      font-weight:bold;
    }
    
    .green-text{
      color:#27ae60;
    }
    
    .var-card p{
    font-size:12px;
    opacity:0.7;
    }

    ")),
    
    tabItems(
      
      # ================= HOME =================
      tabItem("home",
              
              # HERO
              div(class="hero",
                  h2(strong("🏠︎︎ Dashboard Analisis Risiko Saham")),
                  p("Analisis return log dan pengukuran risiko menggunakan Value at Risk (VaR)")
              ),
              
              # DESKRIPSI
              div(class="card",
                  div(class="flex",
                      div(class="icon blue", icon("file")),
                      div(
                        h4(strong("Deskripsi")),
                        p("Aplikasi untuk analisis return saham dan menghitung risiko kerugian memnggunakan metode Value at Risk (VaR).")
                      )
                  )
              ),
              
              # PENJELASAN DATA
              div(class="card",
                  div(class="flex",
                      div(class="icon green", icon("database")),
                      div(
                        h4(strong("Penjelasan Data")),
                        p("Data yang digunakan merupakan harga penutupan saham yang kemudian dikonversi menjadi log return untuk analisis risiko.")
                      )
                  )
              ),
              
              # IDENTITAS KELOMPOK
              div(class="card",
                  div(class="flex",
                      div(class="icon orange", icon("users")),
                      h4(strong("Identitas Kelompok"))
                  ),
                  
                  br(),
                  
                  # ===== ROW 1 (3 ORANG) =====
                  fluidRow(
                    column(4,
                           div(class="bubble-card b1",
                               strong("Dea Angelina Syafitri"),
                               br(),
                               span(class="nim","24050123140118")
                           )
                    ),
                    column(4,
                           div(class="bubble-card b2",
                               strong("Intan Nabila Azhar"),
                               br(),
                               span(class="nim","24050123140148")
                           )
                    ),
                    column(4,
                           div(class="bubble-card b3",
                               strong("Alya Rizqi Qanita"),
                               br(),
                               span(class="nim","24050123140149")
                           )
                    )
                  ),
                  
                  # ===== ROW 2 (2 ORANG) =====
                  fluidRow(
                    column(6,
                           div(class="bubble-card b4",
                               strong("Diva Mutiara Aqila"),
                               br(),
                               span(class="nim","24050123140163")
                           )
                    ),
                    column(6,
                           div(class="bubble-card b5",
                               strong("Intan Cahyaningtyas"),
                               br(),
                               span(class="nim","24050123140167")
                           )
                    )
                  )
              )
      ),
      
      # ================= STAT =================
      tabItem("stat",
              
              div(class="card",
                  
                  h4(strong(icon("chart-bar"), " Statistik & Exploratory Data Analysis (EDA)")),
                  
                  br(),
                  
                  fluidRow(
                    
                    # MEAN
                    column(6,
                           div(class="stat-card sc1",
                               div(class="stat-left",
                                   div(class="icon-circle ic1", icon("chart-line")),
                                   div(
                                     strong("Mean Return"),
                                     p("Rata-rata return yang menunjukkan return harian portofolio secara keseluruhan.")
                                   )
                               ),
                               div(class="stat-value", textOutput("mean"))
                           )
                    ),
                    
                    # RISK
                    column(6,
                           div(class="stat-card sc2",
                               div(class="stat-left",
                                   div(class="icon-circle ic2", icon("shield-alt")),
                                   div(
                                     strong("Risk (Standar Deviasi)"),
                                     p("Mengukur tingkat volatilitas atau risiko return. Semakin besar, semakin berisiko.")
                                   )
                               ),
                               div(class="stat-value", textOutput("sd"))
                           )
                    )
                  ),
                  
                  fluidRow(
                    
                    # SKEWNESS
                    column(6,
                           div(class="stat-card sc3",
                               div(class="stat-left",
                                   div(class="icon-circle ic3", icon("balance-scale")),
                                   div(
                                     strong("Skewness"),
                                     p(HTML("Mengukur kemencengan distribusi.<br>
                                           Nilai negatif = condong ke kiri (lebih banyak return negatif)."))
                                   )
                               ),
                               div(class="stat-value", textOutput("skew"))
                           )
                    ),
                    
                    # KURTOSIS
                    column(6,
                           div(class="stat-card sc4",
                               div(class="stat-left",
                                   div(class="icon-circle ic4", icon("chart-area")),
                                   div(
                                     strong("Kurtosis"),
                                     p(HTML("Mengukur keruncingan distribusi.<br>
                                             Nilai >3 = lebih runcing (fat tail).<br>
                                             Nilai <3 = lebih datar."))
                                   )
                               ),
                               div(class="stat-value", textOutput("kurt"))
                           )
                    )
                  )
              ),
              
              # INTERPRETASI (UNGU)
              div(class="interpret-card",
                  strong("Interpretasi Statistik"),
                  br(),
                  htmlOutput("stat_text")
              ),
      
              # ================= PLOT =================
              div(class="card",
                  h4(strong("Visualisasi Return")),
          
                  fluidRow(
                   column(6, plotOutput("ts_plot")),
                   column(6, plotOutput("hist_plot"))
                  ),
          
                 fluidRow(
                  column(6, plotOutput("density_plot")),
                  column(6, plotOutput("qq_plot"))
                )
              ),
      
             # ================= DESKRIPTIF =================
             div(class="card desc-card",
                 h4(strong("Statistik Deskriptif")),
                 tableOutput("desc_table")
                )
              ),
      
      # ================= UJI =================
      tabItem("uji",
              
              div(class="card",
                  
                  h4(strong(icon("check-circle"), " Uji Asumsi")),
                  
                  br(),
                  
                  # ===== JARQUE-BERA =====
                  div(class="uji-card uji-blue",
                      
                      div(class="uji-left",
                          div(class="uji-icon", "JB"),
                          div(
                            strong("Uji Jarque-Bera (Normalitas)"),
                            p("Menguji apakah distribusi return berdistribusi normal. Hipotesis nol: data berdistribusi normal.")
                          )
                      ),
                      
                      div(class="uji-right",
                          textOutput("pval")
                      )
                  ),
                  
                  div(class="uji-interpret",
                      htmlOutput("uji_text")
                  ),
                  
                  br(),
                  
                  # ===== LJUNG BOX =====
                  div(class="uji-card uji-green",
                      
                      div(class="uji-left",
                          div(class="uji-icon green", "LB"),
                          div(
                            strong("Uji Ljung-Box (Autokorelasi)"),
                            p("Menguji apakah terdapat autokorelasi pada return. Hipotesis nol: tidak ada autokorelasi.")
                          )
                      ),
                      
                      div(class="uji-right green-text",
                          textOutput("lb_pval")
                      )
                  ),
                  
                  div(class="uji-interpret",
                      htmlOutput("lb_text")
                  )
              )
      ),
      
      # ================= VAR =================
      tabItem("var",
              
              div(class="card",
                  
                  h4(strong(icon("chart-line"), " Value at Risk (VaR)")),
                  
                  br(),
                  
                  # ===== BOX ATAS =====
                  fluidRow(
                    
                    column(6,
                           div(class="var-card vblue",
                               strong("VaR Return (95%)"),
                               p("Batas kerugian maksimum (dalam return) dengan tingkat keyakinan 95%."),
                               div(class="var-value", textOutput("var1"))
                           )
                    ),
                    
                    column(6,
                           div(class="var-card vgreen",
                               strong("VaR (Rp)"),
                               p("Batas kerugian maksimum (dalam Rupiah) dengan tingkat keyakinan 95%."),
                               div(class="var-value green-text", textOutput("var2"))
                           )
                    )
                  ),
                  
                  br(),
                  
                  # ===== BAWAH =====
                  fluidRow(
                    
                    column(6,
                           div(class="card",
                               h4(strong("Distribusi Return & Garis VaR (95%)")),
                               plotOutput("plot_var")
                           )
                    ),
                    
                    column(6,
                           div(class="interpret-card",
                               strong("Interpretasi VaR"),
                               br(),
                               htmlOutput("var_text")
                           )
                    )
                )
              )
      )
    )
  )
)

# ================= SERVER =================
server <- function(input, output, session){
  
  data_raw <- reactive({
    req(input$file)
    read.csv(input$file$datapath)
  })
  
  observe({
    df <- data_raw()
    
    # ambil hanya kolom numerik (harga saham)
    num_cols <- names(df)[sapply(df, is.numeric)]
    
    updateSelectInput(session, "stock", choices = num_cols)
  })
  
  data_return <- reactive({
    diff(log(na.omit(data_raw()[[input$stock]])))
  })
  
  # STAT
  output$mean <- renderText({ round(mean(data_return()),5) })
  output$sd <- renderText({ round(sd(data_return()),5) })
  output$skew <- renderText({ round(skewness(data_return()),3) })
  output$kurt <- renderText({ round(kurtosis(data_return()),3) })
  
  output$stat_text <- renderUI({
    
    r <- data_return()
    
    mean_r <- mean(r)
    sd_r <- sd(r)
    skew_r <- skewness(r)
    kurt_r <- kurtosis(r)
    
    # ===== INTERPRETASI MEAN =====
    mean_text <- if(mean_r > 0){
      "<b>Rata-rata return positif</b> menunjukkan portofolio cenderung memberikan <b>keuntungan</b>."
    } else {
      "<b>Rata-rata return negatif</b> menunjukkan portofolio cenderung mengalami <b>kerugian</b>."
    }
    
    # ===== INTERPRETASI RISK =====
    sd_text <- if(sd_r > 0.02){
      "<b>Standar deviasi</b> yang <b>tinggi</b> mengindikasikan volatilitas besar sehingga <b>risiko juga tinggi</b>."
    } else {
      "<b>Standar deviasi</b> yang <b>rendah</b> menunjukkan volatilitas kecil sehingga <b>risiko relatif rendah</b>."
    }
    
    # ===== INTERPRETASI SKEWNESS =====
    skew_text <- if(skew_r > 0){
      "<b>Skewness positif</b> berarti distribusi condong ke kanan (lebih banyak peluang <b>keuntungan ekstrem</b>)."
    } else {
      "<b>Skewness negatif</b> berarti distribusi condong ke kiri (lebih banyak peluang <b>kerugian ekstrem</b>)."
    }
    
    # ===== INTERPRETASI KURTOSIS =====
    kurt_text <- if(kurt_r > 3){
      "<b>Kurtosis > 3</b> menunjukkan distribusi memiliki <b>fat tail</b>, artinya peluang return ekstrem lebih tinggi dibanding distribusi normal."
    } else {
      "<b>Kurtosis ≤ 3</b> menunjukkan distribusi cenderung <b>normal</b> tanpa banyak nilai ekstrem."
    }
    
    HTML(paste(
      mean_text,
      sd_text,
      skew_text,
      kurt_text
    ))
  })
  
  # ================= PLOT =================
  
  output$ts_plot <- renderPlot({
    plot(data_return(), type="l", col="#4a6cf7", lwd=2,
         main="Time Series Return")
  })
  
  output$hist_plot <- renderPlot({
    ggplot(data.frame(r=data_return()), aes(r)) +
      geom_histogram(fill="#74b9ff", bins=30) +
      theme_minimal() +
      ggtitle("Histogram Return")
  })
  
  output$density_plot <- renderPlot({
    ggplot(data.frame(r=data_return()), aes(r)) +
      geom_density(fill="#55efc4", alpha=0.5) +
      theme_minimal() +
      ggtitle("Density Plot")
  })
  
  output$qq_plot <- renderPlot({
    qqnorm(data_return(), main="QQ Plot")
    qqline(data_return(), col="red")
  })

  
  # ================= DESKRIPTIF =================
  
  output$desc_table <- renderTable({
    data.frame(
      Minimum = min(data_return()),
      Q1 = quantile(data_return(),0.25),
      Median = median(data_return()),
      Mean = mean(data_return()),
      Q3 = quantile(data_return(),0.75),
      Maximum = max(data_return())
    )
  })
  
  # UJI
  output$pval <- renderText({
    round(shapiro.test(data_return())$p.value,5)
  })
  
  # LJUNG BOX
  output$lb_pval <- renderText({
    round(Box.test(data_return(), lag=10, type="Ljung-Box")$p.value,5)
  })
  
  output$lb_text <- renderUI({
    pval <- Box.test(data_return(), lag=10, type="Ljung-Box")$p.value
    
    if(pval > 0.05){
      HTML("<b>Interpretasi:</b> Karena p-value > 0.05, maka H0 gagal ditolak. Artinya, tidak terdapat autokorelasi signifikan pada return.")
    } else {
      HTML("<b>Interpretasi:</b> Karena p-value < 0.05, maka H0 ditolak. Artinya, terdapat autokorelasi pada return.")
    }
  })
  
  output$uji_text <- renderUI({
    pval <- shapiro.test(data_return())$p.value
    
    if(pval > 0.05){
      HTML("<b>Interpretasi:</b> Karena p-value > 0.05, maka H0 gagal ditolak. Artinya, <b>data berdistribusi normal</b>.")
    } else {
      HTML("<b>Interpretasi:</b> Karena p-value < 0.05, maka H0 ditolak. Artinya, <b>data tidak berdistribusi normal</b>.")
    }
  })
  
  # VAR
  # ================= VAR =================
  
  var_val <- reactive({
    
    r <- data_return()
    alpha <- 1 - input$conf/100
    
    if(input$method == "Historical"){
      
      quantile(r, alpha)
      
    } else if(input$method == "Variance-Covariance"){
      
      mu <- mean(r)
      sigma <- sd(r)
      qnorm(alpha, mean=mu, sd=sigma)
      
    } else if(input$method == "Monte Carlo"){
      
      mu <- mean(r)
      sigma <- sd(r)
      
      sim <- rnorm(input$nSim, mean=mu, sd=sigma)
      quantile(sim, alpha)
      
    } else if(input$method == "Cornish-Fisher"){
      
      mu <- mean(r)
      sigma <- sd(r)
      s <- skewness(r)
      k <- kurtosis(r)
      
      z <- qnorm(alpha)
      
      # Cornish-Fisher expansion
      z_cf <- z +
        (1/6)*(z^2 - 1)*s +
        (1/24)*(z^3 - 3*z)*(k - 3) -
        (1/36)*(2*z^3 - 5*z)*(s^2)
      
      mu + z_cf * sigma
      
    }
  })
  
  # ===== VALUE =====
  output$var1 <- renderText({
    round(var_val(),5)
  })
  
  output$var2 <- renderText({
    format(round(var_val()*input$invest,0), big.mark=",")
  })
  
  # ===== PLOT =====
  output$plot_var <- renderPlot({
    
    r <- data_return()
    var <- var_val()
    
    h <- hist(r, col="#90CAF9", breaks=30,
              main="Distribusi Return",
              xlab="Return", border="white")
    
    # garis VaR
    abline(v=var, col="red", lwd=2, lty=2)
    
    # label VaR
    text(var, max(h$counts)*0.9,
         "VaR 95%", col="red", pos=4)
  })
  
  # ===== INTERPRETASI (SAMA PERSIS GAMBAR) =====
  output$var_text <- renderUI({
    
    var_r <- var_val()
    var_rp <- var_r * input$invest
    
    HTML(paste0(
      
      "<b>VaR Return (95%)</b> sebesar ", round(var_r,5),
      " berarti, dengan keyakinan 95%, kerugian maksimum harian yang mungkin terjadi adalah sebesar ",
      round(abs(var_r)*100,3), "% dari nilai portofolio.<br><br>",
      
      "<b>VaR (Rp)</b> sebesar ", format(round(var_rp,0), big.mark=","),
      " berarti, dengan keyakinan 95%, kerugian maksimum yang mungkin terjadi dalam 1 hari adalah sebesar Rp ",
      format(abs(round(var_rp,0)), big.mark=","),
      "."
      
    ))
  })
  
}

shinyApp(ui, server)