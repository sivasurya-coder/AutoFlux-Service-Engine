// staff-management.js - Staff Management Functionality
document.addEventListener('DOMContentLoaded', function() {
    initTeamTabs();
    initModals();
    initFormValidation();
    initSearchAndFilter();
});

// Team Tabs Management
function initTeamTabs() {
    var tabBtns = document.querySelectorAll('.tab-btn');
    var tabContents = document.querySelectorAll('.tab-content');
    
    tabBtns.forEach(function(btn) {
        btn.addEventListener('click', function() {
            var tabId = this.getAttribute('data-tab');
            
            // Update active tab button
            tabBtns.forEach(function(b) {
                b.classList.remove('active');
            });
            this.classList.add('active');
            
            // Show corresponding tab content
            tabContents.forEach(function(content) {
                content.classList.remove('active');
                if (content.id === tabId + '-tab') {
                    content.classList.add('active');
                }
            });
        });
    });
}

// Modal Management
function initModals() {
    // Add Staff Modal
    var addModal = document.getElementById('addStaffModal');
    var editModal = document.getElementById('editStaffModal');
    
    // Close modals when clicking outside
    if (addModal) {
        addModal.addEventListener('click', function(e) {
            if (e.target === addModal) {
                this.style.display = 'none';
            }
        });
    }
    
    if (editModal) {
        editModal.addEventListener('click', function(e) {
            if (e.target === editModal) {
                this.style.display = 'none';
            }
        });
    }
    
    // Close modals with ESC key
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            closeAddStaffModal();
            closeEditStaffModal();
        }
    });
}

// Modal Functions
function openAddStaffModal() {
    var modal = document.getElementById('addStaffModal');
    if (modal) {
        modal.style.display = 'flex';
        var usernameInput = document.getElementById('newUsername');
        if (usernameInput) usernameInput.focus();
    }
}

function closeAddStaffModal() {
    var modal = document.getElementById('addStaffModal');
    if (modal) {
        modal.style.display = 'none';
        var addForm = document.getElementById('addStaffForm');
        if (addForm) addForm.reset();
    }
}

function openEditModal(userId) {
    var modal = document.getElementById('editStaffModal');
    if (modal) {
        modal.style.display = 'flex';
        
        // Populate form with user data
        populateEditForm(userId);
    }
}

function closeEditStaffModal() {
    var modal = document.getElementById('editStaffModal');
    if (modal) {
        modal.style.display = 'none';
    }
}

function populateEditForm(userId) {
    // This would typically fetch user data from the server
    // For now, we'll use the data from the team card
    var teamCard = document.querySelector('.team-card[data-user-id="' + userId + '"]');
    
    if (teamCard) {
        var username = teamCard.querySelector('.member-name').textContent;
        var email = teamCard.querySelector('.member-email').textContent;
        var roleBadge = teamCard.querySelector('.role-badge');
        var role = roleBadge ? roleBadge.textContent.trim() : 'staff';
        var phoneItem = teamCard.querySelector('.detail-item:nth-child(2) span');
        var phone = phoneItem ? phoneItem.textContent : '';
        
        document.getElementById('editUserId').value = userId;
        document.getElementById('editUsername').value = username;
        document.getElementById('editEmail').value = email;
        document.getElementById('editRole').value = role;
        document.getElementById('editPhone').value = phone;
    }
}

// Form Validation
function initFormValidation() {
    var addForm = document.getElementById('addStaffForm');
    var editForm = document.getElementById('editStaffForm');
    
    if (addForm) {
        addForm.addEventListener('submit', function(e) {
            if (!validateStaffForm(this)) {
                e.preventDefault();
                showFormErrors(this);
            }
        });
    }
    
    if (editForm) {
        editForm.addEventListener('submit', function(e) {
            if (!validateStaffForm(this)) {
                e.preventDefault();
                showFormErrors(this);
            }
        });
    }
}

function validateStaffForm(form) {
    var isValid = true;
    var errors = [];
    
    var username = form.querySelector('input[name="username"]');
    var email = form.querySelector('input[name="email"]');
    var password = form.querySelector('input[name="password"]');
    
    if (username && username.value.length < 3) {
        errors.push('Username must be at least 3 characters long');
        isValid = false;
    }
    
    if (email && !isValidEmail(email.value)) {
        errors.push('Please enter a valid email address');
        isValid = false;
    }
    
    if (password && password.value && password.value.length < 6) {
        errors.push('Password must be at least 6 characters long');
        isValid = false;
    }
    
    if (errors.length > 0) {
        showNotification(errors.join('<br>'), 'error');
    }
    
    return isValid;
}

