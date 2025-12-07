<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: Arial, sans-serif;
            background: #f5f5f5;
        }
        .navbar {
            background: #667eea;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 20px;
        }
        h2 { color: #667eea; margin-bottom: 20px; }
        .btn {
            padding: 10px 20px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            margin: 10px;
        }
        .btn:hover { background: #764ba2; }
        .logout-btn {
            background: #f44336;
        }
        .user-info {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div>
            <h2>🎵 Music Library - User Dashboard</h2>
        </div>
        <div>
            <button class="btn logout-btn" onclick="logout()">Logout</button>
        </div>
    </div>

    <div class="container">
        <div class="user-info">
            <h3>Welcome, <span id="userName"></span>!</h3>
            <p>Email: <span id="userEmail"></span></p>
        </div>

        <a href="http://localhost:8082/admin/songs" class="btn">📀 View All Songs</a>
        <a href="http://localhost:8081/playlists" class="btn">🎵 My Playlists</a>
    </div>

    <script>
        const user = JSON.parse(localStorage.getItem('user'));

        if (!user) {
            window.location.href = 'http://localhost:8081/login';
        } else {
            document.getElementById('userName').textContent = user.firstName + ' ' + user.lastName;
            document.getElementById('userEmail').textContent = user.email;
        }

        function logout() {
            localStorage.removeItem('user');
            window.location.href = 'http://localhost:8081/';
        }
    </script>
</body>
</html>