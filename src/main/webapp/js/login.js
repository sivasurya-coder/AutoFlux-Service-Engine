// login.js
document.addEventListener('DOMContentLoaded', function() {
    const loginForm = document.querySelector('form');
    const usernameInput = document.getElementById('username');
    const passwordInput = document.getElementById('password');
    
    // Auto-focus username field
    usernameInput.focus();
    
    // Form validation
    loginForm.addEventListener('submit', function(e) {
        const username = usernameInput.value.trim();
        const password = passwordInput.value;
        
        if (username.length < 3) {
            e.preventDefault();
            alert('Username must be at least 3 characters long');
            usernameInput.focus();
            return;
        }
        
        if (password.length < 6) {
            e.preventDefault();
            alert('Password must be at least 6 characters long');
            passwordInput.focus();
            return;
        }
    });
    
    console.log('AutoFlux Login Page Loaded');
});