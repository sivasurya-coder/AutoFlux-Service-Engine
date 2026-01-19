// register.js - Updated for public registration (no role selection)
document.addEventListener('DOMContentLoaded', function() {
    const registerForm = document.getElementById('registerForm');
    const usernameInput = document.getElementById('username');
    const emailInput = document.getElementById('email');
    const passwordInput = document.getElementById('password');
    const confirmPasswordInput = document.getElementById('confirmPassword');
    const passwordStrength = document.getElementById('passwordStrength');
    const registerBtn = document.getElementById('registerBtn');

    // Toast message system
    function showToast(message, type = 'info', duration = 5000) {
        const toastContainer = document.getElementById('toastContainer');
        const toast = document.createElement('div');
        toast.className = `toast toast-${type}`;
        
        const icons = {
            success: '✅',
            error: '❌',
            info: 'ℹ️'
        };
        
        toast.innerHTML = `
            <span class="toast-icon">${icons[type]}</span>
            <div class="toast-content">
                <div class="toast-title">${type.charAt(0).toUpperCase() + type.slice(1)}</div>
                <div class="toast-message">${message}</div>
            </div>
            <button class="toast-close" onclick="this.parentElement.remove()">×</button>
        `;
        
        toastContainer.appendChild(toast);
        
        setTimeout(() => toast.classList.add('show'), 100);
        
        if (duration > 0) {
            setTimeout(() => {
                toast.classList.remove('show');
                toast.classList.add('hide');
                setTimeout(() => toast.remove(), 500);
            }, duration);
        }
    }

    // Password strength checker
    function checkPasswordStrength(password) {
        let strength = 0;
        
        if (password.length >= 8) strength++;
        if (password.match(/[a-z]/) && password.match(/[A-Z]/)) strength++;
        if (password.match(/\d/)) strength++;
        if (password.match(/[^a-zA-Z\d]/)) strength++;
        
        return strength;
    }

    // Update password strength visual
    passwordInput.addEventListener('input', function() {
        const strength = checkPasswordStrength(this.value);
        const strengthClasses = ['', 'strength-weak', 'strength-medium', 'strength-strong', 'strength-strong'];
        
        passwordStrength.className = 'strength-bar ' + strengthClasses[strength];
    });

    // Real-time password match validation
    confirmPasswordInput.addEventListener('input', function() {
        if (this.value && passwordInput.value !== this.value) {
            this.style.borderColor = 'var(--error-color)';
            showToast('Passwords do not match', 'error', 3000);
        } else if (this.value) {
            this.style.borderColor = 'var(--success-color)';
        } else {
            this.style.borderColor = 'var(--border-color)';
        }
    });

    // Form submission
    registerForm.addEventListener('submit', function(e) {
        const username = usernameInput.value.trim();
        const email = emailInput.value.trim();
        const password = passwordInput.value;
        const confirmPassword = confirmPasswordInput.value;
        
        // Client-side validation
        let isValid = true;
        
        if (username.length < 3) {
            showToast('Username must be at least 3 characters', 'error', 4000);
            usernameInput.focus();
            isValid = false;
        }
        
        if (!email.match(/^[^\s@]+@[^\s@]+\.[^\s@]+$/)) {
            showToast('Please enter a valid email address', 'error', 4000);
            emailInput.focus();
            isValid = false;
        }
        
        if (password.length < 6) {
            showToast('Password must be at least 6 characters', 'error', 4000);
            passwordInput.focus();
            isValid = false;
        }
        
        if (password !== confirmPassword) {
            showToast('Passwords do not match', 'error', 4000);
            confirmPasswordInput.focus();
            isValid = false;
        }
        
        if (!isValid) {
            e.preventDefault();
            return;
        }
        
        // Show loading state
        registerBtn.disabled = true;
        registerBtn.classList.add('loading');
        registerBtn.innerHTML = 'Creating Account...';
        
        // Form will submit normally to your servlet
        // Role is automatically set to "user" via hidden field
    });

    // Auto-focus first input on desktop
    if (!('ontouchstart' in window)) {
        usernameInput.focus();
    }

    console.log('AutoFlux Registration Page Loaded - Public Registration Only');
});