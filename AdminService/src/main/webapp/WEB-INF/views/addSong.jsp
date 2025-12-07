<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Song</title>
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
        }
        .container {
            max-width: 800px;
            margin: 30px auto;
            padding: 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        h2 { color: #f44336; margin-bottom: 20px; text-align: center; }
        .form-group {
            margin-bottom: 15px;
        }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        .btn {
            width: 100%;
            padding: 12px;
            background: #f44336;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }
        .btn:hover { background: #e91e63; }
        .message { 
            padding: 10px; 
            margin-bottom: 15px; 
            border-radius: 5px; 
            text-align: center;
            display: none;
        }
        .success { background: #d4edda; color: #155724; }
        .error { background: #f8d7da; color: #721c24; }
        .back-btn {
            display: inline-block;
            padding: 10px 20px;
            background: #333;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <h2>🎵 Music Library - Add Song</h2>
    </div>
    
    <div class="container">
        <a href="/admin/dashboard" class="back-btn">← Back to Dashboard</a>
        
        <h2>📝 Add New Song</h2>
        <div id="message" class="message"></div>
        
        <form id="addSongForm">
            <div class="form-group">
                <label>Song ID *</label>
                <input type="text" name="songId" required placeholder="e.g., SONG001">
            </div>
            
            <div class="form-group">
                <label>Song Name *</label>
                <input type="text" name="songName" required>
            </div>
            
            <div class="form-group">
                <label>Music Director</label>
                <input type="text" name="musicDirector">
            </div>
            
            <div class="form-group">
                <label>Singer *</label>
                <input type="text" name="singer" required>
            </div>
            
            <div class="form-group">
                <label>Release Date</label>
                <input type="date" name="releaseDate">
            </div>
            
            <div class="form-group">
                <label>Album Name</label>
                <input type="text" name="albumName">
            </div>
            
            <div class="form-group">
                <label>Song Type *</label>
                <select name="songType" required>
                    <option value="FREE">FREE</option>
                    <option value="PREMIUM">PREMIUM</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Song Status *</label>
                <select name="songStatus" required>
                    <option value="AVAILABLE">AVAILABLE</option>
                    <option value="NOTAVAILABLE">NOT AVAILABLE</option>
                </select>
            </div>
            
            <button type="submit" class="btn">Add Song</button>
        </form>
    </div>
    
    <script>
        document.getElementById('addSongForm').addEventListener('submit', async function(e) {
            e.preventDefault();
            
            const formData = {
                songId: this.songId.value,
                songName: this.songName.value,
                musicDirector: this.musicDirector.value,
                singer: this.singer.value,
                releaseDate: this.releaseDate.value,
                albumName: this.albumName.value,
                songType: this.songType.value,
                songStatus: this.songStatus.value
            };
            
            try {
                const response = await fetch('http://localhost:8082/api/songs/add', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(formData)
                });
                
                const messageDiv = document.getElementById('message');
                
                if (response.ok) {
                    messageDiv.className = 'message success';
                    messageDiv.textContent = 'Song added successfully!';
                    messageDiv.style.display = 'block';
                    
                    this.reset();
                    
                    setTimeout(() => {
                        messageDiv.style.display = 'none';
                    }, 3000);
                } else {
                    const error = await response.text();
                    messageDiv.className = 'message error';
                    messageDiv.textContent = error;
                    messageDiv.style.display = 'block';
                }
            } catch (error) {
                const messageDiv = document.getElementById('message');
                messageDiv.className = 'message error';
                messageDiv.textContent = 'Error: ' + error.message;
                messageDiv.style.display = 'block';
            }
        });
    </script>
</body>
</html>