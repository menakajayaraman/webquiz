document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('quizLoginForm');
    const phone = document.getElementById('phoneNumber');
    const successMessage = document.getElementById('formSuccess');

    phone.addEventListener('input', () => {
        phone.value = phone.value.replace(/\D/g, '').slice(0, 10);
        phone.setCustomValidity(phone.value.length === 0 || phone.value.length === 10 ? '' : 'Invalid phone number');
    });

    form.addEventListener('submit', (event) => {
        event.preventDefault();
        successMessage.textContent = '';
        phone.setCustomValidity(phone.value.length === 10 ? '' : 'Invalid phone number');

        if (!form.checkValidity()) {
            form.classList.add('was-validated');
            return;
        }

        form.classList.remove('was-validated');
        successMessage.innerHTML = '<i class="bi bi-check-circle-fill me-1"></i> Details verified. Your quiz is ready to begin!';
    });
});