// Search and Filter
function initSearchAndFilter() {
    var searchInput = document.createElement('input');
    searchInput.type = 'text';
    searchInput.placeholder = 'Search team members...';
    searchInput.className = 'form-input';
    searchInput.style.marginBottom = '1rem';
    searchInput.style.width = '100%';
    
    // Add search to each tab content
    var tabContents = document.querySelectorAll('.tab-content');
    tabContents.forEach(function(content) {
        if (!content.querySelector('.search-box')) {
            var searchBox = document.createElement('div');
            searchBox.className = 'search-box';
            searchBox.appendChild(searchInput.cloneNode(true));
            content.insertBefore(searchBox, content.firstChild);
        }
    });
    
    // Add search functionality
    var searchBoxes = document.querySelectorAll('.search-box input');
    searchBoxes.forEach(function(searchBox) {
        searchBox.addEventListener('input', function() {
            var searchTerm = this.value.toLowerCase();
            var tabContent = this.closest('.tab-content');
            var teamCards = tabContent.querySelectorAll('.team-card');
            
            teamCards.forEach(function(card) {
                var cardText = card.textContent.toLowerCase();
                if (cardText.includes(searchTerm)) {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });
        });
    });
}

// Delete Confirmation
function confirmDelete(userId) {
    if (confirm('Are you sure you want to delete this team member? This action cannot be undone.')) {
        deleteStaffMember(userId);
    }
}

function deleteStaffMember(userId) {
    var formData = new FormData();
    formData.append('action', 'deleteStaff');
    formData.append('userId', userId);
    
    fetch('staff-management', {
        method: 'POST',
        body: formData
    })
    .then(function(response) {
        if (response.ok) {
            showNotification('Team member deleted successfully!', 'success');
            // Refresh the page after a short delay
            setTimeout(function() {
                window.location.reload();
            }, 1500);
        } else {
            throw new Error('Failed to delete team member');
        }
    })
    .catch(function(error) {
        console.error('Error deleting team member:', error);
        showNotification('Failed to delete team member', 'error');
    });
}

// Utility Functions
function isValidEmail(email) {
    var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return emailRegex.test(email);
}

function showFormErrors(form) {
    var invalidFields = form.querySelectorAll(':invalid');
    invalidFields.forEach(function(field) {
        field.style.borderColor = '#ef4444';
    });
}

// Notification System - FIXED VERSION
function showNotification(message, type) {
    if (!type) type = 'info';
    
    var notificationContainer = document.querySelector('.notification-container');
    if (!notificationContainer) {
        notificationContainer = createNotificationContainer();
    }
    
    var notification = document.createElement('div');
    notification.className = 'notification ' + type;
    
    // Use string concatenation instead of template literals
    var icon = 'ℹ';
    if (type === 'success') icon = '✓';
    if (type === 'error') icon = '✕';
    
    var title = type.charAt(0).toUpperCase() + type.slice(1);
    
    notification.innerHTML = 
        '<div class="notification-icon">' + icon + '</div>' +
        '<div class="notification-content">' +
            '<div class="notification-title">' + title + '</div>' +
            '<div class="notification-message">' + message + '</div>' +
        '</div>' +
        '<button class="notification-close">×</button>';
    
    notificationContainer.appendChild(notification);
    
    // Show animation
    setTimeout(function() {
        notification.classList.add('show');
    }, 100);
    
    // Auto-hide
    var autoHide = setTimeout(function() {
        hideNotification(notification);
    }, 5000);
    
    // Close button
    var closeBtn = notification.querySelector('.notification-close');
    closeBtn.addEventListener('click', function() {
        clearTimeout(autoHide);
        hideNotification(notification);
    });
    
    return notification;
}

function hideNotification(notification) {
    notification.classList.remove('show');
    notification.classList.add('hide');
    
    setTimeout(function() {
        if (notification.parentNode) {
            notification.parentNode.removeChild(notification);
        }
    }, 300);
}

function createNotificationContainer() {
    var container = document.createElement('div');
    container.className = 'notification-container';
    document.body.appendChild(container);
    return container;
}

// Export for module usage
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        initTeamTabs: initTeamTabs,
        openAddStaffModal: openAddStaffModal,
        openEditModal: openEditModal,
        validateStaffForm: validateStaffForm
    };
}