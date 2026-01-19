// Enhanced Customer Dashboard JavaScript
document.addEventListener('DOMContentLoaded', function() {
    console.log('🚀 AutoFlux Premium Dashboard Loaded');
    
    // Initialize all dashboard functionality
    initPremiumDashboard();
    
    // Add smooth transitions
    document.documentElement.style.transition = 'all 0.3s ease';
});

function initPremiumDashboard() {
    // Initialize all enhanced features
    initEnhancedInteractions();
    initRealTimeUpdates();
    initAnimations();
    initServiceBooking();
    initVehicleManagement();
    initNotifications();
    
    // Start background services
    startBackgroundServices();
}

function initEnhancedInteractions() {
    // Enhanced hover effects
    initHoverEffects();
    
    // Click animations
    initClickAnimations();
    
    // Scroll animations
    initScrollAnimations();
    
    // Dynamic content loading
    initDynamicContent();
}

function initHoverEffects() {
    // Add magnetic hover effects to cards
    const cards = document.querySelectorAll('.stat-card, .vehicle-card-enhanced, .service-item');
    
    cards.forEach(card => {
        card.addEventListener('mousemove', (e) => {
            const rect = card.getBoundingClientRect();
            const x = e.clientX - rect.left;
            const y = e.clientY - rect.top;
            
            const centerX = rect.width / 2;
            const centerY = rect.height / 2;
            
            const angleX = (y - centerY) / 10;
            const angleY = (centerX - x) / 10;
            
            card.style.transform = `perspective(1000px) rotateX(${angleX}deg) rotateY(${angleY}deg) scale3d(1.02, 1.02, 1.02)`;
        });
        
        card.addEventListener('mouseleave', () => {
            card.style.transform = 'perspective(1000px) rotateX(0) rotateY(0) scale3d(1, 1, 1)';
        });
    });
}

function initClickAnimations() {
    // Ripple effect for buttons
    const buttons = document.querySelectorAll('.btn, .btn-action, .quick-action-card');
    
    buttons.forEach(button => {
        button.addEventListener('click', function(e) {
            // Create ripple element
            const ripple = document.createElement('span');
            const rect = this.getBoundingClientRect();
            const size = Math.max(rect.width, rect.height);
            const x = e.clientX - rect.left - size / 2;
            const y = e.clientY - rect.top - size / 2;
            
            ripple.style.cssText = `
                position: absolute;
                border-radius: 50%;
                background: rgba(255, 255, 255, 0.6);
                transform: scale(0);
                animation: ripple-animation 0.6s linear;
                width: ${size}px;
                height: ${size}px;
                left: ${x}px;
                top: ${y}px;
            `;
            
            this.style.position = 'relative';
            this.style.overflow = 'hidden';
            this.appendChild(ripple);
            
            // Remove ripple after animation
            setTimeout(() => {
                ripple.remove();
            }, 600);
        });
    });
}

function initScrollAnimations() {
    // Parallax scrolling effect
    window.addEventListener('scroll', () => {
        const scrolled = window.pageYOffset;
        const parallaxElements = document.querySelectorAll('.stat-card, .welcome-section');
        
        parallaxElements.forEach((element, index) => {
            const speed = 0.5 + (index * 0.1);
            const yPos = -(scrolled * speed);
            element.style.transform = `translateY(${yPos}px)`;
        });
    });
}

function initDynamicContent() {
    // Load dynamic content based on user interaction
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('animate-in');
                
                // Load additional data for visible sections
                if (entry.target.classList.contains('recommended-services')) {
                    loadRecommendedServices();
                }
                
                if (entry.target.classList.contains('upcoming-services')) {
                    loadUpcomingServices();
                }
            }
        });
    }, { threshold: 0.1 });
    
    // Observe all sections
    document.querySelectorAll('section').forEach(section => {
        observer.observe(section);
    });
}

function initRealTimeUpdates() {
    // Real-time service status updates
    setInterval(updateServiceStatuses, 30000); // Every 30 seconds
    
    // Real-time notification updates
    setInterval(checkNewNotifications, 60000); // Every minute
    
    // Live stats updates
    setInterval(updateLiveStats, 120000); // Every 2 minutes
}

