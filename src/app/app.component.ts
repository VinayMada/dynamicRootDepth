import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './app.component.html',
  styleUrl: './app.component.css'
})
export class AppComponent {
  title = 'Dynamic Root Visualizer';
  rootDepthInput: number = 10;

  get rootDepth(): number {
    return Math.max(0, this.rootDepthInput || 0);
  }

  get rootStyle() {
    // 0cm -> ~1% visible, 120cm -> 100% visible
    const percentVisible = Math.max(1, Math.min(100, (this.rootDepth / 120) * 100));
    const percentClippedFromBottom = 100 - percentVisible;

    return {
      'clip-path': `inset(0 0 ${percentClippedFromBottom}% 0)`,
      'transition': 'clip-path 0.5s ease-out',
      // Ensure the image keeps its authentic size and just unrolls
      'transform': 'none'
    };
  }
}
