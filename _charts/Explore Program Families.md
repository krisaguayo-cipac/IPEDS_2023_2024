---
layout: default
title: "Explore Program Families"
---

<div id="chart-box" style="width: min(1800px, calc(100vw - 32px)); margin: 50%; transform: translateX(-50%);">
<iframe id="chart" src="{{ '/Charts/program_family_distributions/program_family_distribution_interactive.html' | relative_url }}" title="Interactive chart of program family awards by state and demographics" scrolling="no" style="border: 0; display: block; width: 100%; min-height: 1000px;"></iframe>
</div>

<script>
  const chart = document.getElementById("chart");
  function fitChart() {
    const doc = chart.contentDocument;
    const height = Math.max(doc.documentElement.scrollHeight, doc.body.scrollHeight);
    if (height) chart.style.height = height + "px";
  }
  chart.addEventListener("load", function () {
    fitChart();
    new ResizeObserver(fitChart).observe(chart.contentDocument.body);
  });
  window.addEventListener("resize", fitChart);
</script>

[Open the chart on its own]({{ '/Charts/program_family_distributions/program_family_distribution_interactive.html' | relative_url }})