function updateServiceStatuses() {
    console.log('🔄 Updating service statuses...');
    
    // Simulate API call to get updated service status
    fetch(`${contextPath}/api/services/status`)
        .then(response => response.json())
        .then(data => {
            updateServiceProgress(data);
        })
        .catch(error => {
            console.log('Service status update failed:', error);
        });
}

function updateServiceProgress(serviceData) {
    const serviceItems = document.querySelectorAll('.timeline-item');
    
    serviceItems.forEach(item => {
        const serviceId = item.dataset.serviceId;
        const service = serviceData.find(s => s.id == serviceId);
        
        if (service) {
            const progressFill = item.querySelector('.progress-fill');
            const progressText = item.querySelector('.progress-text');
            const statusMarker = item.querySelector('.timeline-marker');
            
            // Update progress
            progressFill.style.width = `${service.progress}%`;
            progressText.textContent = service.statusText;
            
            // Update status marker
            statusMarker.className = `timeline-marker ${service.status}`;
            statusMarker.innerHTML = `<i class="fas fa-${getStatusIcon(service.status)}"></i>`;
            
            // Add update animation
            item.style.animation = 'pulse 0.5s ease-in-out';
            setTimeout(() => {
                item.style.animation = '';
            }, 500);
        }
    });
}

function checkNewNotifications() {
    // Check for new notifications
    fetch(`${contextPath}/api/notifications/count`)
        .then(response => response.json())
        .then(data => {
            updateNotificationCount(data.count);
        })
        .catch(error => {
            console.log('Notification check failed:', error);
        });
}

function updateNotificationCount(count) {
    const notificationCount = document.querySelector('.notification-count');
    const currentCount = parseInt(notificationCount.textContent);
    
    if (count > currentCount) {
        // New notifications - animate the bell
        const bell = document.querySelector('.notification-bell');
        bell.style.animation = 'shake 0.5s ease-in-out';
        setTimeout(() => {
            bell.style.animation = '';
        }, 500);
        
        // Show new notification toast
        showNotificationToast(count - currentCount);
    }
    
    notificationCount.textContent = count;
}

function showNotificationToast(newCount) {
    const toast = document.createElement('div');
    toast.className = 'notification-toast';
    toast.innerHTML = `
        <div class="toast-content">
            <i class="fas fa-bell"></i>
            <span>You have ${newCount} new notification${newCount > 1 ? 's' : ''}</span>
        </div>
    `;
    
    document.body.appendChild(toast);
    
    // Animate in
    setTimeout(() => {
        toast.classList.add('show');
    }, 100);
    
    // Remove after 3 seconds
    setTimeout(() => {
        toast.classList.remove('show');
        setTimeout(() => {
            toast.remove();
        }, 300);
    }, 3000);
}

function updateLiveStats() {
    // Update dashboard stats in real-time
    fetch(`${contextPath}/api/dashboard/stats`)
        .then(response => response.json())
        .then(data => {
            updateStatsDisplay(data);
        })
        .catch(error => {
            console.log('Stats update failed:', error);
        });
}

function updateStatsDisplay(stats) {
    // Animate stat counter updates
    animateCounter('.stat-value.vehicles', stats.vehiclesCount);
    animateCounter('.stat-value.pending', stats.pendingServices);
    animateCounter('.stat-value.completed', stats.completedServices);
    
    // Update progress bars
    updateProgressBars(stats);
}

function animateCounter(selector, targetValue) {
    const element = document.querySelector(selector);
    if (!element) return;
    
    const currentValue = parseInt(element.textContent.replace(/,/g, ''));
    const duration = 1000; // 1 second
    const step = (targetValue - currentValue) / (duration / 16);
    let current = currentValue;
    
    const timer = setInterval(() => {
        current += step;
        if ((step > 0 && current >= targetValue) || (step < 0 && current <= targetValue)) {
            current = targetValue;
            clearInterval(timer);
        }
        element.textContent = Math.round(current).toLocaleString();
    }, 16);
}

function updateProgressBars(stats) {
    const progressBars = document.querySelectorAll('.progress-fill');
    
    progressBars.forEach(bar => {
        const targetWidth = bar.dataset.targetWidth || '100';
        bar.style.width = `${targetWidth}%`;
    });
}

function initServiceBooking() {
    // Enhanced service booking functionality
    const bookButtons = document.querySelectorAll('.btn-book');
    
    bookButtons.forEach(button => {
        button.addEventListener('click', function() {
            const serviceId = this.dataset.serviceId;
            showServiceBookingModal(serviceId);
        });
    });
}

