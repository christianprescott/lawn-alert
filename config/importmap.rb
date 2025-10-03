# Pin npm packages by running ./bin/importmap

pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"
# chart.js and dayjs version numbers are carefully selected to match the ones
# imported by chartjs-adapter-dayjs-4 because the adapter imports by those
# specific version numbers.
pin "chart.js", to: "https://cdn.jsdelivr.net/npm/chart.js@4.0.1/+esm"
pin "dayjs", to: "https://cdn.jsdelivr.net/npm/dayjs@1.11.6/+esm"
pin "chartjs-adapter-dayjs-4", to: "https://cdn.jsdelivr.net/npm/chartjs-adapter-dayjs-4@1.0.4/+esm"
