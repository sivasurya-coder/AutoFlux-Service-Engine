// manage-queue.js - Service Queue Management
document.addEventListener('DOMContentLoaded', function() {
    initQueueTabs();
    initServiceCards();
    initModalHandlers();
    initRealTimeUpdates();
});

// Tab Management
function initQueueTabs() {
    const tabBtns = document.querySelectorAll('.tab-btn');
    const tabContents = document.querySelectorAll('.tab-content');
    
    tabBtns.forEach(btn => {
        btn.addEventListener('click', function() {
            const tabId = this.getAttribute('data-tab');
            
            // Update active tab button
            tabBtns.forEach(b => b.classList.remove('active'));
            this.classList.add('active');
            
            // Show corresponding tab content
            tabContents.forEach(content => {
                content.classList.remove('active');
                if (content.id === `${tabId}-tab`) {
                    content.classList.add('active');
                }
            });
        });
    });
}

// Service Card Interactions
function initServiceCards() {
    const serviceCards = document.querySelectorAll('.service-card');
    
    serviceCards.forEach(card => {
        card.addEventListener('click', function(e) {
            if (!e.target.closest('.service-actions') && !e.target.closest('.status-select')) {
                const serviceId = this.getAttribute('data-service-id');
                openServiceDetails(serviceId);
            }
        });
    });
}

// Modal Management
function initModalHandlers() {
    const modal = document.getElementById('editServiceModal');
    
    // Close modal when clicking outside
    modal.addEventListener('click', function(e) {
        if (e.target === modal) {
            closeEditModal();
        }
    });
    
    // Close modal with ESC key
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            closeEditModal();
        }
    });
}

// Service Status Updates
function updateServiceStatus(serviceId, newStatus) {
    if (!serviceId || !newStatus) return;
    
    const formData = new FormData();
    formData.append('action', 'updateStatus');
    formData.append('serviceId', serviceId);
    formData.append('status', newStatus);
    
    fetch('${pageContext.request.contextPath}/manage-queue', {
        method: 'POST',
        body: formData
    })
    .then(response => {
        if (response.ok) {
            showNotification('Service status updated successfully!', 'success');
            // Refresh the page after a short delay
            setTimeout(() => {
                window.location.reload();
            }, 1500);
        } else {
            throw new Error('Failed to update status');
        }
    })
    .catch(error => {
        console.error('Error updating service status:', error);
        showNotification('Failed to update service status', 'error');
    });
}

// Modal Functions
function openEditModal(serviceId) {
    const modal = document.getElementById('editServiceModal');
    const serviceIdInput = document.getElementById('editServiceId');
    
    serviceIdInput.value = serviceId;
    modal.style.display = 'flex';
    
    // Populate modal with current service data
    populateEditModal(serviceId);
}

function closeEditModal() {
    const modal = document.getElementById('editServiceModal');
    modal.style.display = 'none';
}

function populateEditModal(serviceId) {
    // Fetch service details and populate modal
    // This would typically make an AJAX call to get service details
    console.log('Populating modal for service:', serviceId);
}

function openServiceDetails(serviceId) {
    // Open service details view/modal
    console.log('Opening details for service:', serviceId);
}

// Real-time Updates
function initRealTimeUpdates() {
    // Refresh queue data every 30 seconds
    setInterval(refreshQueueData, 30000);
}

function refreshQueueData() {
    // This would typically make an AJAX call to get updated queue data
    console.log('Refreshing queue data...');
}

// Notification System
function showNotification(message, type = 'info') {
    const notificationContainer = document.querySelector('.notification-container') || createNotificationContainer();
    
    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    notification.innerHTML = `
        <div class="notification-icon">${type === 'success' ? '✓' : type === 'error' ? '✕' : 'ℹ'}</div>
        <div class="notification-content">
            <div class="notification-title">${type.charAt(0).toUpperCase() + type.slice(1)}</div>
            <div class="notification-message">${message}</div>
        </div>
        <button class="notification-close">×</button>
    `;
    
    notificationContainer.appendChild(notification);
    
    // Show notification
    setTimeout(() => notification.classList.add('show'), 100);
    
    // Auto-hide after 5 seconds
    const autoHide = setTimeout(() => {
        hideNotification(notification);
    }, 5000);
    
    // Close button
    const closeBtn = notification.querySelector('.notification-close');
    closeBtn.addEventListener('click', () => {
        clearTimeout(autoHide);
        hideNotification(notification);
    });
}

function hideNotification(notification) {
    notification.classList.remove('show');
    notification.classList.add('hide');
    
    setTimeout(() => {
        if (notification.parentNode) {
            notification.parentNode.removeChild(notification);
        }
    }, 300);
}

function createNotificationContainer() {
    const container = document.createElement('div');
    container.className = 'notification-container';
    document.body.appendChild(container);
    return container;
}

// Utility Functions
function formatDate(dateString) {
    return new Date(dateString).toLocaleDateString('en-US', {
        year: 'numeric',
        month: 'short',
        day: 'numeric',
        hour: '2-digit',
        minute: '2-digit'
    });
}

function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
        const later = () => {
            clearTimeout(timeout);
            func(...args);
        };
        clearTimeout(timeout);
        timeout = setTimeout(later, wait);
    };
}