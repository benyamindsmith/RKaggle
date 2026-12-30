library(cranlogs)
library(ggplot2)

pkg <- "RKaggle"
df <- cran_downloads(packages = pkg, from = "2025-01-01", to = Sys.Date() - 1)
df$cumulative <- cumsum(df$count)

# Reshape for a two-panel (daily vs. cumulative) facet plot in base R
plot_df <- rbind(
  data.frame(date = df$date, value = df$count, metric = "Daily Downloads"),
  data.frame(date = df$date, value = df$cumulative, metric = "Cumulative Downloads")
)
plot_df$metric <- factor(plot_df$metric, levels = c("Daily Downloads", "Cumulative Downloads"))

p <- ggplot(plot_df, aes(x = date, y = value)) +
  geom_line(color = "#1f4e79", linewidth = 0.7) +
  geom_area(fill = "#1f4e79", alpha = 0.12) +
  facet_wrap(~ metric, scales = "free_y", ncol = 2) +
  labs(x = NULL, y = NULL) +
  theme_minimal(base_size = 11) +
  theme(
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    strip.text = element_text(face = "bold")
  )

dir.create("man/figures", recursive = TRUE, showWarnings = FALSE)
ggsave("man/figures/cran-downloads.png", plot = p, width = 8, height = 3.2, dpi = 300, bg = "white")