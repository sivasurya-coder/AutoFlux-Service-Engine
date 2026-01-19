// service-management.js - Service Creation and Management
document.addEventListener('DOMContentLoaded', function() {
    initVehicleSelection();
    initServiceTypeSelection();
    initCostCalculator();
    initFormValidation();
    initFormInteractions();
});

// Vehicle Selection
function initVehicleSelection() {
    const vehicleSelect = document.getElementById('vehicleId');
    const vehiclePreview = document.getElementById('vehiclePreview');
    
    if (vehicleSelect) {
        vehicleSelect.addEventListener('change', function() {
            const selectedOption = this.options[this.selectedIndex];
            
            if (this.value) {
                // Show vehicle preview
                vehiclePreview.style.display = 'block';
                
                // Extract vehicle details from option text
                const vehicleText = selectedOption.text;
                const parts = vehicleText.split(' - ');
                
                if (parts.length >= 2) {
                    const brandModel = parts[0].split(' ');
                    document.getElementById('previewBrand').textContent = brandModel[0] || '-';
                    document.getElementById('previewModel').textContent = brandModel.slice(1).join(' ') || '-';
                    document.getElementById('previewYear').textContent = '2023'; // Default year
                    document.getElementById('previewColor').textContent = 'Not specified';
                }
            } else {
                vehiclePreview.style.display = 'none';
            }
        });
    }
}

// Service Type Selection
function initServiceTypeSelection() {
    const serviceCards = document.querySelectorAll('.service-card-option');
    const customServiceInput = document.getElementById('customService');
    const estimatedCostInput = document.getElementById('estimatedCost');
    
    serviceCards.forEach(card => {
        card.addEventListener('click', function() {
            // Remove active class from all cards
            serviceCards.forEach(c => c.classList.remove('active'));
            
            // Add active class to clicked card
            this.classList.add('active');
            
            // Set service type and cost
            const serviceName = this.getAttribute('data-service');
            const serviceCost = this.getAttribute('data-cost');
            
            // Clear custom service
            customServiceInput.value = '';
            estimatedCostInput.value = serviceCost;
            
            // Update cost display
            updateCostDisplay(parseFloat(serviceCost));
        });
    });
    
    // Custom service input
    if (customServiceInput) {
        customServiceInput.addEventListener('input', function() {
            if (this.value.trim()) {
                // Clear predefined service selection
                serviceCards.forEach(c => c.classList.remove('active'));
            }
        });
    }
    
    // Estimated cost input
    if (estimatedCostInput) {
        estimatedCostInput.addEventListener('input', function() {
            const cost = parseFloat(this.value) || 0;
            updateCostDisplay(cost);
        });
    }
}

// Cost Calculation
function initCostCalculator() {
    const partsCostInput = document.createElement('input');
    partsCostInput.type = 'number';
    partsCostInput.step = '0.01';
    partsCostInput.min = '0';
    partsCostInput.placeholder = '0.00';
    partsCostInput.className = 'form-input';
    partsCostInput.style.marginTop = '0.5rem';
    
    // Add parts cost input to the cost summary
    const partsCostItem = document.querySelector('#partsCost').closest('.cost-item');
    partsCostItem.innerHTML = `
        <span class="cost-label">Additional Parts:</span>
        <div class="cost-input-group">
            <input type="number" id="partsCostInput" step="0.01" min="0" 
                   placeholder="0.00" class="form-input small">
            <span class="cost-value">$<span id="partsCostDisplay">0.00</span></span>
        </div>
    `;
    
    const partsCostInputField = document.getElementById('partsCostInput');
    const partsCostDisplay = document.getElementById('partsCostDisplay');
    
    if (partsCostInputField) {
        partsCostInputField.addEventListener('input', function() {
            const partsCost = parseFloat(this.value) || 0;
            partsCostDisplay.textContent = partsCost.toFixed(2);
            calculateTotalCost();
        });
    }
}

function updateCostDisplay(serviceCost) {
    const serviceCostDisplay = document.getElementById('serviceCost');
    serviceCostDisplay.textContent = `$${serviceCost.toFixed(2)}`;
    calculateTotalCost();
}

