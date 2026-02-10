<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Login</title>
    <!-- Import Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <style>
        /* General Reset */
        body {
            margin: 0;
            font-family: 'Roboto', sans-serif;
            background-image: url('images/waterpark-background.png'); /* Replace with the actual image path */
            background-size: cover;
            background-position: center;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        /* Login Container */
        .login-container {
            background: rgba(255, 255, 255, 0.85); /* Semi-transparent background */
            border-radius: 10px;
            padding: 30px 40px;
            width: 400px;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
        }

        /* Title */
        .login-container h2 {
            font-family: 'Georgia', serif;
            font-size: 2rem;
            font-weight: 700;
            color: #007BFF;
            margin-bottom: 20px;
        }

        /* Input Fields */
        .login-container input[type="email"], 
        .login-container input[type="password"] {
            width: 90%;
            padding: 12px 15px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
        }

        /* Button */
        .login-container button {
            width: 100%;
            padding: 12px 15px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 1rem;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .login-container button:hover {
            background-color: #0056b3;
        }

        /* Additional Links */
        .login-container .links {
            margin-top: 15px;
            font-size: 0.9rem;
        }

        .login-container .links a {
            color: #007BFF;
            text-decoration: none;
            font-weight: 500;
        }

        .login-container .links a:hover {
            text-decoration: underline;
        }

        /* Responsive Design */
        @media (max-width: 480px) {
            .login-container {
                width: 90%;
                padding: 20px;
            }

            .login-container h2 {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h2>Login</h2>
        <form action="UserServlet" method="post">
            <input type="hidden" name="action" value="login">
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Login</button>
        </form>
        <div class="links">
            <a href="signup.jsp">Don't have an account?</a>
        </div>
    </div>
</body>
</html>
