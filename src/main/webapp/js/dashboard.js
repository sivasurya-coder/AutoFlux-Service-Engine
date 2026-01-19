// dashboard.js - Professional Admin Dashboard Functionality
document.addEventListener('DOMContentLoaded', function() {
    console.log('AutoFlux Admin Dashboard Initialized');
    
    // Initialize all dashboard components
    initProfileDropdown();
    initNotifications();
    initCharts();
    initRealTimeUpdates();
    initQuickActions();
    initSmoothAnimations();
});

// Profile Dropdown Management
function initProfileDropdown() {
    const profileTrigger = document.querySelector('.profile-trigger');
    const profileDropdown = document.querySelector('.profile-dropdown');
    
    if (profileTrigger && profileDropdown) {
        // Toggle dropdown
        profileTrigger.addEventListener('click', function(e) {
            e.stopPropagation();
            profileDropdown.classList.toggle('show');
        });
        
        // Close dropdown when clicking outside
        document.addEventListener('click', function() {
            profileDropdown.classList.remove('show');
        });
        
        // Prevent dropdown from closing when clicking inside
        profileDropdown.addEventListener('click', function(e) {
            e.stopPropagation();
        });
        
        // Keyboard support
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                profileDropdown.classList.remove('show');
            }
        });
    }
}

// Notification System
function initNotifications() {
    const notifications = document.querySelectorAll('.notification');
    
    notifications.forEach(notification => {
        // Show notification with delay
        setTimeout(() => {
            notification.classList.add('show');
        }, 100);

        // Auto-hide after 5 seconds
        const autoHide = setTimeout(() => {
            hideNotification(notification);
        }, 5000);

        // Close button functionality
        const closeBtn = notification.querySelector('.notification-close');
        if (closeBtn) {
            closeBtn.addEventListener('click', () => {
                clearTimeout(autoHide);
                hideNotification(notification);
            });
        }

        // Hide on click
        notification.addEventListener('click', (e) => {
            if (e.target === notification) {
                clearTimeout(autoHide);
                hideNotification(notification);
            }
        });
    });

    function hideNotification(notification) {
        notification.classList.remove('show');
        notification.classList.add('hide');
        
        setTimeout(() => {
            if (notification.parentNode) {
                notification.parentNode.removeChild(notification);
            }
        }, 300);
    }
}

// Charts Initialization
function initCharts() {
    const chartCanvas = document.getElementById('serviceChart');
    if (!chartCanvas) return;

    const ctx = chartCanvas.getContext('2d');
    
    // Sample data - Replace with actual data from your backend
    const chartData = {
        labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
        datasets: [
            {
                label: 'Pending Services',
                data: [12, 19, 8, 15, 12, 6, 9],
                backgroundColor: 'rgba(245, 158, 11, 0.2)',
                borderColor: 'rgba(245, 158, 11, 1)',
                borderWidth: 2,
                tension: 0.4,
                fill: true
            },
            {
                label: 'Completed Services',
                data: [8, 12, 6, 9, 15, 12, 18],
                backgroundColor: 'rgba(16, 185, 129, 0.2)',
                borderColor: 'rgba(16, 185, 129, 1)',
                borderWidth: 2,
                tension: 0.4,
                fill: true
            }
        ]
    };

    const chart = new Chart(ctx, {
        type: 'line',
        data: chartData,
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: {
                    display: false
                },
                tooltip: {
                    mode: 'index',
                    intersect: false,
                    backgroundColor: 'rgba(30, 41, 59, 0.9)',
                    titleColor: '#f8fafc',
                    bodyColor: '#f8fafc',
                    borderColor: 'rgba(255, 255, 255, 0.1)',
                    borderWidth: 1
                }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    grid: {
                        color: 'rgba(226, 232, 240, 0.5)'
                    },
                    ticks: {
                        color: '#64748b'
                    }
                },
                x: {
                    grid: {
                        display: false
                    },
                    ticks: {
                        color: '#64748b'
                    }
                }
            },
            interaction: {
                mode: 'nearest',
                axis: 'x',
                intersect: false
            }
        }
    });

    return chart;
}

// Real-time Data Updates
function initRealTimeUpdates() {
    // Update statistics every 30 seconds
    setInterval(updateDashboardStats, 30000);
    
    // Initial update
    setTimeout(updateDashboardStats, 2000);
}

function updateDashboardStats() {
    // Simulate real-time data updates
    // Replace with actual API calls to your backend
    
    const stats = document.querySelectorAll('.stat-card h3');
    stats.forEach(stat => {
        const currentValue = parseInt(stat.textContent.replace('$', '').replace(',', ''));
        if (!isNaN(currentValue)) {
            const randomChange = Math.floor(Math.random() * 5) - 2; // -2 to +2
            const newValue = Math.max(0, currentValue + randomChange);
            animateCounter(stat, currentValue, newValue);
        }
    });
}

function animateCounter(element, start, end) {
    const duration = 1000;
    const startTime = performance.now();
    
    function updateCounter(currentTime) {
        const elapsed = currentTime - startTime;
        const progress = Math.min(elapsed / duration, 1);
        
        const currentValue = Math.floor(start + (end - start) * progress);
        element.textContent = element.textContent.includes('$') 
            ? `$${currentValue.toLocaleString()}` 
            : currentValue.toLocaleString();
        
        if (progress < 1) {
            requestAnimationFrame(updateCounter);
        }
    }
    
    requestAnimationFrame(updateCounter);
}

// Quick Actions with Loading States
function initQuickActions() {
    const actionItems = document.querySelectorAll('.action-item');
    
    actionItems.forEach(item => {
        item.addEventListener('click', function(e) {
            // Add loading animation
            const arrow = this.querySelector('.action-arrow');
            if (arrow) {
                arrow.classList.remove('fa-chevron-right');
                arrow.classList.add('fa-spinner', 'fa-spin');
                
                // Reset after navigation (if not handled by browser)
                setTimeout(() => {
                    arrow.classList.remove('fa-spinner', 'fa-spin');
                    arrow.classList.add('fa-chevron-right');
                }, 2000);
            }
        });
    });
}

// Smooth Animations and Interactions
function initSmoothAnimations() {
    // Add intersection observer for fade-in animations
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -50px 0px'
    };

    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
            }
        });
    }, observerOptions);

    // Observe stat cards for animation
    const statCards = document.querySelectorAll('.stat-card');
    statCards.forEach(card => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(20px)';
        card.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
        observer.observe(card);
    });

    // Add hover effects to cards
    const cards = document.querySelectorAll('.quick-actions-card, .recent-card, .chart-card, .status-card');
    cards.forEach(card => {
        card.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-2px)';
        });
        
        card.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(0)';
        });
    });
}

// Utility Functions
function formatNumber(number) {
    return new Intl.NumberFormat().format(number);
}

function formatCurrency(amount) {
    return new Intl.NumberFormat('en-US', {
        style: 'currency',
        currency: 'USD'
    }).format(amount);
}

// Export for potential module usage
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        initProfileDropdown,
        initNotifications,
        initCharts,
        initRealTimeUpdates
    };
}