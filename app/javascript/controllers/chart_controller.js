import { Controller } from "@hotwired/stimulus"
import { Chart, registerables } from "chart.js"

export default class extends Controller {
  static values = {
    data: Array
  }

  connect() {
    Chart.register(...registerables)

    const labels = this.dataValue.map(item => item.fetched_at)
    const data = this.dataValue.map(item => item.lawn_irrigations)

    new Chart(this.element, {
      type: 'line',
      data: {
        labels: labels,
        datasets: [{
          label: 'Lawn Irrigations',
          data: data,
          borderColor: 'rgb(75, 192, 192)',
          tension: 0.1
        }]
      },
      options: {
        responsive: true,
        scales: {
          y: {
            beginAtZero: true
          }
        }
      }
    })
  }
}
