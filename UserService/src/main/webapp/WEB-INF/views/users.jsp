<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View All Users</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            margin: 0;
            padding: 20px;
            background: #f5f5f5;
        }
        .container {
            max-width: 1400px;
            margin: 0 auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 { color: #f44336; }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #f44336;
            color: white;
        }
        tr:hover {
            background: #f5f5f5;
        }
        .back-btn {
            display: inline-block;
            padding: 10px 20px;
            background: #333;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .loading {
            text-align: center;
            padding: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <a href="http://localhost:8082/admin/dashboard" class="back-btn">Back to Dashboard</a>
        
        <h1>All Registered Users</h1>
        
        <div>Total Users: <span id="totalUsers">0</span></div>
        
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Username</th>
                    <th>Email</th>
                    <th>Mobile</th>
                    <th>City</th>
                    <th>Country</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody id="usersList">
                <tr>
                    <td colspan="8" class="loading">Loading...</td>
                </tr>
            </tbody>
        </table>
    </div>
    
    <script>
        loadUsers();
        
        async function loadUsers() {
            try {
                const response = await fetch('http://localhost:8081/api/users/all');
                const users = await response.json();
                
                document.getElementById('totalUsers').textContent = users.length;
                
                const tbody = document.getElementById('usersList');
                
                if (users.length === 0) {
                    tbody.innerHTML = '<tr><td colspan="8">No users found</td></tr>';
                    return;
                }
                
                tbody.innerHTML = users.map(user => {
                    return '<tr>' +
                        '<td>' + user.userId + '</td>' +
                        '<td>' + user.firstName + ' ' + user.lastName + '</td>' +
                        '<td>' + user.userName + '</td>' +
                        '<td>' + user.email + '</td>' +
                        '<td>' + (user.mobile || '-') + '</td>' +
                        '<td>' + (user.city || '-') + '</td>' +
                        '<td>' + (user.country || '-') + '</td>' +
                        '<td>' + (user.status || 'ACTIVE') + '</td>' +
                    '</tr>';
                }).join('');
                
            } catch (error) {
                console.error('Error:', error);
                document.getElementById('usersList').innerHTML = 
                    '<tr><td colspan="8">Error loading users: ' + error.message + '</td></tr>';
            }
        }
    </script>
</body>
</html>