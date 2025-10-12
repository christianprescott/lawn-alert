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

    // Attempt to use Daisy UI theme for colors
    const style = getComputedStyle(document.body)
    const color = style.getPropertyValue('--color-secondary') || 'rgb(0, 0, 255)'

    new Chart(this.element, {
      type: 'line',
      data: {
        datasets: [{
          label: 'Lawn Irrigations',
          data: data,
          borderWidth: 0,
          borderColor: color,
          backgroundColor: color,
          pointRadius: 0,
          pointHoverRadius: 0,
          stepped: 'after',
          fill: {
            target: 'start',
            above: color,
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
          tooltip: {
            callbacks: {
              title: (items) => items.map((i) => dayjs(i.raw.x).format('ll')),
            }
          }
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