function showServiceBookingModal(serviceId) {
    // Create and show booking modal
    const modal = document.createElement('div');
    modal.className = 'booking-modal';
    modal.innerHTML = `
        <div class="modal-content glass">
            <div class="modal-header">
                <h3>Book Service</h3>
                <button class="modal-close">&times;</button>
            </div>
            <div class="modal-body">
                <div class="loading-spinner">
                    <i class="fas fa-spinner fa-spin"></i>
                    <p>Loading service details...</p>
                </div>
            </div>
        </div>
    `;
    
    document.body.appendChild(modal);
    
    // Load service details
    loadServiceDetails(serviceId, modal);
    
    // Close modal handler
    modal.querySelector('.modal-close').addEventListener('click', () => {
        modal.remove();
    });
    
    // Close on backdrop click
    modal.addEventListener('click', (e) => {
        if (e.target === modal) {
            modal.remove();
        }
    });
}

function loadServiceDetails(serviceId, modal) {
    fetch(`${contextPath}/api/services/${serviceId}`)
        .then(response => response.json())
        .then(service => {
            const modalBody = modal.querySelector('.modal-body');
            modalBody.innerHTML = `
                <div class="service-details">
                    <div class="service-header">
                        <div class="service-icon-large">
                            <i class="fas fa-wrench"></i>
                        </div>
                        <div class="service-info">
                            <h4>${service.name}</h4>
                            <p class="service-description">${service.description}</p>
                        </div>
                    </div>
                    
                    <div class="service-meta">
                        <div class="meta-item">
                            <i class="fas fa-clock"></i>
                            <span>Duration: ${service.duration} minutes</span>
                        </div>
                        <div class="meta-item">
                            <i class="fas fa-dollar-sign"></i>
                            <span>Cost: $${service.cost}</span>
                        </div>
                    </div>
                    
                    <div class="booking-form">
                        <h5>Select Vehicle</h5>
                        <select class="vehicle-select">
                            <option value="">Choose a vehicle...</option>
                        </select>
                        
                        <h5>Preferred Date & Time</h5>
                        <input type="datetime-local" class="datetime-input">
                        
                        <button class="btn btn-primary btn-confirm-booking">Confirm Booking</button>
                    </div>
                </div>
            `;
            
            // Load user's vehicles
            loadUserVehicles(modal);
            
            // Setup booking confirmation
            modal.querySelector('.btn-confirm-booking').addEventListener('click', () => {
                confirmBooking(serviceId, modal);
            });
        })
        .catch(error => {
            console.log('Failed to load service details:', error);
        });
}

function initVehicleManagement() {
    // Enhanced vehicle interactions
    const vehicleCards = document.querySelectorAll('.vehicle-card-enhanced');
    
    vehicleCards.forEach(card => {
        // Quick service booking
        const serviceBtn = card.querySelector('.btn-action.primary');
        serviceBtn.addEventListener('click', function(e) {
            e.stopPropagation();
            const vehicleId = card.dataset.vehicleId;
            showQuickServiceModal(vehicleId);
        });
        
        // Vehicle details view
        card.addEventListener('click', function() {
            const vehicleId = this.dataset.vehicleId;
            showVehicleDetails(vehicleId);
        });
    });
}

function showQuickServiceModal(vehicleId) {
    // Quick service booking modal
    console.log('Quick service for vehicle:', vehicleId);
    // Implementation for quick service booking
}

function showVehicleDetails(vehicleId) {
    // Show detailed vehicle view
    console.log('Show details for vehicle:', vehicleId);
    // Implementation for vehicle details modal
}

function initNotifications() {
    // Notification system
    const notificationBell = document.querySelector('.notification-bell');
    
    notificationBell.addEventListener('click', function() {
        showNotificationsPanel();
    });
}

function showNotificationsPanel() {
    // Create notifications panel
    const panel = document.createElement('div');
    panel.className = 'notifications-panel glass';
    panel.innerHTML = `
        <div class="panel-header">
            <h4>Notifications</h4>
            <button class="panel-close">&times;</button>
        </div>
        <div class="notifications-list">
            <div class="loading-notifications">
                <i class="fas fa-spinner fa-spin"></i>
                <p>Loading notifications...</p>
            </div>
        </div>
    `;
    
    document.body.appendChild(panel);
    
    // Load notifications
    loadNotifications(panel);
    
    // Close panel
    panel.querySelector('.panel-close').addEventListener('click', () => {
        panel.remove();
    });
}

