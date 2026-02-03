<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration - Chatbot System</title>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
            padding-top: 80px;
        }

        .content-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: calc(100vh - 80px);
            padding: 40px 20px;
        }

        /* Animated background elements */
        .bg-shape {
            position: absolute;
            border-radius: 50%;
            filter: blur(60px);
            opacity: 0.2;
            animation: float 8s ease-in-out infinite;
        }

        .shape1 {
            width: 300px;
            height: 300px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            top: -100px;
            left: -100px;
            animation-delay: 0s;
        }

        .shape2 {
            width: 250px;
            height: 250px;
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            bottom: -80px;
            right: -80px;
            animation-delay: 2s;
        }

        .shape3 {
            width: 200px;
            height: 200px;
            background: linear-gradient(135deg, #43e97b, #38f9d7);
            top: 50%;
            right: 10%;
            animation-delay: 4s;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) scale(1); }
            50% { transform: translateY(-30px) scale(1.1); }
        }

        .register-container {
            width: 100%;
            max-width: 520px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.12);
            padding: 48px 40px;
            position: relative;
            z-index: 10;
            border: 1px solid rgba(0, 0, 0, 0.06);
            animation: slideUp 0.6s ease-out;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .logo-section {
            text-align: center;
            margin-bottom: 40px;
        }

        .logo-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: 18px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
            box-shadow: 0 8px 24px rgba(102, 126, 234, 0.25);
        }

        .logo-icon i {
            font-size: 40px;
            color: white;
        }

        .register-title {
            font-size: 2rem;
            font-weight: 800;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .register-subtitle {
            color: #64748b;
            font-size: 1rem;
            font-weight: 500;
        }

        .form-group {
            margin-bottom: 24px;
        }

        .form-label {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 10px;
            font-size: 0.95rem;
        }

        .form-label i {
            font-size: 16px;
            color: #667eea;
        }

        .input-wrapper {
            position: relative;
        }

        .form-control {
            width: 100%;
            padding: 16px 20px;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 500;
            transition: all 0.3s;
            background: #f8fafc;
            color: #334155;
        }

        .form-control::placeholder {
            color: #94a3b8;
            font-weight: 400;
        }

        .form-control:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .form-control.is-invalid {
            border-color: #ef4444;
            background: #fef2f2;
        }

        .form-control.is-invalid:focus {
            box-shadow: 0 0 0 4px rgba(239, 68, 68, 0.1);
        }

        .form-control.is-valid {
            border-color: #10b981;
            background: #f0fdf4;
        }

        .input-icon {
            display: none;
        }

        .password-toggle {
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #94a3b8;
            font-size: 18px;
            cursor: pointer;
            transition: all 0.3s;
            padding: 4px;
            z-index: 5;
        }

        .password-toggle:hover {
            color: #667eea;
        }

        .invalid-feedback {
            display: none;
            color: #ef4444;
            font-size: 0.85rem;
            margin-top: 8px;
            margin-left: 4px;
            font-weight: 600;
        }

        .form-control.is-invalid ~ .invalid-feedback {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .invalid-feedback::before {
            content: '\f06a';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
        }

        .valid-feedback {
            display: none;
            color: #10b981;
            font-size: 0.85rem;
            margin-top: 8px;
            margin-left: 4px;
            font-weight: 600;
        }

        .form-control.is-valid ~ .valid-feedback {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .valid-feedback::before {
            content: '\f058';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
        }

        .password-strength {
            margin-top: 8px;
            height: 4px;
            background: #e2e8f0;
            border-radius: 2px;
            overflow: hidden;
            display: none;
        }

        .password-strength.active {
            display: block;
        }

        .password-strength-bar {
            height: 100%;
            width: 0;
            transition: all 0.3s;
            border-radius: 2px;
        }

        .strength-weak { width: 33%; background: #ef4444; }
        .strength-medium { width: 66%; background: #f59e0b; }
        .strength-strong { width: 100%; background: #10b981; }

        .btn-register {
            width: 100%;
            padding: 16px;
            border: none;
            border-radius: 12px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            font-weight: 700;
            font-size: 1.05rem;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            margin-top: 30px;
        }

        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 25px rgba(102, 126, 234, 0.4);
        }

        .btn-register:active {
            transform: translateY(0);
        }

        .divider {
            display: flex;
            align-items: center;
            gap: 16px;
            margin: 30px 0;
            color: #94a3b8;
            font-size: 0.9rem;
            font-weight: 600;
        }

        .divider::before,
        .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: #e2e8f0;
        }

        .login-link {
            text-align: center;
            padding: 20px;
            background: #f8fafc;
            border-radius: 12px;
            border: 2px solid #e2e8f0;
        }

        .login-link p {
            color: #64748b;
            font-size: 0.95rem;
            margin: 0;
        }

        .login-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 700;
            transition: all 0.3s;
            margin-left: 4px;
        }

        .login-link a:hover {
            color: #764ba2;
            text-decoration: underline;
        }

        @media (max-width: 576px) {
            .register-container {
                padding: 36px 28px;
            }

            .logo-icon {
                width: 70px;
                height: 70px;
            }

            .logo-icon i {
                font-size: 35px;
            }

            .register-title {
                font-size: 1.6rem;
            }

            .form-control {
                padding: 14px 18px;
            }
        }
    </style>
</head>
<body>

<!-- Animated background shapes -->
<div class="bg-shape shape1"></div>
<div class="bg-shape shape2"></div>
<div class="bg-shape shape3"></div>

<%@ include file="navbar.jsp" %>

<div class="content-wrapper">
    <div class="register-container">

        <div class="logo-section">
            <div class="logo-icon">
                <i class="fas fa-user-plus"></i>
            </div>
            <h1 class="register-title">Create Account</h1>
            <p class="register-subtitle">Join us today and get started</p>
        </div>

        <form id="regForm" action="regiinsert" method="post" novalidate>
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-user"></i>
                    Full Name
                </label>
                <div class="input-wrapper">
                    <input
                            type="text"
                            name="name"
                            class="form-control"
                            placeholder="Enter your full name"
                            required
                    />
                    <i class="fas fa-user input-icon"></i>
                </div>
                <div class="invalid-feedback">
                    Name must be at least 3 letters, only alphabets allowed.
                </div>
                <div class="valid-feedback">Looks good!</div>
            </div>

            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-envelope"></i>
                    Email Address
                </label>
                <div class="input-wrapper">
                    <input
                            type="email"
                            name="email"
                            class="form-control"
                            placeholder="Enter your email"
                            required
                    />
                    <i class="fas fa-envelope input-icon"></i>
                </div>
                <div class="invalid-feedback">Enter a valid email address.</div>
                <div class="valid-feedback">Email is valid!</div>
            </div>

            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-phone"></i>
                    Phone Number
                </label>
                <div class="input-wrapper">
                    <input
                            type="tel"
                            name="mob"
                            class="form-control"
                            placeholder="Enter your phone number"
                            required
                    />
                    <i class="fas fa-phone input-icon"></i>
                </div>
                <div class="invalid-feedback">Enter a valid 10-digit phone number.</div>
                <div class="valid-feedback">Phone number is valid!</div>
            </div>

            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-lock"></i>
                    Password
                </label>
                <div class="input-wrapper">
                    <input
                            type="password"
                            name="password1"
                            id="password1"
                            class="form-control"
                            placeholder="Enter password"
                            required
                    />
                    <i class="fas fa-lock input-icon"></i>
                    <button type="button" class="password-toggle" onclick="togglePassword('password1', 'toggleIcon1')">
                        <i class="fas fa-eye" id="toggleIcon1"></i>
                    </button>
                </div>
                <div class="password-strength" id="passwordStrength">
                    <div class="password-strength-bar" id="strengthBar"></div>
                </div>
                <div class="invalid-feedback">
                    Password must be 6+ chars with uppercase, lowercase, number &amp; special char.
                </div>
                <div class="valid-feedback">Strong password!</div>
            </div>

            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-lock"></i>
                    Confirm Password
                </label>
                <div class="input-wrapper">
                    <input
                            type="password"
                            name="password2"
                            id="password2"
                            class="form-control"
                            placeholder="Re-enter password"
                            required
                    />
                    <i class="fas fa-lock input-icon"></i>
                    <button type="button" class="password-toggle" onclick="togglePassword('password2', 'toggleIcon2')">
                        <i class="fas fa-eye" id="toggleIcon2"></i>
                    </button>
                </div>
                <div class="invalid-feedback">Passwords do not match.</div>
                <div class="valid-feedback">Passwords match!</div>
            </div>

            <button type="submit" class="btn-register">
                <i class="fas fa-user-plus"></i>
                Create Account
            </button>
        </form>

        <div class="divider">OR</div>

        <div class="login-link">
            <p>
                Already have an account?
                <a href="login.jsp">Login Here</a>
            </p>
        </div>

    </div>

    <script>
        function togglePassword(inputId, iconId) {
            const passwordInput = document.getElementById(inputId);
            const toggleIcon = document.getElementById(iconId);

            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                toggleIcon.classList.remove('fa-eye');
                toggleIcon.classList.add('fa-eye-slash');
            } else {
                passwordInput.type = 'password';
                toggleIcon.classList.remove('fa-eye-slash');
                toggleIcon.classList.add('fa-eye');
            }
        }

        // Password strength indicator
        document.getElementById('password1').addEventListener('input', function() {
            const password = this.value;
            const strengthBar = document.getElementById('strengthBar');
            const strengthContainer = document.getElementById('passwordStrength');

            if (password.length > 0) {
                strengthContainer.classList.add('active');

                let strength = 0;
                if (password.length >= 6) strength++;
                if (/[a-z]/.test(password) && /[A-Z]/.test(password)) strength++;
                if (/\d/.test(password)) strength++;
                if (/[@$!%*?&]/.test(password)) strength++;

                strengthBar.className = 'password-strength-bar';
                if (strength <= 2) {
                    strengthBar.classList.add('strength-weak');
                } else if (strength === 3) {
                    strengthBar.classList.add('strength-medium');
                } else {
                    strengthBar.classList.add('strength-strong');
                }
            } else {
                strengthContainer.classList.remove('active');
            }
        });

        // Real-time validation
        const form = document.getElementById('regForm');
        const nameInput = form.name;
        const emailInput = form.email;
        const mobInput = form.mob;
        const password1Input = form.password1;
        const password2Input = form.password2;

        // Name validation
        nameInput.addEventListener('blur', function() {
            const nameRegex = /^[A-Za-z\s]{3,}$/;
            if (nameRegex.test(this.value)) {
                this.classList.remove('is-invalid');
                this.classList.add('is-valid');
            } else if (this.value) {
                this.classList.remove('is-valid');
                this.classList.add('is-invalid');
            }
        });

        // Email validation
        emailInput.addEventListener('blur', function() {
            if (this.checkValidity() && this.value) {
                this.classList.remove('is-invalid');
                this.classList.add('is-valid');
            } else if (this.value) {
                this.classList.remove('is-valid');
                this.classList.add('is-invalid');
            }
        });

        // Phone validation
        mobInput.addEventListener('blur', function() {
            const phoneRegex = /^[0-9]{10}$/;
            if (phoneRegex.test(this.value)) {
                this.classList.remove('is-invalid');
                this.classList.add('is-valid');
            } else if (this.value) {
                this.classList.remove('is-valid');
                this.classList.add('is-invalid');
            }
        });

        // Password validation
        password1Input.addEventListener('blur', function() {
            const passRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{6,}$/;
            if (passRegex.test(this.value)) {
                this.classList.remove('is-invalid');
                this.classList.add('is-valid');
            } else if (this.value) {
                this.classList.remove('is-valid');
                this.classList.add('is-invalid');
            }
        });

        // Confirm password validation
        password2Input.addEventListener('blur', function() {
            if (this.value === password1Input.value && this.value) {
                this.classList.remove('is-invalid');
                this.classList.add('is-valid');
            } else if (this.value) {
                this.classList.remove('is-valid');
                this.classList.add('is-invalid');
            }
        });

        // Form submission validation
        form.addEventListener('submit', function (event) {
            let valid = true;

            const name = this.name;
            const email = this.email;
            const mob = this.mob;
            const password1 = this.password1;
            const password2 = this.password2;

            // Name validation
            const nameRegex = /^[A-Za-z\s]{3,}$/;
            if (!nameRegex.test(name.value)) {
                name.classList.add('is-invalid');
                name.classList.remove('is-valid');
                valid = false;
            } else {
                name.classList.remove('is-invalid');
                name.classList.add('is-valid');
            }

            // Email validation
            if (!email.checkValidity()) {
                email.classList.add('is-invalid');
                email.classList.remove('is-valid');
                valid = false;
            } else {
                email.classList.remove('is-invalid');
                email.classList.add('is-valid');
            }

            // Phone validation
            const phoneRegex = /^[0-9]{10}$/;
            if (!phoneRegex.test(mob.value)) {
                mob.classList.add('is-invalid');
                mob.classList.remove('is-valid');
                valid = false;
            } else {
                mob.classList.remove('is-invalid');
                mob.classList.add('is-valid');
            }

            // Password validation
            const passRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{6,}$/;
            if (!passRegex.test(password1.value)) {
                password1.classList.add('is-invalid');
                password1.classList.remove('is-valid');
                valid = false;
            } else {
                password1.classList.remove('is-invalid');
                password1.classList.add('is-valid');
            }

            // Confirm Password
            if (password1.value !== password2.value || password2.value === '') {
                password2.classList.add('is-invalid');
                password2.classList.remove('is-valid');
                valid = false;
            } else {
                password2.classList.remove('is-invalid');
                password2.classList.add('is-valid');
            }

            if (!valid) {
                event.preventDefault();
                event.stopPropagation();
            }
        });

        // Add animation to input focus
        const inputs = document.querySelectorAll('.form-control');
        inputs.forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'scale(1.01)';
            });

            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'scale(1)';
            });
        });
    </script>

</body>
</html>