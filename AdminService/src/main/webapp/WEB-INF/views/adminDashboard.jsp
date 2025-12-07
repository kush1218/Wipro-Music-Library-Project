<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { 
            font-family: Arial, sans-serif; 
            background: #f5f5f5;
        }
        .navbar {
            background: #f44336;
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
        h2 { color: #f44336; margin-bottom: 20px; }
        .btn {
            display: inline-block;
            padding: 10px 20px;
            background: #f44336;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            margin: 5px;
        }
        .btn:hover { background: #e91e63; }
        .logout-btn {
            background: #333;
        }
        .admin-info {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .menu-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-top: 30px;
        }
        .card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
        }
        .card h3 { color: #f44336; margin-bottom: 15px; }
    </style>
</head>
<body>
    <div class="navbar">
        <div>
            <h2>🎵 Music Library - Admin Dashboard</h2>
        </div>
        <div>
            <button class="btn logout-btn" onclick="logout()">Logout</button>
        </div>
    </div>
    
    <div class="container">
        <div class="admin-info">
            <h3>Welcome, Admin <span id="adminName"></span>!</h3>
            <p>Email: <span id="adminEmail"></span></p>
        </div>
        
        <div class="menu-cards">
            <div class="card">
                <h3>📝 Add Song</h3>
                <p>Add new songs to the library</p>
                <br>
                <a href="/admin/add-song" class="btn">Go to Add Song</a>
            </div>
            
            <div class="card">
                <h3>🎵 View All Songs</h3>
                <p>See all songs in the library</p>
                <br>
                <a href="/admin/songs" class="btn">View Songs</a>
            </div>
            
            <div class="card">
                <h3>👥 View Users</h3>
                <p>Manage registered users</p>
                <br>
                <a href="http://localhost:8081/users" class="btn">View Users</a>
            </div>
        </div>
    </div>
    
    <script>
        const admin = JSON.parse(localStorage.getItem('admin'));
        
        if (!admin) {
            window.location.href = '/admin/login';
        } else {
            document.getElementById('adminName').textContent = admin.adminName;
            document.getElementById('adminEmail').textContent = admin.email;
        }
        
        function logout() {
            localStorage.removeItem('admin');
            window.location.href = '/admin/login';
        }
    </script>
</body>
</html>