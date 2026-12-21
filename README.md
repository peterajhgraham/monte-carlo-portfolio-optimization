# What if you guessed 100,000 times?

Seven assets. Any mix you like. Which mix gives the best return for the risk?

There is a formula for that. There is also a more visual way: try 100,000 random
mixes, plot every one, and look.

![100,000 random portfolios, with the best one and the market marked](Monte_Carlo_Example_Output.png)

Each dot is one portfolio. Further right is riskier, higher up earned more, and
bluer is a better trade between the two. The upper left edge holds the best trades: the
most return for each level of risk. It traces out the **efficient frontier**.

| 2020 to 2022 | Return per year | Volatility | Sharpe ratio |
|---|---|---|---|
| Best of 100,000 mixes | 15.72% | 26.77% | **0.59** |
| The market (SPY) | 7.04% | 25.12% | 0.28 |

About the same risk as the market, and more than twice the return.

## Before you invest

That portfolio was picked **after** seeing how the years turned out. It is the best
answer to a question about the past. Run it on other dates and a different mix will probably win.
Treat it as a picture of how risk and return trade off, not as advice.

## How it works

1. Download daily prices for the seven assets and for SPY from Yahoo Finance.
2. Turn them into daily returns, and measure how the assets move together.
3. Draw 100,000 sets of random weights that each add up to 100%.
4. Score each one by its **Sharpe ratio**: return divided by volatility.
5. Print the weights of the winner, and plot everything.

The assets are `AAPL` `MSFT` `AMD` `NVDA` `TGT`, plus `AGG` for bonds and `GLD` for
gold. They, the dates and the number of tries are all set at the top of
[`src/Main.R`](src/Main.R).

## Run it

You need [R](https://www.r-project.org/).

```bash
git clone https://github.com/peterajhgraham/monte-carlo-portfolio-optimization.git
cd monte-carlo-portfolio-optimization
Rscript -e "install.packages(c('quantmod', 'data.table', 'Matrix', 'ggplot2', 'PerformanceAnalytics', 'testthat'), repos = 'https://cloud.r-project.org')"
Rscript src/Main.R
```

The chart is saved as `Rplots.pdf`. In RStudio it appears in the plot pane.

## The other files

| File | What it adds |
|---|---|
| `src/Portfolio_Optimization.R` | The formula: the best mix solved exactly, with short selling allowed |
| `src/Monte_Carlo_Simulation.R` | Thousands of imaginary years that behave like the real ones |
| `src/Utility_Functions.R` | Download and tidy prices for one stock |
| `test/` | Tests, including one that checks no random mix beats the formula |

```bash
Rscript -e "testthat::test_dir('test')"
```

MIT License.