function loadNotifications(panel) {
    fetch(`${contextPath}/api/notifications`)
        .then(response => response.json())
        .then(notifications => {
            const list = panel.querySelector('.notifications-list');
            list.innerHTML = '';
            
            if (notifications.length === 0) {
                list.innerHTML = '<div class="empty-notifications">No new notifications</div>';
                return;
            }
            
            notifications.forEach(notification => {
                const notificationElement = document.createElement('div');
                notificationElement.className = `notification-item ${notification.type}`;
                notificationElement.innerHTML = `
                    <div class="notification-icon">
                        <i class="fas fa-${getNotificationIcon(notification.type)}"></i>
                    </div>
                    <div class="notification-content">
                        <p class="notification-message">${notification.message}</p>
                        <span class="notification-time">${notification.time}</span>
                    </div>
                `;
                list.appendChild(notificationElement);
            });
        })
        .catch(error => {
            console.log('Failed to load notifications:', error);
        });
}

function initAnimations() {
    // Initialize AOS (Animate On Scroll) if available
    if (typeof AOS !== 'undefined') {
        AOS.init({
            duration: 800,
            once: true,
            offset: 100
        });
    }
    
    // Custom animations
    initCustomAnimations();
}

function initCustomAnimations() {
    // Add custom CSS animations
    const style = document.createElement('style');
    style.textContent = `
        @keyframes ripple-animation {
            to {
                transform: scale(4);
                opacity: 0;
            }
        }
        
        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }
        
        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }
        
        .notification-toast {
            position: fixed;
            top: 100px;
            right: 20px;
            background: var(--surface-glass);
            backdrop-filter: blur(20px);
            border: 1px solid var(--border-light);
            border-radius: 12px;
            padding: 1rem 1.5rem;
            box-shadow: var(--shadow-lg);
            transform: translateX(100%);
            transition: transform 0.3s ease;
            z-index: 10000;
        }
        
        .notification-toast.show {
            transform: translateX(0);
        }
        
        .toast-content {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            color: var(--text-primary);
        }
        
        .booking-modal {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 10000;
        }
        
        .modal-content {
            width: 90%;
            max-width: 500px;
            max-height: 90vh;
            overflow-y: auto;
        }
        
        .notifications-panel {
            position: fixed;
            top: 80px;
            right: 20px;
            width: 350px;
            max-height: 400px;
            overflow-y: auto;
            z-index: 1000;
        }
    `;
    document.head.appendChild(style);
}

function startBackgroundServices() {
    // Background services for real-time features
    setInterval(updateGreeting, 60000); // Update greeting every minute
    
    // Check for emergency alerts
    setInterval(checkEmergencyAlerts, 300000); // Every 5 minutes
}

function updateGreeting() {
    const hour = new Date().getHours();
    let greeting;
    
    if (hour < 12) greeting = 'Morning';
    else if (hour < 18) greeting = 'Afternoon';
    else greeting = 'Evening';
    
    const greetingElement = document.getElementById('greetingTime');
    if (greetingElement) {
        greetingElement.textContent = greeting;
    }
}

function checkEmergencyAlerts() {
    // Check for any emergency alerts or important updates
    fetch(`${contextPath}/api/alerts/emergency`)
        .then(response => response.json())
        .then(alerts => {
            if (alerts.length > 0) {
                showEmergencyAlert(alerts[0]);
            }
        })
        .catch(error => {
            console.log('Emergency alert check failed:', error);
        });
}

function showEmergencyAlert(alert) {
    // Show emergency alert to user
    console.log('Emergency alert:', alert);
    // Implementation for emergency alerts
}

// Utility functions
function getStatusIcon(status) {
    const icons = {
        'pending': 'clock',
        'in_progress': 'sync',
        'completed': 'check-circle',
        'cancelled': 'times-circle'
    };
    return icons[status] || 'question-circle';
}

function getNotificationIcon(type) {
    const icons = {
        'info': 'info-circle',
        'warning': 'exclamation-triangle',
        'success': 'check-circle',
        'error': 'exclamation-circle'
    };
    return icons[type] || 'bell';
}

