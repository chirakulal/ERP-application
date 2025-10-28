
// ==========================================
// INDIVIDUAL AJAX FUNCTIONS FOR EACH TAB
// ==========================================

// Dashboard AJAX
function loadDashboard() {
    const container = document.getElementById('dashboard');
    const url = 'dashboard';

    container.innerHTML = '<div class="text-center"><div class="spinner-border text-primary" role="status"></div></div>';

    const xhttp = new XMLHttpRequest();
    xhttp.open("GET", url, true);
    xhttp.setRequestHeader('X-Requested-With', 'XMLHttpRequest');

    xhttp.onload = function () {
        if (this.status === 200) {
            const responseText = this.responseText.trim();
            if (responseText !== "") {
                container.innerHTML = responseText;
            } else {
                container.innerHTML = '<div class="alert alert-warning">No dashboard content available</div>';
            }
        } else {
            container.innerHTML = `<div class="alert alert-danger">Error: ${this.status}</div>`;
        }
    };

    xhttp.onerror = function () {
        container.innerHTML = '<div class="alert alert-danger">Network error occurred</div>';
    };

    xhttp.send();
}