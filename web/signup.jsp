<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Signup</title>
    <!-- Import Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        /* General Reset */
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background-image: url('images/waterpark-background.png'); /* Replace with the actual path */
            background-size: cover;
            background-position: center;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #333;
        }

        /* Signup Form Container */
        .signup-container {
            background: rgba(255, 255, 255, 0.9); /* Semi-transparent white */
            padding: 30px 40px;
            border-radius: 12px;
            width: 400px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            text-align: center;
        }

        /* Title */
        .signup-container h2 {
            font-family: 'Georgia', serif;
            font-size: 2rem;
            font-weight: 600;
            color: #007BFF;
            margin-bottom: 20px;
        }

        /* Input Fields */
        .signup-container input[type="text"],
        .signup-container input[type="email"],
        .signup-container input[type="password"] {
            width: 90%;
            padding: 12px 15px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 1rem;
            transition: border 0.3s ease;
        }

        .signup-container input[type="text"]:focus,
        .signup-container input[type="email"]:focus,
        .signup-container input[type="password"]:focus {
            border-color: #007BFF;
            outline: none;
        }

        /* Button */
        .signup-container button {
            width: 100%;
            padding: 12px 15px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .signup-container button:hover {
            background-color: #0056b3;
            transform: translateY(-2px);
        }

        /* Additional Links */
        .signup-container .links {
            margin-top: 15px;
            font-size: 0.9rem;
        }

        .signup-container .links a {
            color: #007BFF;
            text-decoration: none;
            font-weight: 500;
        }

        .signup-container .links a:hover {
            text-decoration: underline;
        }

        /* Responsive Design */
        @media (max-width: 480px) {
            .signup-container {
                width: 90%;
                padding: 20px;
            }

            .signup-container h2 {
                font-size: 1.5rem;
            }
        }
    </style>
   <body>
    <div class="signup-container">
        <h2>Sign Up</h2>
        <form action="UserServlet" method="post">
            <input type="hidden" name="action" value="signup">
            <input type="text" name="fullname" placeholder="Full Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Register</button>
        </form>
        <div class="links">
            <p>Already have an account? <a href="login.jsp">Log in</a></p>
        </div>
    </div>

    <script>
        // SweetAlert2 success message
        const urlParams = new URLSearchParams(window.location.search);
        const successMessage = urlParams.get('successMessage');

        if (successMessage) {
            Swal.fire({
                title: 'Success!',
                text: successMessage,
                icon: 'success',
                confirmButtonColor: '#007BFF',
            }).then(() => {
                window.location.href = 'login.jsp';
            });
        }
    </script>
</body>
</html>