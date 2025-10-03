import { Controller } from "@hotwired/stimulus"
import { Chart, registerables } from "chart.js"
import dayjs from "dayjs"
import "chartjs-adapter-dayjs-4"

export default class extends Controller {
  static values = {
    data: Array
  }

  connect() {
    Chart.register(...registerables)

    const data = this.dataValue.map(item => ({
      x: item.fetched_at,
      y: item.lawn_irrigations
    }))

    new Chart(this.element, {
      type: 'line',
      data: {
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
          x: {
            type: 'time',
          },
          y: {
            beginAtZero: true
          }
        }
      }
    })
  }
}
