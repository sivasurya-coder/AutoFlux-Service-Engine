// reports.js - Reports and Analytics Functionality
document.addEventListener('DOMContentLoaded', function() {
    console.log('AutoFlux Reports Initialized');
    
    initReportCharts();
    initTableFilters();
    initExportFunctionality();
});

// Initialize Report Charts
function initReportCharts() {
    initRevenueChart();
    initServiceDistributionChart();
    initStatusChart();
}

// Revenue Chart
function initRevenueChart() {
    const ctx = document.getElementById('revenueChart');
    if (!ctx) return;

    // Sample data - replace with actual data from your backend
    const revenueData = {
        labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
        datasets: [{
            label: 'Monthly Revenue',
            data: [4500, 5200, 4800, 6100, 5800, 7200],
            backgroundColor: 'rgba(59, 130, 246, 0.2)',
            borderColor: 'rgba(59, 130, 246, 1)',
            borderWidth: 2,
            tension: 0.4,
            fill: true
        }]
    };

    new Chart(ctx, {
        type: 'line',
        data: revenueData,
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: false
                }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    grid: {
                        color: 'rgba(226, 232, 240, 0.5)'
                    },
                    ticks: {
                        callback: function(value) {
                            return '$' + value;
                        }
                    }
                },
                x: {
                    grid: {
                        display: false
                    }
                }
            }
        }
    });
}

// Service Distribution Chart
function initServiceDistributionChart() {
    const ctx = document.getElementById('serviceDistributionChart');
    if (!ctx) return;

    const distributionData = {
        labels: ['Oil Change', 'Brake Service', 'Tire Rotation', 'Engine Repair', 'Other'],
        datasets: [{
            data: [30, 25, 20, 15, 10],
            backgroundColor: [
                'rgba(59, 130, 246, 0.8)',
                'rgba(16, 185, 129, 0.8)',
                'rgba(245, 158, 11, 0.8)',
                'rgba(239, 68, 68, 0.8)',
                'rgba(139, 92, 246, 0.8)'
            ],
            borderWidth: 1
        }]
    };

    new Chart(ctx, {
        type: 'doughnut',
        data: distributionData,
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    position: 'bottom'
                }
            }
        }
    });
}

// Status Chart
function initStatusChart() {
    const ctx = document.getElementById('statusChart');
    if (!ctx) return;

    const statusData = {
        labels: ['Completed', 'In Progress', 'Pending'],
        datasets: [{
            data: [60, 25, 15],
            backgroundColor: [
                'rgba(16, 185, 129, 0.8)',
                'rgba(59, 130, 246, 0.8)',
                'rgba(245, 158, 11, 0.8)'
            ],
            borderWidth: 1
        }]
    };

    new Chart(ctx, {
        type: 'pie',
        data: statusData,
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    position: 'bottom'
                }
            }
        }
    });
}

// Table Filtering
function initTableFilters() {
    const searchInput = document.getElementById('searchTable');
    const statusFilter = document.getElementById('filterStatus');
    
    if (searchInput) {
        searchInput.addEventListener('input', filterTable);
    }
    
    if (statusFilter) {
        statusFilter.addEventListener('change', filterTable);
    }
}

function filterTable() {
    const searchTerm = document.getElementById('searchTable').value.toLowerCase();
    const statusFilter = document.getElementById('filterStatus').value;
    const table = document.getElementById('servicesTable');
    const rows = table.getElementsByTagName('tbody')[0].getElementsByTagName('tr');
    
    let visibleCount = 0;
    
    for (let row of rows) {
        const cells = row.getElementsByTagName('td');
        let showRow = true;
        
        // Search filter
        if (searchTerm) {
            let rowText = '';
            for (let cell of cells) {
                rowText += cell.textContent.toLowerCase() + ' ';
            }
            if (!rowText.includes(searchTerm)) {
                showRow = false;
            }
        }
        
        // Status filter
        if (statusFilter && showRow) {
            const statusCell = cells[3]; // Status is 4th column (0-indexed)
            const statusBadge = statusCell.querySelector('.status-badge');
            if (statusBadge && !statusBadge.classList.contains('status-' + statusFilter)) {
                showRow = false;
            }
        }
        
        row.style.display = showRow ? '' : 'none';
        if (showRow) visibleCount++;
    }
    
    // Update visible rows count
    const visibleRowsElement = document.getElementById('visibleRows');
    if (visibleRowsElement) {
        visibleRowsElement.textContent = visibleCount;
    }
}

// Export Functionality
function initExportFunctionality() {
    // This would typically make an API call to generate and download a report
    console.log('Export functionality ready');
}

function exportReports() {
    // Simulate export functionality
    alert('Export feature would generate a PDF/Excel report here!');
    // In a real implementation, this would call your backend to generate a file
    // window.location.href = '${pageContext.request.contextPath}/export-reports?type=pdf';
}