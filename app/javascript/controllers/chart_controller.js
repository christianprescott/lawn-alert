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
    // Extend the most recent point to today.
    data.unshift({
      x: dayjs().toISOString(),
      y: data[0].y
    })

    new Chart(this.element, {
      type: 'line',
      data: {
        datasets: [{
          label: 'Lawn Irrigations',
          data: data,
          borderWidth: 0,
          borderColor: 'rgb(0, 0, 255)',
          stepped: 'after',
          fill: {
            target: 'start',
            above: 'rgb(0, 0, 255)',
          },
        }]
      },
      options: {
        responsive: true,
        animation: false,
        plugins: {
          legend: {
            display: false,
          },
        },
        interaction: {
          mode: 'index',
          intersect: false,
        },
        scales: {
          x: {
            type: 'time',
            time: {
              unit: 'month',
            }
          },
          y: {
            beginAtZero: true,
            suggestedMax: 3,
            ticks: {
              stepSize: 1,
            },
          }
        }
      }
    })
  }
}
