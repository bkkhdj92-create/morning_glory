import { AfterViewInit, Component, ElementRef, Input, OnChanges, OnDestroy, SimpleChanges, ViewChild } from '@angular/core';
import Chart, { ChartConfiguration, ChartType } from 'chart.js/auto';

@Component({
  selector: 'app-chart-card',
  standalone: true,
  template: `
    <div class="mg-card p-5 h-full flex flex-col">
      @if (title) {
        <h3 class="font-display text-lg font-bold text-[#292044] mb-3">{{ title }}</h3>
      }
      <div class="relative flex-1 min-h-[240px]">
        <canvas #canvas></canvas>
      </div>
    </div>
  `
})
export class ChartCardComponent implements AfterViewInit, OnChanges, OnDestroy {
  @ViewChild('canvas') canvasRef?: ElementRef<HTMLCanvasElement>;
  @Input() title = '';
  @Input() chartType: ChartType = 'line';
  @Input() labels: string[] = [];
  @Input() datasets: ChartConfiguration['data']['datasets'] = [];

  private chart?: Chart;

  ngAfterViewInit(): void {
    this.renderChart();
  }

  ngOnChanges(changes: SimpleChanges): void {
    if ((changes['labels'] || changes['datasets'] || changes['chartType']) && this.canvasRef) {
      this.renderChart();
    }
  }

  ngOnDestroy(): void {
    this.chart?.destroy();
  }

  private renderChart(): void {
    if (!this.canvasRef) return;
    this.chart?.destroy();
    const ctx = this.canvasRef.nativeElement.getContext('2d');
    if (!ctx) return;

    this.chart = new Chart(ctx, {
      type: this.chartType,
      data: {
        labels: this.labels,
        datasets: this.datasets
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
          legend: {
            position: 'bottom',
            labels: {
              font: { family: 'Plus Jakarta Sans, Inter, sans-serif', size: 12 },
              color: '#292044'
            }
          }
        },
        scales: this.chartType === 'doughnut' || this.chartType === 'pie' ? undefined : {
          y: {
            beginAtZero: true,
            grid: { color: 'rgba(89, 53, 143, 0.08)' }
          },
          x: {
            grid: { display: false }
          }
        }
      }
    });
  }
}
