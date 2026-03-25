# ============================================================
# PWHP REPLICATION SCRIPT
# Reproduces empirical illustration and OA empirical addendum
# ============================================================

rm(list = ls())

if (!dir.exists("data")) {
  stop("Please run this script from the PWHP-replication root folder.", call. = FALSE)
}

# ------------------------------------------------------------
# Packages
# ------------------------------------------------------------
library(PWHP)
library(dplyr)
library(readr)
library(ggplot2)

# ------------------------------------------------------------
# Paths (relative only)
# ------------------------------------------------------------
data_path <- file.path("data", "emu_inflation_unemployment_outputgap_quarterly.csv")
fig_dir   <- file.path("output", "figures")
tab_dir   <- file.path("output", "tables")

dir.create(fig_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(tab_dir, recursive = TRUE, showWarnings = FALSE)

# ------------------------------------------------------------
# Load data
# ------------------------------------------------------------
panel_df <- readr::read_csv(data_path, show_col_types = FALSE)

# ------------------------------------------------------------
# Construct cross-sectional averages used in replication
# ------------------------------------------------------------
panel_df_rep <- panel_df %>%
  group_by(quarter) %>%
  mutate(
    hicp_bar       = mean(hicp_yoy, na.rm = TRUE),
    unemp_bar      = mean(unemp_rate, na.rm = TRUE),
    output_gap_bar = mean(output_gap, na.rm = TRUE)
  ) %>%
  ungroup()

# ------------------------------------------------------------
# Run empirical specifications
# ------------------------------------------------------------
fit_base  <- pwhp_fit_emu_replication(panel_df_rep, specification = "baseline")
fit_gap   <- pwhp_fit_emu_replication(panel_df_rep, specification = "gap_only")
fit_joint <- pwhp_fit_emu_replication(panel_df_rep, specification = "joint")

# ------------------------------------------------------------
# Extract tables
# ------------------------------------------------------------
tab_base <- fit_base$weighted_results %>%
  mutate(specification = "baseline")

tab_gap <- fit_gap$weighted_results %>%
  mutate(specification = "gap_only")

tab_joint <- fit_joint$weighted_results %>%
  mutate(specification = "joint")

tab_full <- bind_rows(tab_base, tab_gap, tab_joint)

# Main-paper table: full diagnostic version
readr::write_csv(tab_base, file.path(tab_dir, "table2_empirical_baseline_full.csv"))

# Main-paper table: paper-style version
tab_base_paper <- tab_base %>%
  select(unit, T_obs, estimate, std_error, weight, estimate_pw)

readr::write_csv(tab_base_paper, file.path(tab_dir, "table2_empirical_baseline_paper.csv"))

# OA full robustness table
readr::write_csv(tab_full, file.path(tab_dir, "oa_table6_full_robustness.csv"))

# ------------------------------------------------------------
# Main-paper figures
# ------------------------------------------------------------
g_main_coef <- pwhp_plot_emu_main_coefficients(fit_base)
ggplot2::ggsave(
  filename = file.path(fig_dir, "figure2_unshrunk_vs_feasible.png"),
  plot = g_main_coef, width = 8, height = 5, dpi = 300
)

g_main_w <- pwhp_plot_emu_main_weights(fit_base)
ggplot2::ggsave(
  filename = file.path(fig_dir, "figure3_weights_vs_residvol.png"),
  plot = g_main_w, width = 8, height = 5, dpi = 300
)

# ------------------------------------------------------------
# OA figures
# ------------------------------------------------------------
g_oa_coef <- pwhp_plot_emu_oa_coefficients(
  fit_unemp = fit_base,
  fit_gap = fit_gap,
  fit_joint = fit_joint
)
ggplot2::ggsave(
  filename = file.path(fig_dir, "figure4_oa_coefficients.png"),
  plot = g_oa_coef, width = 10, height = 6, dpi = 300
)

g_oa_w <- pwhp_plot_emu_oa_weights(
  fit_unemp = fit_base,
  fit_gap = fit_gap,
  fit_joint = fit_joint
)
ggplot2::ggsave(
  filename = file.path(fig_dir, "figure5_oa_weights_variance.png"),
  plot = g_oa_w, width = 10, height = 6, dpi = 300
)

g_joint_cmp <- pwhp_plot_emu_oa_baseline_vs_joint(
  fit_unemp = fit_base,
  fit_joint = fit_joint
)
ggplot2::ggsave(
  filename = file.path(fig_dir, "figure6_baseline_vs_joint.png"),
  plot = g_joint_cmp, width = 7, height = 6, dpi = 300
)

# ------------------------------------------------------------
# Console checks
# ------------------------------------------------------------
cat("\nReplication complete.\n")
cat("Saved tables to:", normalizePath(tab_dir), "\n")
cat("Saved figures to:", normalizePath(fig_dir), "\n")

cat("\nBaseline coefficients preview:\n")
print(tab_base %>% select(unit, term, estimate, std_error, weight, estimate_pw) %>% head(10))