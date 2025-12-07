<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View All Songs</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        .navbar {
            background: rgba(255, 255, 255, 0.95);
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .navbar h2 {
            color: #667eea;
            font-size: 24px;
        }
        .back-btn {
            padding: 10px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            transition: all 0.3s ease;
        }
        .back-btn:hover {
            background: #764ba2;
            transform: translateY(-2px);
        }
        .container {
            max-width: 1400px;
            margin: 30px auto;
            padding: 20px;
        }
        .header-section {
            background: white;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        h1 { 
            color: #667eea;
            font-size: 32px;
        }
        .stats {
            display: flex;
            gap: 20px;
        }
        .stat-box {
            padding: 15px 25px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 10px;
            text-align: center;
        }
        .stat-box .number {
            font-size: 28px;
            font-weight: 700;
        }
        .stat-box .label {
            font-size: 12px;
            opacity: 0.9;
        }
        .filter-section {
            background: white;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .filter-buttons {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }
        .filter-btn {
            padding: 10px 20px;
            border: 2px solid #667eea;
            background: white;
            color: #667eea;
            border-radius: 25px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        .filter-btn:hover {
            background: #667eea;
            color: white;
            transform: translateY(-2px);
        }
        .filter-btn.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-color: #764ba2;
        }
        .search-box {
            margin-top: 15px;
        }
        .search-box input {
            width: 100%;
            padding: 12px 20px;
            border: 2px solid #e0e0e0;
            border-radius: 25px;
            font-size: 15px;
            transition: all 0.3s ease;
        }
        .search-box input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        .songs-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        .song-card {
            background: white;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            cursor: pointer;
        }
        .song-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }
        .song-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
            margin-bottom: 15px;
        }
        .song-title {
            font-size: 20px;
            font-weight: 700;
            color: #333;
            margin-bottom: 5px;
        }
        .song-artist {
            font-size: 14px;
            color: #666;
        }
        .song-details {
            margin-top: 15px;
            padding-top: 15px;
            border-top: 1px solid #e0e0e0;
        }
        .detail-row {
            display: flex;
            justify-content: space-between;
            padding: 5px 0;
            font-size: 13px;
        }
        .detail-label {
            color: #999;
        }
        .detail-value {
            color: #333;
            font-weight: 600;
        }
        .badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
        }
        .badge-free {
            background: #4caf50;
            color: white;
        }
        .badge-premium {
            background: #ff9800;
            color: white;
        }
        .badge-available {
            background: #2196f3;
            color: white;
        }
        .badge-not-available {
            background: #f44336;
            color: white;
        }
        .loading {
            text-align: center;
            padding: 60px;
            color: white;
            font-size: 20px;
        }
        .no-songs {
            background: white;
            padding: 60px;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        .no-songs h3 {
            color: #999;
            font-size: 24px;
        }
        .error-message {
            background: #f44336;
            color: white;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            text-align: center;
        }
        .music-icon {
            font-size: 40px;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <div class="navbar">
        <h2>🎵 Music Library - All Songs</h2>
        <a href="http://localhost:8082/admin/dashboard" class="back-btn">← Back to Dashboard</a>
    </div>
    
    <div class="container">
        <div class="header-section">
            <h1>Discover Music</h1>
            <div class="stats">
                <div class="stat-box">
                    <div class="number" id="totalSongs">0</div>
                    <div class="label">Total Songs</div>
                </div>
                <div class="stat-box">
                    <div class="number" id="freeSongs">0</div>
                    <div class="label">Free Songs</div>
                </div>
            </div>
        </div>
        
        <div class="filter-section">
            <div class="filter-buttons">
                <button class="filter-btn active" onclick="filterSongs('all')">🎵 All Songs</button>
                <button class="filter-btn" onclick="filterSongs('available')">✅ Available</button>
                <button class="filter-btn" onclick="filterSongs('free')">🆓 Free Only</button>
                <button class="filter-btn" onclick="filterSongs('premium')">⭐ Premium</button>
            </div>
            <div class="search-box">
                <input type="text" id="searchInput" placeholder="🔍 Search by song name, artist, album, or music director...">
            </div>
        </div>
        
        <div id="errorMessage" class="error-message" style="display: none;"></div>
        
        <div id="songsList" class="loading">Loading songs...</div>
    </div>
    
    <script>
        let allSongs = [];
        let currentFilter = 'all';
        
        window.onload = () => loadSongs();
        
        document.getElementById('searchInput').addEventListener('input', function(e) {
            const searchTerm = e.target.value.toLowerCase();
            const filtered = allSongs.filter(song => {
                return (
                    song.songName?.toLowerCase().includes(searchTerm) ||
                    song.singer?.toLowerCase().includes(searchTerm) ||
                    song.albumName?.toLowerCase().includes(searchTerm) ||
                    song.musicDirector?.toLowerCase().includes(searchTerm)
                );
            });
            displaySongs(filtered);
        });
        
        async function loadSongs() {
            try {
                const response = await fetch('http://localhost:8082/api/songs/all');
                
                if (!response.ok) {
                    throw new Error('Failed to fetch songs');
                }
                
                allSongs = await response.json();
                displaySongs(allSongs);
                updateStats();
                
            } catch (error) {
                console.error('Error loading songs:', error);
                document.getElementById('errorMessage').textContent = 'Error loading songs: ' + error.message;
                document.getElementById('errorMessage').style.display = 'block';
                document.getElementById('songsList').innerHTML = '<div class="no-songs"><h3>Failed to load songs</h3></div>';
            }
        }
        
        function updateStats() {
            document.getElementById('totalSongs').textContent = allSongs.length;
            const free = allSongs.filter(s => s.songType === 'FREE').length;
            document.getElementById('freeSongs').textContent = free;
        }
        
        function filterSongs(type) {
            currentFilter = type;
            
            // Update active button
            document.querySelectorAll('.filter-btn').forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');
            
            let filtered = allSongs;
            
            if (type === 'available') {
                filtered = allSongs.filter(s => s.songStatus === 'AVAILABLE');
            } else if (type === 'free') {
                filtered = allSongs.filter(s => s.songType === 'FREE' && s.songStatus === 'AVAILABLE');
            } else if (type === 'premium') {
                filtered = allSongs.filter(s => s.songType === 'PREMIUM');
            }
            
            displaySongs(filtered);
        }
        
        function displaySongs(songs) {
            const container = document.getElementById('songsList');
            
            if (songs.length === 0) {
                container.innerHTML = '<div class="no-songs"><div class="music-icon">🎵</div><h3>No songs found</h3></div>';
                return;
            }
            
            container.className = 'songs-grid';
            container.innerHTML = songs.map(song => {
                const releaseDate = song.releaseDate ? new Date(song.releaseDate).toLocaleDateString() : 'N/A';
                
                return '<div class="song-card">' +
                    '<div class="song-header">' +
                        '<div>' +
                            '<div class="song-title">' + song.songName + '</div>' +
                            '<div class="song-artist">🎤 ' + (song.singer || 'Unknown Artist') + '</div>' +
                        '</div>' +
                        '<span class="badge badge-' + song.songType.toLowerCase() + '">' + song.songType + '</span>' +
                    '</div>' +
                    '<div class="song-details">' +
                        '<div class="detail-row">' +
                            '<span class="detail-label">Album:</span>' +
                            '<span class="detail-value">' + (song.albumName || '-') + '</span>' +
                        '</div>' +
                        '<div class="detail-row">' +
                            '<span class="detail-label">Music Director:</span>' +
                            '<span class="detail-value">' + (song.musicDirector || '-') + '</span>' +
                        '</div>' +
                        '<div class="detail-row">' +
                            '<span class="detail-label">Release Date:</span>' +
                            '<span class="detail-value">' + releaseDate + '</span>' +
                        '</div>' +
                        '<div class="detail-row">' +
                            '<span class="detail-label">Status:</span>' +
                            '<span class="badge badge-' + (song.songStatus === 'AVAILABLE' ? 'available' : 'not-available') + '">' + 
                                song.songStatus +
                            '</span>' +
                        '</div>' +
                    '</div>' +
                '</div>';
            }).join('');
        }
    </script>
</body>
</html>