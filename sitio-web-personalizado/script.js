// Smooth scrolling for navigation links
document.addEventListener('DOMContentLoaded', function() {
    const navLinks = document.querySelectorAll('.nav-links a');
    
    navLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            
            const targetId = this.getAttribute('href');
            const targetSection = document.querySelector(targetId);
            
            if (targetSection) {
                const offsetTop = targetSection.offsetTop - 80; // Account for fixed header
                
                window.scrollTo({
                    top: offsetTop,
                    behavior: 'smooth'
                });
            }
        });
    });
    
    // Load Docker information
    loadDockerInfo();
    
    // Update timestamp every second
    setInterval(updateTimestamp, 1000);
    
    // Add scroll effect to header
    handleHeaderScroll();
});

function loadDockerInfo() {
    // Simulate container information
    // In a real container, these could come from environment variables or API calls
    const containerInfo = {
        containerId: generateContainerId(),
        hostname: window.location.hostname || 'localhost',
        timestamp: new Date().toISOString()
    };
    
    document.getElementById('container-id').textContent = containerInfo.containerId;
    document.getElementById('hostname').textContent = containerInfo.hostname;
    document.getElementById('timestamp').textContent = formatTimestamp(containerInfo.timestamp);
}

function generateContainerId() {
    // Generate a fake container ID for demonstration
    const chars = 'abcdef0123456789';
    let containerId = '';
    for (let i = 0; i < 12; i++) {
        containerId += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return containerId;
}

function updateTimestamp() {
    const now = new Date();
    document.getElementById('timestamp').textContent = formatTimestamp(now.toISOString());
}

function formatTimestamp(timestamp) {
    const date = new Date(timestamp);
    return date.toLocaleString('es-ES', {
        year: 'numeric',
        month: '2-digit',
        day: '2-digit',
        hour: '2-digit',
        minute: '2-digit',
        second: '2-digit',
        timeZone: 'UTC'
    }) + ' UTC';
}

function handleHeaderScroll() {
    const header = document.querySelector('header');
    
    window.addEventListener('scroll', function() {
        if (window.scrollY > 50) {
            header.style.backgroundColor = 'rgba(102, 126, 234, 0.95)';
            header.style.backdropFilter = 'blur(10px)';
        } else {
            header.style.backgroundColor = '';
            header.style.backdropFilter = '';
        }
    });
}

// Add animation to cards when they come into view
function observeElements() {
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
            }
        });
    });

    const cards = document.querySelectorAll('.card');
    cards.forEach(card => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(30px)';
        card.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
        observer.observe(card);
    });
}

// Initialize animations when page loads
window.addEventListener('load', observeElements);

// Easter egg: Console message
console.log(`
🐳 ¡Hola desde el contenedor Docker!
   
   Este sitio web está ejecutándose en Docker
   Container ID: ${generateContainerId()}
   Timestamp: ${new Date().toISOString()}
   
   ¡Gracias por explorar este proyecto!
`);

// Add some interactivity to the stats
document.addEventListener('DOMContentLoaded', function() {
    const stats = document.querySelectorAll('.stat');
    
    stats.forEach((stat, index) => {
        stat.addEventListener('mouseenter', function() {
            this.style.transform = 'scale(1.1) rotate(5deg)';
            this.style.transition = 'transform 0.3s ease';
        });
        
        stat.addEventListener('mouseleave', function() {
            this.style.transform = 'scale(1) rotate(0deg)';
        });
    });
});

// Simple contact form simulation (if added later)
function submitContactForm() {
    alert('¡Gracias por tu interés! Este es solo un ejemplo de Docker.');
}
