const detailsButton = document.querySelector("#details-button");
const detailsPanel = document.querySelector("#server-details");

if (detailsButton && detailsPanel) {
  detailsButton.addEventListener("click", () => {
    const willShow = detailsPanel.hidden;
    detailsPanel.hidden = !willShow;
    detailsButton.innerHTML = willShow
      ? 'Hide server details <span aria-hidden="true">↑</span>'
      : 'Show server details <span aria-hidden="true">↓</span>';
  });
}