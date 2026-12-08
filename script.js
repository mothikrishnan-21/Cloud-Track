// Small runtime check used by the local demo and CI workflow.
document.addEventListener("DOMContentLoaded", () => {
  const status = document.getElementById("pipeline-status");
  if (status) status.textContent = "Ready for CI";
  console.info("CloudTrack loaded successfully.");
});