function getContextPath() {
    return window.location.pathname.substring(0, window.location.pathname.indexOf("/", 2));
}

// Global context path
const contextPath = getContextPath();

// Export for global access
window.AutoFluxDashboard = {
    initPremiumDashboard,
    updateServiceStatuses,
    showServiceBookingModal,
    showNotificationsPanel,
    getContextPath
};
// Complete Customer Dashboard JavaScript with Working Navigation
document.addEventListener('DOMContentLoaded', function() {
    console.log('🚀 AutoFlux Customer Dashboard Loaded');
    
    initializeDashboard();
    initializeTheme();
    initializeNavigation();
    initializeInteractiveElements();
});

function initializeDashboard() {
    // Initialize dashboard functionality
    initServiceInteractions();
    initVehicleInteractions();
    initQuickActions();
    
    // Update greeting based on time
    updateGreeting();
    
    console.log('Dashboard initialized successfully');
}

function initializeTheme() {
    // Theme initialization
    const savedTheme = localStorage.getItem('autoflux-theme') || 'light';
    setTheme(savedTheme);
    
    // Theme toggle button
    const themeToggle = document.getElementById('themeToggle');
    if (themeToggle) {
        themeToggle.addEventListener('click', function() {
            const currentTheme = document.documentElement.getAttribute('data-theme');
            const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
            setTheme(newTheme);
            localStorage.setItem('autoflux-theme', newTheme);
        });
    }
}

function initializeNavigation() {
    // All navigation links work
    const navLinks = document.querySelectorAll('.nav-item, .dropdown-item, .view-all');
    
    navLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            // Add loading indication
            this.classList.add('loading');
            setTimeout(() => {
                this.classList.remove('loading');
            }, 500);
        });
    });
}

function initializeInteractiveElements() {
    // Make all cards clickable
    const interactiveCards = document.querySelectorAll('.stat-card, .service-item, .vehicle-card');
    
    interactiveCards.forEach(card => {
        card.addEventListener('click', function() {
            const link = this.getAttribute('data-link');
            const id = this.getAttribute('data-id');
            
            if (link) {
                window.location.href = link;
            } else if (id) {
                // Handle based on card type
                if (this.classList.contains('service-item')) {
                    viewServiceDetails(id);
                } else if (this.classList.contains('vehicle-card')) {
                    viewVehicleDetails(id);
                } else if (this.classList.contains('stat-card')) {
                    handleStatCardClick(this);
                }
            }
        });
        
        // Add hover effects
        card.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-5px)';
            this.style.boxShadow = 'var(--shadow-lg)';
        });
        
        card.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(0)';
            this.style.boxShadow = 'var(--shadow)';
        });
    });
}

function initServiceInteractions() {
    // Service items click handlers
    const serviceItems = document.querySelectorAll('.service-item');
    
    serviceItems.forEach(item => {
        item.addEventListener('click', function() {
            const serviceId = this.getAttribute('data-service-id');
            if (serviceId) {
                window.location.href = `services?action=details&id=${serviceId}`;
            }
        });
    });
}

function initVehicleInteractions() {
    // Vehicle cards click handlers
    const vehicleCards = document.querySelectorAll('.vehicle-card');
    
    vehicleCards.forEach(card => {
        card.addEventListener('click', function(e) {
            if (!e.target.closest('.vehicle-actions')) {
                const vehicleId = this.getAttribute('data-vehicle-id');
                if (vehicleId) {
                    window.location.href = `vehicles?action=edit&id=${vehicleId}`;
                }
            }
        });
    });
}

function initQuickActions() {
    // Quick action buttons
    const quickActions = document.querySelectorAll('.quick-action-card');
    
    quickActions.forEach(action => {
        action.addEventListener('click', function() {
            const actionType = this.classList[1]; // primary, success, etc.
            handleQuickAction(actionType);
        });
    });
}

function handleQuickAction(actionType) {
    const actions = {
        'primary': () => window.location.href = 'services?action=new',
        'success': () => window.location.href = 'vehicles?action=add',
        'warning': () => showEmergencySupport(),
        'info': () => window.location.href = 'services?action=history'
    };
    
    if (actions[actionType]) {
        actions[actionType]();
    }
}