function calculateTotalCost() {
    const serviceCostText = document.getElementById('serviceCost').textContent;
    const partsCostText = document.getElementById('partsCostDisplay').textContent;
    
    const serviceCost = parseFloat(serviceCostText.replace('$', '')) || 0;
    const partsCost = parseFloat(partsCostText) || 0;
    
    const totalCost = serviceCost + partsCost;
    document.getElementById('totalCost').textContent = `$${totalCost.toFixed(2)}`;
}

// Form Validation
function initFormValidation() {
    const form = document.getElementById('serviceForm');
    
    if (form) {
        form.addEventListener('submit', function(e) {
            if (!validateForm()) {
                e.preventDefault();
                showFormErrors();
            }
        });
    }
}

function validateForm() {
    let isValid = true;
    const errors = [];
    
    // Vehicle selection
    const vehicleSelect = document.getElementById('vehicleId');
    if (!vehicleSelect.value) {
        errors.push('Please select a vehicle');
        isValid = false;
    }
    
    // Service type
    const selectedService = document.querySelector('.service-card-option.active');
    const customService = document.getElementById('customService').value.trim();
    
    if (!selectedService && !customService) {
        errors.push('Please select a service type or enter a custom service');
        isValid = false;
    }
    
    // Problem description
    const problemDesc = document.getElementById('problemDescription');
    if (!problemDesc.value.trim()) {
        errors.push('Please describe the problem or service requirements');
        isValid = false;
    }
    
    // Show errors if any
    if (errors.length > 0) {
        showNotification(errors.join('<br>'), 'error');
    }
    
    return isValid;
}

function showFormErrors() {
    // Highlight invalid fields
    const invalidFields = document.querySelectorAll(':invalid');
    invalidFields.forEach(field => {
        field.style.borderColor = '#ef4444';
        
        field.addEventListener('input', function() {
            if (this.checkValidity()) {
                this.style.borderColor = '';
            }
        });
    });
}

// Form Interactions
function initFormInteractions() {
    // Real-time form validation
    const formInputs = document.querySelectorAll('input, select, textarea');
    formInputs.forEach(input => {
        input.addEventListener('blur', function() {
            validateField(this);
        });
    });
    
    // Character counter for problem description
    const problemDesc = document.getElementById('problemDescription');
    if (problemDesc) {
        const charCounter = document.createElement('div');
        charCounter.className = 'char-counter';
        charCounter.style.textAlign = 'right';
        charCounter.style.fontSize = '0.8rem';
        charCounter.style.color = '#64748b';
        charCounter.style.marginTop = '0.25rem';
        
        problemDesc.parentNode.appendChild(charCounter);
        
        problemDesc.addEventListener('input', function() {
            const count = this.value.length;
            charCounter.textContent = `${count} characters`;
            
            if (count > 500) {
                charCounter.style.color = '#ef4444';
            } else if (count > 300) {
                charCounter.style.color = '#f59e0b';
            } else {
                charCounter.style.color = '#64748b';
            }
        });
    }
}

function validateField(field) {
    if (!field.checkValidity()) {
        field.style.borderColor = '#ef4444';
        return false;
    } else {
        field.style.borderColor = '';
        return true;
    }
}

// Form Reset
function resetForm() {
    const form = document.getElementById('serviceForm');
    if (form) {
        form.reset();
        
        // Reset custom displays
        document.getElementById('vehiclePreview').style.display = 'none';
        document.querySelectorAll('.service-card-option').forEach(card => {
            card.classList.remove('active');
        });
        
        // Reset cost display
        document.getElementById('serviceCost').textContent = '$0.00';
        document.getElementById('partsCostDisplay').textContent = '0.00';
        document.getElementById('totalCost').textContent = '$0.00';
        
        showNotification('Form has been reset', 'info');
    }
}

// Notification System (same as previous)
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
    
    setTimeout(() => notification.classList.add('show'), 100);
    
    const autoHide = setTimeout(() => {
        hideNotification(notification);
    }, 5000);
    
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
function formatCurrency(amount) {
    return new Intl.NumberFormat('en-US', {
        style: 'currency',
        currency: 'USD'
    }).format(amount);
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