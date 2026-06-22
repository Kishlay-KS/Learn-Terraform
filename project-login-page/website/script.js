document.getElementById('loginForm').addEventListener('submit', function(e) {
    e.preventDefault();
    const user = document.getElementById('username').value;
    document.getElementById('statusMessage').textContent = `Hello, ${user}! This is a local simulation.`;
});