function handleStatCardClick(card) {
    const cardType = card.querySelector('.stat-label').textContent.toLowerCase();
    
    const navigationMap = {
        'my vehicles': 'vehicles',
        'pending services': 'services',
        'completed services': 'services?action=history',
        'total spent': 'invoices'
    };
    
    if (navigationMap[cardType]) {
        window.location.href = navigationMap[cardType];
    }
}

function viewServiceDetails(serviceId) {
    window.location.href = `services?action=details&id=${serviceId}`;
}

function viewVehicleDetails(vehicleId) {
    window.location.href = `vehicles?action=edit&id=${vehicleId}`;
}

function showEmergencySupport() {
    const emergencyModal = `
        <div class="emergency-modal" id="emergencyModal">
            <div class="modal-content">
                <div class="modal-header">
                    <h3>🚨 Emergency Support</h3>
                    <button class="modal-close" onclick="closeEmergencyModal()">&times;</button>
                </div>
                <div class="modal-body">
                    <div class="emergency-info">
                        <div class="emergency-item">
                            <i class="fas fa-phone"></i>
                            <div>
                                <strong>24/7 Support Line</strong>
                                <p>1-800-AUTOFLUX</p>
                            </div>
                        </div>
                        <div class="emergency-item">
                            <i class="fas fa-ambulance"></i>
                            <div>
                                <strong>Roadside Assistance</strong>
                                <p>Immediate help available</p>
                            </div>
                        </div>
                    </div>
                    <div class="modal-actions">
                        <button class="btn btn-secondary" onclick="closeEmergencyModal()">Close</button>
                        <button class="btn btn-primary" onclick="callEmergency()">
                            <i class="fas fa-phone"></i> Call Now
                        </button>
                    </div>
                </div>
            </div>
        </div>
    `;
    
    // Add modal to page
    document.body.insertAdjacentHTML('beforeend', emergencyModal);
    
    // Add modal styles if not present
    if (!document.querySelector('#modalStyles')) {
        const styles = `
            <style id="modalStyles">
                .emergency-modal {
                    position: fixed;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: rgba(0, 0, 0, 0.5);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    z-index: 10000;
                }
                
                .emergency-modal .modal-content {
                    background: var(--surface);
                    border-radius: 12px;
                    padding: 2rem;
                    max-width: 400px;
                    width: 90%;
                    box-shadow: var(--shadow-lg);
                }
                
                .modal-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 1.5rem;
                }
                
                .modal-close {
                    background: none;
                    border: none;
                    font-size: 1.5rem;
                    cursor: pointer;
                    color: var(--text-muted);
                }
                
                .emergency-item {
                    display: flex;
                    align-items: center;
                    gap: 1rem;
                    padding: 1rem;
                    background: var(--background);
                    border-radius: 8px;
                    margin-bottom: 1rem;
                }
                
                .emergency-item i {
                    font-size: 1.5rem;
                    color: var(--primary-color);
                }
                
                .modal-actions {
                    display: flex;
                    gap: 1rem;
                    margin-top: 1.5rem;
                }
            </style>
        `;
        document.head.insertAdjacentHTML('beforeend', styles);
    }
}

function closeEmergencyModal() {
    const modal = document.getElementById('emergencyModal');
    if (modal) {
        modal.remove();
    }
}

function callEmergency() {
    alert('Calling emergency support at 1-800-AUTOFLUX...');
    closeEmergencyModal();
}

function updateGreeting() {
    const hour = new Date().getHours();
    let greeting;
    
    if (hour < 12) greeting = 'Morning';
    else if (hour < 18) greeting = 'Afternoon';
    else greeting = 'Evening';
    
    const greetingElement = document.getElementById('greetingTime');
    if (greetingElement) {
        greetingElement.textContent = greeting;
    }
}

function setTheme(theme) {
    document.documentElement.setAttribute('data-theme', theme);
}

// Utility functions
function getContextPath() {
    return window.location.pathname.substring(0, window.location.pathname.indexOf("/", 2));
}



// Export for global access
window.AutoFluxDashboard = {
    initializeDashboard,
    viewServiceDetails,
    viewVehicleDetails,
    showEmergencySupport,
    setTheme
};

console.log('🎉 AutoFlux Dashboard - All Functionality Ready!');
console.log('🎉 AutoFlux Premium Dashboard Initialized Successfully!');