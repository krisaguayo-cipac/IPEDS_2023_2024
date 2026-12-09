---
layout: default
title: "Program families (interactive)"
---

# Program family distributions

<div id="chart-box" style="width: min(1220px, calc(100vw - 32px)); margin-left: 50%; transform: translateX(-50%); overflow: hidden;">
<iframe id="chart" src="{{ '/Charts/program_family_distributions/program_family_distribution_interactive.html' | relative_url }}" title="Interactive chart of program family distributions by award level" width="1220" height="1040" scrolling="no" style="border: 0; display: block; transform-origin: 0 0;"></iframe>
</div>

<script>
  const box = document.getElementById("chart-box");
  const chart = document.getElementById("chart");
  function fitChart() {
    const scale = Math.min(1, box.clientWidth / 1220);
    chart.style.transform = "scale(" + scale + ")";
    box.style.height = 1040 * scale + "px";
  }
  window.addEventListener("resize", fitChart);
  fitChart();
</script>

[Open the chart on its own]({{ '/Charts/program_family_distributions/program_family_distribution_interactive.html' | relative_url }})
