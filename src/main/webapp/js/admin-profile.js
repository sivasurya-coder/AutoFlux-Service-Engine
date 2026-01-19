// admin-profile.js - Admin Profile Management
document.addEventListener('DOMContentLoaded', function() {
    initProfileForm();
    initPasswordForm();
    initPasswordStrength();
    initFormValidation();
});

// Profile Form Handling
function initProfileForm() {
    const profileForm = document.getElementById('profileForm');
    
    if (profileForm) {
        profileForm.addEventListener('submit', function(e) {
            if (!validateProfileForm()) {
                e.preventDefault();
                showFormErrors(this);
            } else {
                // Show loading state
                const submitBtn = this.querySelector('button[type="submit"]');
                const originalText = submitBtn.innerHTML;
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Updating...';
                submitBtn.disabled = true;
                
                // Re-enable after 3 seconds (in case of error)
                setTimeout(() => {
                    submitBtn.innerHTML = originalText;
                    submitBtn.disabled = false;
                }, 3000);
            }
        });
    }
}

// Password Form Handling
function initPasswordForm() {
    const passwordForm = document.getElementById('passwordForm');
    
    if (passwordForm) {
        passwordForm.addEventListener('submit', function(e) {
            if (!validatePasswordForm()) {
                e.preventDefault();
                showFormErrors(this);
            } else {
                // Show loading state
                const submitBtn = this.querySelector('button[type="submit"]');
                const originalText = submitBtn.innerHTML;
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Changing...';
                submitBtn.disabled = true;
            }
        });
        
        // Real-time password confirmation check
        const newPassword = document.getElementById('newPassword');
        const confirmPassword = document.getElementById('confirmPassword');
        
        if (newPassword && confirmPassword) {
            confirmPassword.addEventListener('input', function() {
                const newPassValue = newPassword.value;
                const confirmValue = this.value;
                
                if (confirmValue && newPassValue !== confirmValue) {
                    this.style.borderColor = '#ef4444';
                    showFieldError(this, 'Passwords do not match');
                } else if (confirmValue) {
                    this.style.borderColor = '#10b981';
                    clearFieldError(this);
                } else {
                    this.style.borderColor = '';
                    clearFieldError(this);
                }
            });
        }
    }
}

// Password Strength Indicator
function initPasswordStrength() {
    const passwordInput = document.getElementById('newPassword');
    const strengthBar = document.getElementById('passwordStrength');
    
    if (passwordInput && strengthBar) {
        passwordInput.addEventListener('input', function() {
            const strength = calculatePasswordStrength(this.value);
            updateStrengthDisplay(strengthBar, strength);
        });
    }
}

function calculatePasswordStrength(password) {
    let strength = 0;
    
    if (password.length >= 8) strength++;
    if (password.match(/[a-z]/) && password.match(/[A-Z]/)) strength++;
    if (password.match(/\d/)) strength++;
    if (password.match(/[^a-zA-Z\d]/)) strength++;
    
    return strength;
}

function updateStrengthDisplay(strengthBar, strength) {
    const strengthClasses = ['', 'weak', 'fair', 'good', 'strong'];
    const strengthLabels = ['', 'Weak', 'Fair', 'Good', 'Strong'];
    const strengthColors = ['', '#ef4444', '#f59e0b', '#3b82f6', '#10b981'];
    
    strengthBar.className = 'strength-bar ' + strengthClasses[strength];
    strengthBar.style.width = (strength * 25) + '%';
    strengthBar.style.backgroundColor = strengthColors[strength];
    strengthBar.setAttribute('data-strength', strengthLabels[strength]);
}

// Form Validation
function initFormValidation() {
    // Real-time validation for all forms
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        const inputs = form.querySelectorAll('input, textarea, select');
        inputs.forEach(input => {
            input.addEventListener('blur', function() {
                validateField(this);
            });
        });
    });
}

function validateProfileForm() {
    let isValid = true;
    const errors = [];
    
    // Username validation
    const username = document.getElementById('username');
    if (username && username.value.length < 3) {
        errors.push('Username must be at least 3 characters long');
        isValid = false;
    }
    
    // Email validation
    const email = document.getElementById('email');
    if (email && !isValidEmail(email.value)) {
        errors.push('Please enter a valid email address');
        isValid = false;
    }
    
    if (errors.length > 0) {
        showNotification(errors.join('<br>'), 'error');
    }
    
    return isValid;
}

function validatePasswordForm() {
    let isValid = true;
    const errors = [];
    
    const currentPassword = document.getElementById('currentPassword');
    const newPassword = document.getElementById('newPassword');
    const confirmPassword = document.getElementById('confirmPassword');
    
    if (currentPassword && !currentPassword.value) {
        errors.push('Current password is required');
        isValid = false;
    }
    
    if (newPassword && newPassword.value.length < 6) {
        errors.push('New password must be at least 6 characters long');
        isValid = false;
    }
    
    if (newPassword && confirmPassword && newPassword.value !== confirmPassword.value) {
        errors.push('New passwords do not match');
        isValid = false;
    }
    
    if (errors.length > 0) {
        showNotification(errors.join('<br>'), 'error');
    }
    
    return isValid;
}

function validateField(field) {
    let isValid = true;
    
    switch(field.type) {
        case 'email':
            if (field.value && !isValidEmail(field.value)) {
                showFieldError(field, 'Please enter a valid email address');
                isValid = false;
            } else {
                clearFieldError(field);
            }
            break;
            
        case 'text':
            if (field.required && !field.value.trim()) {
                showFieldError(field, 'This field is required');
                isValid = false;
            } else {
                clearFieldError(field);
            }
            break;
            
        case 'password':
            if (field.required && !field.value) {
                showFieldError(field, 'This field is required');
                isValid = false;
            } else {
                clearFieldError(field);
            }
            break;
    }
    
    return isValid;
}

function showFieldError(field, message) {
    field.style.borderColor = '#ef4444';
    
    // Remove existing error
    const existingError = field.parentNode.querySelector('.field-error');
    if (existingError) {
        existingError.remove();
    }
    
    // Add error message
    const errorElement = document.createElement('div');
    errorElement.className = 'field-error';
    errorElement.style.color = '#ef4444';
    errorElement.style.fontSize = '0.8rem';
    errorElement.style.marginTop = '0.25rem';
    errorElement.textContent = message;
    
    field.parentNode.appendChild(errorElement);
}

function clearFieldError(field) {
    field.style.borderColor = '';
    
    const existingError = field.parentNode.querySelector('.field-error');
    if (existingError) {
        existingError.remove();
    }
}

function showFormErrors(form) {
    const invalidFields = form.querySelectorAll(':invalid');
    invalidFields.forEach(field => {
        field.style.borderColor = '#ef4444';
    });
}

// Utility Functions
function isValidEmail(email) {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailRegex.test(email);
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

// Export for module usage
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        validateProfileForm,
        validatePasswordForm,
        calculatePasswordStrength
    };
}