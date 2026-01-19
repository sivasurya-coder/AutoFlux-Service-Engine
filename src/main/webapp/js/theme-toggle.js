// Enhanced Theme Toggle with Advanced Features
document.addEventListener('DOMContentLoaded', function() {
    initializeEnhancedTheme();
    
    const themeToggle = document.getElementById('themeToggle');
    if (themeToggle) {
        themeToggle.addEventListener('click', toggleEnhancedTheme);
    }
    
    // Listen for system theme changes
    watchSystemTheme();
});

function initializeEnhancedTheme() {
    const savedTheme = localStorage.getItem('autoflux-theme');
    const systemPrefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
    
    let theme;
    
    if (savedTheme) {
        theme = savedTheme;
    } else {
        theme = systemPrefersDark ? 'dark' : 'light';
    }
    
    setEnhancedTheme(theme);
    saveThemePreference(theme);
}

function toggleEnhancedTheme() {
    const currentTheme = document.documentElement.getAttribute('data-theme');
    const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
    
    // Add toggle animation
    const themeToggle = document.getElementById('themeToggle');
    themeToggle.style.transform = 'scale(0.8) rotate(180deg)';
    
    setTimeout(() => {
        setEnhancedTheme(newTheme);
        saveThemePreference(newTheme);
        
        themeToggle.style.transform = 'scale(1) rotate(0deg)';
    }, 300);
    
    // Play theme change sound (optional)
    playThemeChangeSound();
}

function setEnhancedTheme(theme) {
    document.documentElement.setAttribute('data-theme', theme);
    
    // Update meta theme-color for mobile browsers
    updateMetaThemeColor(theme);
    
    // Update favicon based on theme
    updateFavicon(theme);
    
    // Add theme transition class
    document.documentElement.classList.add('theme-transition');
    setTimeout(() => {
        document.documentElement.classList.remove('theme-transition');
    }, 300);
    
    // Dispatch custom event for theme change
    window.dispatchEvent(new CustomEvent('themeChanged', { detail: { theme } }));
}

function updateMetaThemeColor(theme) {
    let metaThemeColor = document.querySelector('meta[name="theme-color"]');
    
    if (!metaThemeColor) {
        metaThemeColor = document.createElement('meta');
        metaThemeColor.name = 'theme-color';
        document.head.appendChild(metaThemeColor);
    }
    
    const colors = {
        light: '#6366f1',
        dark: '#0f172a'
    };
    
    metaThemeColor.setAttribute('content', colors[theme] || colors.light);
}

function updateFavicon(theme) {
    // You can implement different favicons for light/dark themes
    const favicon = document.querySelector("link[rel*='icon']");
    if (favicon) {
        // Example: favicon.href = `/favicon-${theme}.ico`;
    }
}

function playThemeChangeSound() {
    // Optional: Play a subtle sound on theme change
    try {
        const audioContext = new (window.AudioContext || window.webkitAudioContext)();
        const oscillator = audioContext.createOscillator();
        const gainNode = audioContext.createGain();
        
        oscillator.connect(gainNode);
        gainNode.connect(audioContext.destination);
        
        oscillator.type = 'sine';
        oscillator.frequency.value = theme === 'dark' ? 392 : 523; // G4 or C5
        gainNode.gain.value = 0.1;
        
        oscillator.start();
        gainNode.gain.exponentialRampToValueAtTime(0.001, audioContext.currentTime + 0.5);
        oscillator.stop(audioContext.currentTime + 0.5);
    } catch (error) {
        // Audio not supported or blocked
    }
}

function watchSystemTheme() {
    const mediaQuery = window.matchMedia('(prefers-color-scheme: dark)');
    
    mediaQuery.addEventListener('change', (e) => {
        // Only auto-switch if user hasn't set a preference
        if (!localStorage.getItem('autoflux-theme')) {
            setEnhancedTheme(e.matches ? 'dark' : 'light');
        }
    });
}

function saveThemePreference(theme) {
    localStorage.setItem('autoflux-theme', theme);
    
    // Also save to session storage for quick access
    sessionStorage.setItem('current-theme', theme);
}

// Add CSS for theme transitions
const themeStyles = document.createElement('style');
themeStyles.textContent = `
    .theme-transition * {
        transition: background-color 0.3s ease, color 0.3s ease, border-color 0.3s ease !important;
    }
`;
document.head.appendChild(themeStyles);

// Export for global access
window.ThemeManager = {
    toggleEnhancedTheme,
    setEnhancedTheme,
    initializeEnhancedTheme,
    getCurrentTheme: () => document.documentElement.getAttribute('data-theme')
};

console.log('🎨 Enhanced Theme Manager Initialized');