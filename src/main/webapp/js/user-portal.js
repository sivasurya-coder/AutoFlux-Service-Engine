// user-dashboard.js - Premium MNC Level Interactions
document.addEventListener('DOMContentLoaded', function() {
    initializePremiumDashboard();
    setupInteractiveElements();
    
    // Show welcome animation
    setTimeout(() => {
        showPremiumToast('Welcome to AutoFlux Premium Experience!', 'success');
    }, 1000);
});

function initializePremiumDashboard() {
    console.log('🚀 AutoFlux Premium Dashboard Initialized');
    
    // Add loading animation to stats
    animateStats();
    
    // Setup vehicle interactions
    setupVehicleInteractions();
    
    // Setup service timeline animations
    animateTimeline();
}

function setupInteractiveElements() {
    // Profile dropdown
    const profile = document.querySelector('.user-profile');
    if (profile) {
        profile.addEventListener('click', function() {
            showPremiumToast('Profile menu coming soon!', 'info');
        });
    }
    
    // Quick action buttons
    const quickActions = document.querySelectorAll('.quick-action-btn');
    quickActions.forEach(btn => {
        btn.addEventListener('click', function() {
            const actionText = this.querySelector('span').textContent;
            showPremiumToast(`${actionText} feature launching soon!`, 'info');
        });
    });
    
    // Vehicle action buttons
    const vehicleActions = document.querySelectorAll('.vehicle-action');
    vehicleActions.forEach(btn => {
        btn.addEventListener('click', function() {
            showPremiumToast('Service scheduling system loading...', 'info');
        });
    });
}

function animateStats() {
    const statValues = document.querySelectorAll('.stat-value');
    statValues.forEach(stat => {
        const finalValue = stat.textContent;
        stat.textContent = '0';
        
        let current = 0;
        const increment = finalValue / 30;
        const timer = setInterval(() => {
            current += increment;
            if (current >= finalValue) {
                stat.textContent = finalValue;
                clearInterval(timer);
            } else {
                stat.textContent = Math.floor(current);
            }
        }, 50);
    });
}

function setupVehicleInteractions() {
    const vehicleItems = document.querySelectorAll('.vehicle-item');
    vehicleItems.forEach(item => {
        item.addEventListener('click', function(e) {
            if (!e.target.closest('.vehicle-actions')) {
                const vehicleName = this.querySelector('h4').textContent;
                showPremiumToast(`Opening ${vehicleName} details...`, 'info');
            }
        });
    });
}

function animateTimeline() {
    const timelineItems = document.querySelectorAll('.timeline-item');
    timelineItems.forEach((item, index) => {
        setTimeout(() => {
            item.style.opacity = '0';
            item.style.transform = 'translateX(-20px)';
            item.style.transition = 'all 0.5s ease';
            
            setTimeout(() => {
                item.style.opacity = '1';
                item.style.transform = 'translateX(0)';
            }, 100);
        }, index * 200);
    });
}

// Modal Functions
function showServiceModal() {
    const modal = document.getElementById('serviceModal');
    modal.classList.add('show');
    showPremiumToast('Opening premium service scheduler...', 'info');
}

function showVehicleModal() {
    const modal = document.getElementById('vehicleModal');
    modal.classList.add('show');
    showPremiumToast('Vehicle management portal loading...', 'info');
}

function closeModal(modalId) {
    const modal = document.getElementById(modalId);
    modal.classList.remove('show');
}

// Close modal when clicking outside
window.addEventListener('click', function(event) {
    const modals = document.querySelectorAll('.modal');
    modals.forEach(modal => {
        if (event.target === modal) {
            modal.classList.remove('show');
        }
    });
});

// Premium Toast System
function showPremiumToast(message, type = 'info') {
    const toastContainer = document.getElementById('toastContainer');
    const toast = document.createElement('div');
    toast.className = `toast toast-${type}`;
    
    const icons = {
        success: '✅',
        error: '❌', 
        info: '💎'
    };
    
    toast.innerHTML = `
        <span class="toast-icon">${icons[type]}</span>
        <div class="toast-content">
            <div class="toast-message">${message}</div>
        </div>
        <button class="toast-close" onclick="this.parentElement.remove()">
            <i class="fas fa-times"></i>
        </button>
    `;
    
    toastContainer.appendChild(toast);
    setTimeout(() => toast.classList.add('show'), 100);
    
    // Auto remove after duration
    setTimeout(() => {
        toast.classList.remove('show');
        toast.classList.add('hide');
        setTimeout(() => toast.remove(), 500);
    }, 5000);
}

// Make functions globally available
window.showServiceModal = showServiceModal;
window.showVehicleModal = showVehicleModal;
window.closeModal = closeModal;
window.showPremiumToast = showPremiumToast;

// Add some premium effects
document.addEventListener('mousemove', function(e) {
    const cards = document.querySelectorAll('.stat-card, .content-card');
    cards.forEach(card => {
        const rect = card.getBoundingClientRect();
        const x = e.clientX - rect.left;
        const y = e.clientY - rect.top;
        
        const centerX = rect.width / 2;
        const centerY = rect.height / 2;
        
        const angleY = (x - centerX) / 25;
        const angleX = (centerY - y) / 25;
        
        card.style.transform = `perspective(1000px) rotateX(${angleX}deg) rotateY(${angleY}deg)`;
    });
});

document.addEventListener('mouseleave', function() {
    const cards = document.querySelectorAll('.stat-card, .content-card');
    cards.forEach(card => {
        card.style.transform = 'perspective(1000px) rotateX(0) rotateY(0)';
    });
});