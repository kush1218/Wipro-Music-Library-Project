<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Playlist Player - Music Library</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #0f2027 0%, #203a43 50%, #2c5364 100%);
            min-height: 100vh;
            color: white;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .header {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            padding: 20px 30px;
            border-radius: 15px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .playlist-title {
            font-size: 32px;
            font-weight: 700;
        }
        
        .playlist-description {
            font-size: 14px;
            opacity: 0.8;
            margin-top: 5px;
        }
        
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .btn-back {
            background: rgba(255,255,255,0.2);
            color: white;
        }
        
        .btn-back:hover {
            background: rgba(255,255,255,0.3);
        }
        
        .btn-primary {
            background: #667eea;
            color: white;
        }
        
        .btn-primary:hover {
            background: #764ba2;
            transform: translateY(-2px);
        }
        
        .main-content {
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 30px;
        }
        
        /* Music Player Section */
        .player-section {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 30px;
        }
        
        .now-playing {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .album-art {
            width: 250px;
            height: 250px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 20px;
            margin: 0 auto 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 100px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.3);
        }
        
        .song-title {
            font-size: 28px;
            font-weight: 700;
            margin-bottom: 8px;
        }
        
        .song-artist {
            font-size: 16px;
            opacity: 0.7;
        }
        
        .player-controls {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 20px;
            margin-top: 30px;
        }
        
        .control-btn {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            border: none;
            background: rgba(255,255,255,0.2);
            color: white;
            font-size: 24px;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .control-btn:hover {
            background: rgba(255,255,255,0.3);
            transform: scale(1.1);
        }
        
        .control-btn.active {
            background: #667eea;
        }
        
        .control-btn.play {
            width: 80px;
            height: 80px;
            font-size: 32px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .control-btn.play:hover {
            transform: scale(1.15);
            box-shadow: 0 5px 20px rgba(102, 126, 234, 0.5);
        }
        
        /* Song List Section */
        .songs-section {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 25px;
            max-height: 700px;
            overflow-y: auto;
        }
        
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .section-title {
            font-size: 20px;
            font-weight: 700;
        }
        
        .search-box {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .search-box input {
            flex: 1;
            padding: 10px 15px;
            border: none;
            border-radius: 8px;
            background: rgba(255,255,255,0.2);
            color: white;
            font-size: 14px;
        }
        
        .search-box input::placeholder {
            color: rgba(255,255,255,0.6);
        }
        
        .search-box input:focus {
            outline: none;
            background: rgba(255,255,255,0.3);
        }
        
        .song-item {
            background: rgba(255,255,255,0.1);
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .song-item:hover {
            background: rgba(255,255,255,0.2);
            transform: translateX(5px);
        }
        
        .song-item.playing {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .song-info {
            flex: 1;
        }
        
        .song-name {
            font-weight: 600;
            margin-bottom: 3px;
        }
        
        .song-meta {
            font-size: 12px;
            opacity: 0.7;
        }
        
        .song-actions {
            display: flex;
            gap: 8px;
        }
        
        .icon-btn {
            width: 32px;
            height: 32px;
            border: none;
            border-radius: 50%;
            background: rgba(255,255,255,0.2);
            color: white;
            cursor: pointer;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .icon-btn:hover {
            background: rgba(255,255,255,0.3);
            transform: scale(1.1);
        }
        
        .empty-state {
            text-align: center;
            padding: 40px;
            opacity: 0.6;
        }
        
        /* Add Song Modal */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.8);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }
        
        .modal.active {
            display: flex;
        }
        
        .modal-content {
            background: #2c3e50;
            padding: 35px;
            border-radius: 15px;
            max-width: 500px;
            width: 90%;
            color: white;
        }
        
        .modal-header {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 25px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
        }
        
        .form-group input {
            width: 100%;
            padding: 12px;
            border: 2px solid rgba(255,255,255,0.2);
            border-radius: 8px;
            background: rgba(255,255,255,0.1);
            color: white;
            font-size: 14px;
        }
        
        .form-group input:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .modal-actions {
            display: flex;
            gap: 15px;
            margin-top: 25px;
        }
        
        .modal-actions button {
            flex: 1;
        }
        
        .message {
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: none;
            text-align: center;
            font-weight: 500;
        }
        
        .message.success {
            background: #27ae60;
            color: white;
        }
        
        .message.error {
            background: #e74c3c;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div>
                <div class="playlist-title" id="playlistTitle">My Playlist</div>
                <div class="playlist-description" id="playlistDescription"></div>
            </div>
            <button class="btn btn-back" onclick="window.location.href='/playlists'">← Back to Playlists</button>
        </div>
        
        <div id="message" class="message"></div>
        
        <div class="main-content">
            <!-- Music Player -->
            <div class="player-section">
                <div class="now-playing">
                    <div class="album-art">🎵</div>
                    <div class="song-title" id="currentSongTitle">No song playing</div>
                    <div class="song-artist" id="currentSongArtist">Select a song to play</div>
                </div>
                
                <div class="player-controls">
                    <button class="control-btn" id="shuffleBtn" onclick="toggleShuffle()" title="Shuffle">
                        🔀
                    </button>
                    <button class="control-btn" onclick="previousSong()" title="Previous">
                        ⏮️
                    </button>
                    <button class="control-btn play" id="playBtn" onclick="togglePlay()" title="Play/Pause">
                        ▶️
                    </button>
                    <button class="control-btn" onclick="nextSong()" title="Next">
                        ⏭️
                    </button>
                    <button class="control-btn" id="repeatBtn" onclick="toggleRepeat()" title="Repeat">
                        🔁
                    </button>
                </div>
            </div>
            
            <!-- Song List -->
            <div class="songs-section">
                <div class="section-header">
                    <div class="section-title">Songs in Playlist</div>
                    <button class="btn btn-primary" onclick="openAddSongModal()">+ Add Song</button>
                </div>
                
                <div class="search-box">
                    <input type="text" id="searchInput" placeholder="Search songs in playlist..." oninput="searchSongs()">
                </div>
                
                <div id="songsList">
                    <!-- Songs will be loaded here -->
                </div>
            </div>
        </div>
    </div>
    
    <!-- Add Song Modal -->
    <div id="addSongModal" class="modal">
        <div class="modal-content">
            <div class="modal-header">Add Song to Playlist</div>
            <form id="addSongForm">
                <div class="form-group">
                    <label>Song ID *</label>
                    <input type="number" id="songId" required placeholder="Enter song ID from library">
                </div>
                
                <div class="form-group">
                    <label>Song Name *</label>
                    <input type="text" id="songName" required placeholder="Song name">
                </div>
                
                <div class="form-group">
                    <label>Artist</label>
                    <input type="text" id="artist" placeholder="Artist name">
                </div>
                
                <div class="form-group">
                    <label>Album</label>
                    <input type="text" id="album" placeholder="Album name">
                </div>
                
                <div class="form-group">
                    <label>Genre</label>
                    <input type="text" id="genre" placeholder="Genre">
                </div>
                
                <div class="form-group">
                    <label>Duration</label>
                    <input type="text" id="duration" placeholder="e.g., 3:45">
                </div>
                
                <div class="modal-actions">
                    <button type="button" class="btn btn-back" onclick="closeAddSongModal()">Cancel</button>
                    <button type="submit" class="btn btn-primary">Add Song</button>
                    </div>
            </form>
        </div>
    </div>
    
    <script>
    let playlistId = null;
    let playlist = null;
    let songs = [];
    let currentSongIndex = -1;
    let isPlaying = false;
    let isShuffle = false;
    let isRepeat = false;
    
    // Load playlist on page load
    window.onload = function() {
        const urlParams = new URLSearchParams(window.location.search);
        playlistId = urlParams.get('id');
        
        if (!playlistId) {
            window.location.href = '/playlists';
            return;
        }
        
        loadPlaylist();
        loadSongs();
    };
    
    // Load playlist details
    async function loadPlaylist() {
        try {
            const response = await fetch(`http://localhost:8081/api/playlists/${playlistId}`);
            playlist = await response.json();
            
            document.getElementById('playlistTitle').textContent = playlist.playlistName;
            document.getElementById('playlistDescription').textContent = playlist.description || 'No description';
            
            isShuffle = playlist.isShuffle || false;
            isRepeat = playlist.isRepeat || false;
            
            updateControlButtons();
        } catch (error) {
            showMessage('Error loading playlist: ' + error.message, 'error');
        }
    }
    
    // Load songs in playlist
    async function loadSongs() {
        try {
            const response = await fetch(`http://localhost:8081/api/playlist-songs/playlist/${playlistId}`);
            songs = await response.json();
            displaySongs(songs);
        } catch (error) {
            showMessage('Error loading songs: ' + error.message, 'error');
        }
    }
    
    //View Playlist
    function viewPlaylist(playlistId) {
    window.location.href = `/playlists/player?id=${playlistId}`;
}
    
    // Display songs
    function displaySongs(songList) {
        const songsListDiv = document.getElementById('songsList');
        
        if (songList.length === 0) {
            songsListDiv.innerHTML = '<div class="empty-state">No songs in this playlist yet. Add some songs!</div>';
            return;
        }
        
        songsListDiv.innerHTML = songList.map((song, index) => `
            <div class="song-item ${index === currentSongIndex ? 'playing' : ''}" onclick="playSong(${index})">
                <div class="song-info">
                    <div class="song-name">${song.songName}</div>
                    <div class="song-meta">${song.artist || 'Unknown Artist'} • ${song.album || 'Unknown Album'} • ${song.duration || 'N/A'}</div>
                </div>
                <div class="song-actions">
                    <button class="icon-btn" onclick="event.stopPropagation(); removeSong(${song.playlistSongId})" title="Remove">
                        🗑️
                    </button>
                </div>
            </div>
        `).join('');
    }
    
    // Search songs
    function searchSongs() {
        const searchTerm = document.getElementById('searchInput').value.toLowerCase();
        const filteredSongs = songs.filter(song => 
            song.songName.toLowerCase().includes(searchTerm) ||
            (song.artist && song.artist.toLowerCase().includes(searchTerm)) ||
            (song.album && song.album.toLowerCase().includes(searchTerm))
        );
        displaySongs(filteredSongs);
    }
    
    // Play song
    function playSong(index) {
        currentSongIndex = index;
        const song = songs[index];
        
        document.getElementById('currentSongTitle').textContent = song.songName;
        document.getElementById('currentSongArtist').textContent = song.artist || 'Unknown Artist';
        
        isPlaying = true;
        updatePlayButton();
        displaySongs(songs);
        
        showMessage(`Now playing: ${song.songName}`, 'success');
    }
    
    // Toggle play/pause
    function togglePlay() {
        if (songs.length === 0) {
            showMessage('No songs in playlist!', 'error');
            return;
        }
        
        if (currentSongIndex === -1) {
            playSong(0);
        } else {
            isPlaying = !isPlaying;
            updatePlayButton();
            showMessage(isPlaying ? 'Playing' : 'Paused', 'success');
        }
    }
    
    // Previous song
    function previousSong() {
        if (songs.length === 0) return;
        
        if (isShuffle) {
            currentSongIndex = Math.floor(Math.random() * songs.length);
        } else {
            currentSongIndex = currentSongIndex > 0 ? currentSongIndex - 1 : songs.length - 1;
        }
        playSong(currentSongIndex);
    }
    
    // Next song
    function nextSong() {
        if (songs.length === 0) return;
        
        if (isShuffle) {
            currentSongIndex = Math.floor(Math.random() * songs.length);
        } else {
            currentSongIndex = currentSongIndex < songs.length - 1 ? currentSongIndex + 1 : 0;
        }
        playSong(currentSongIndex);
    }
    
    // Toggle shuffle
    async function toggleShuffle() {
        isShuffle = !isShuffle;
        updateControlButtons();
        
        // Update in database
        await updatePlaylistSettings();
        showMessage(isShuffle ? 'Shuffle enabled' : 'Shuffle disabled', 'success');
    }
    
    // Toggle repeat
    async function toggleRepeat() {
        isRepeat = !isRepeat;
        updateControlButtons();
        
        // Update in database
        await updatePlaylistSettings();
        showMessage(isRepeat ? 'Repeat enabled' : 'Repeat disabled', 'success');
    }
    
    // Update playlist settings
    async function updatePlaylistSettings() {
        try {
            await fetch(`http://localhost:8081/api/playlists/${playlistId}`, {
                method: 'PUT',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({
                    playlistName: playlist.playlistName,
                    description: playlist.description,
                    isShuffle: isShuffle,
                    isRepeat: isRepeat
                })
            });
        } catch (error) {
            console.error('Error updating playlist settings:', error);
        }
    }
    
    // Update control buttons
    function updateControlButtons() {
        document.getElementById('shuffleBtn').classList.toggle('active', isShuffle);
        document.getElementById('repeatBtn').classList.toggle('active', isRepeat);
    }
    
    // Update play button
    function updatePlayButton() {
        document.getElementById('playBtn').textContent = isPlaying ? '⏸️' : '▶️';
    }
    
    // Open add song modal
    function openAddSongModal() {
        document.getElementById('addSongForm').reset();
        document.getElementById('addSongModal').classList.add('active');
    }
    
    // Close add song modal
    function closeAddSongModal() {
        document.getElementById('addSongModal').classList.remove('active');
    }
    
    // Add song to playlist
    document.getElementById('addSongForm').addEventListener('submit', async function(e) {
        e.preventDefault();
        
        const songData = {
            songId: parseInt(document.getElementById('songId').value),
            songName: document.getElementById('songName').value,
            artist: document.getElementById('artist').value,
            album: document.getElementById('album').value,
            genre: document.getElementById('genre').value,
            duration: document.getElementById('duration').value
        };
        
        try {
            const response = await fetch(`http://localhost:8081/api/playlist-songs/playlist/${playlistId}`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify(songData)
            });
            
            if (response.ok) {
                showMessage('Song added to playlist!', 'success');
                closeAddSongModal();
                loadSongs();
            } else {
                const error = await response.text();
                showMessage(error, 'error');
            }
        } catch (error) {
            showMessage('Error: ' + error.message, 'error');
        }
    });
    
    // Remove song from playlist
    async function removeSong(playlistSongId) {
        if (!confirm('Remove this song from playlist?')) return;
        
        try {
            // Find the song to get songId
            const song = songs.find(s => s.playlistSongId === playlistSongId);
            
            const response = await fetch(`http://localhost:8081/api/playlist-songs/playlist/${playlistId}/song/${song.songId}`, {
                method: 'DELETE'
            });
            
            if (response.ok) {
                showMessage('Song removed from playlist!', 'success');
                loadSongs();
                
                // Reset player if current song was removed
                if (songs[currentSongIndex]?.playlistSongId === playlistSongId) {
                    currentSongIndex = -1;
                    isPlaying = false;
                    document.getElementById('currentSongTitle').textContent = 'No song playing';
                    document.getElementById('currentSongArtist').textContent = 'Select a song to play';
                    updatePlayButton();
                }
            } else {
                showMessage('Error removing song', 'error');
            }
        } catch (error) {
            showMessage('Error: ' + error.message, 'error');
        }
    }
    
    // Show message
    function showMessage(text, type) {
        const messageDiv = document.getElementById('message');
        messageDiv.className = `message ${type}`;
        messageDiv.textContent = text;
        messageDiv.style.display = 'block';
        setTimeout(() => {
            messageDiv.style.display = 'none';
        }, 3000);
    }
</script>
</body>
</html>