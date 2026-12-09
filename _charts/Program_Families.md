---
layout: default
title: "Explore Program Families"
---

<div id="chart-box" style="width: min(1800px, calc(100vw - 32px)); margin-left: 50%; transform: translateX(-50%);">
<iframe id="chart"
  src="{{ '/Charts/program_family_distributions/program_family_distribution_interactive.html' | relative_url }}"
  title="Interactive chart of program family awards by state and demographics"
  scrolling="no"
  style="border: 0; display: block; width: 100%; height: 1000px;"></iframe>
</div>

<script>
  (function () {
    var chart = document.getElementById("chart");
    function fit() {
      try {
        var doc = chart.contentDocument;
        var h = Math.max(doc.documentElement.scrollHeight, doc.body.scrollHeight);
        if (h) chart.style.height = h + "px";
      } catch (e) {}
    }
    chart.addEventListener("load", function () {
      fit();
      try { new ResizeObserver(fit).observe(chart.contentDocument.documentElement); } catch (e) {}
    });
    window.addEventListener("resize", fit);
  })();
</script>

[Open the chart on its own]({{ '/Charts/program_family_distributions/program_family_distribution_interactive.html' | relative_url }})