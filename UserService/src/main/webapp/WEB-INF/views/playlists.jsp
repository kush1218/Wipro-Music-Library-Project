<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Playlists - Music Library</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
        }
        
        .header {
            background: white;
            padding: 25px 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .header h1 {
            color: #1e3c72;
            font-size: 32px;
        }
        
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .btn-danger {
            background: #e74c3c;
            color: white;
        }
        
        .btn-danger:hover {
            background: #c0392b;
        }
        
        .btn-secondary {
            background: #95a5a6;
            color: white;
        }
        
        .btn-secondary:hover {
            background: #7f8c8d;
        }
        
        .playlists-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
        }
        
        .playlist-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.15);
            transition: all 0.3s;
            cursor: pointer;
        }
        
        .playlist-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 30px rgba(0,0,0,0.25);
        }
        
        .playlist-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            margin-bottom: 15px;
        }
        
        .playlist-name {
            font-size: 20px;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 8px;
        }
        
        .playlist-info {
            color: #7f8c8d;
            font-size: 14px;
            margin-bottom: 15px;
        }
        
        .playlist-actions {
            display: flex;
            gap: 10px;
        }
        
        .playlist-actions button {
            flex: 1;
            padding: 8px;
            font-size: 13px;
        }
        
        /* Modal Styles */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.7);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }
        
        .modal.active {
            display: flex;
        }
        
        .modal-content {
            background: white;
            padding: 35px;
            border-radius: 15px;
            max-width: 500px;
            width: 90%;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        }
        
        .modal-header {
            font-size: 24px;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 25px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #34495e;
        }
        
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .form-group textarea {
            resize: vertical;
            min-height: 80px;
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
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .message.error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: white;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        
        .empty-state-icon {
            font-size: 80px;
            margin-bottom: 20px;
        }
        
        .empty-state h2 {
            color: #7f8c8d;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎵 My Playlists</h1>
            <div>
                <button class="btn btn-secondary" onclick="window.location.href='/dashboard'">← Back to Dashboard</button>
                <button class="btn btn-primary" onclick="openCreateModal()">+ Create Playlist</button>
            </div>
        </div>
        
        <div id="message" class="message"></div>
        
        <div id="playlistsGrid" class="playlists-grid">
            <!-- Playlists will be loaded here -->
        </div>
        
        <div id="emptyState" class="empty-state" style="display: none;">
            <div class="empty-state-icon">🎶</div>
            <h2>No playlists yet!</h2>
            <p>Create your first playlist to get started</p>
            <button class="btn btn-primary" onclick="openCreateModal()" style="margin-top: 20px;">Create Playlist</button>
        </div>
    </div>
    
    <!-- Create/Edit Playlist Modal -->
    <div id="playlistModal" class="modal">
        <div class="modal-content">
            <div class="modal-header" id="modalTitle">Create New Playlist</div>
            <form id="playlistForm" onsubmit="return false;">
                <input type="hidden" id="playlistId">
                
                <div class="form-group">
                    <label>Playlist Name *</label>
                    <input type="text" id="playlistName" required placeholder="My Awesome Playlist">
                </div>
                
                <div class="form-group">
                    <label>Description</label>
                    <textarea id="playlistDescription" placeholder="Describe your playlist..."></textarea>
                </div>
                
                <div class="modal-actions">
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
                    <button type="button" class="btn btn-primary" onclick="savePlaylist()">Save Playlist</button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        let currentUser = null;
        
        // Initialize on page load
        window.addEventListener('DOMContentLoaded', function() {
            console.log('Page loaded, initializing...');
            
            const userData = localStorage.getItem('user');
            console.log('Raw user data from localStorage:', userData);
            
            if (!userData) {
                console.log('No user data found, redirecting to login');
                window.location.href = '/login';
                return;
            }
            
            currentUser = JSON.parse(userData);
            console.log('Parsed user object:', currentUser);
            console.log('User ID:', currentUser.userId);
            
            if (!currentUser.userId) {
                console.error('ERROR: userId is missing from user object!');
                alert('Error: User ID not found. Please login again.');
                window.location.href = '/login';
                return;
            }
            
            loadPlaylists();
        });
        
        // Load all playlists
        // Load all playlists
async function loadPlaylists() {
    console.log('Loading playlists...');
    try {
        const userId = currentUser.userId;
        const url = 'http://localhost:8081/api/playlists/user/' + userId;
        console.log('Fetching from:', url);
        
        const response = await fetch(url);
        console.log('Response status:', response.status);
        console.log('Response ok:', response.ok);
        
        if (!response.ok) {
            const errorText = await response.text();
            console.error('Error response:', errorText);
            throw new Error('HTTP error! status: ' + response.status + ', message: ' + errorText);
        }
        
        const contentType = response.headers.get("content-type");
        console.log('Content-Type:', contentType);
        
        let playlists;
        if (contentType && contentType.includes("application/json")) {
            playlists = await response.json();
        } else {
            const text = await response.text();
            console.error('Unexpected response type:', text);
            throw new Error('Expected JSON but got: ' + text.substring(0, 100));
        }
        
        console.log('Playlists loaded:', playlists);
        
        // Check if playlists is an array
        if (!Array.isArray(playlists)) {
            console.error('Playlists is not an array:', playlists);
            playlists = [];
        }
        
        const grid = document.getElementById('playlistsGrid');
        const emptyState = document.getElementById('emptyState');
        
        if (playlists.length === 0) {
            grid.style.display = 'none';
            emptyState.style.display = 'block';
        } else {
            grid.style.display = 'grid';
            emptyState.style.display = 'none';
            
            grid.innerHTML = playlists.map(playlist => {
                const name = playlist.playlistName || 'Unnamed Playlist';
                const desc = playlist.description || 'No description';
                const id = playlist.playlistId;
                
                return `
                    <div class="playlist-card">
                        <div class="playlist-icon">🎵</div>
                        <div class="playlist-name">${name}</div>
                        <div class="playlist-info">${desc}</div>
                        <div class="playlist-actions">
                            <button class="btn btn-primary" onclick="viewPlaylist(${id})">Open</button>
                            <button class="btn btn-secondary" onclick="editPlaylist(${id})">Edit</button>
                            <button class="btn btn-danger" onclick="deletePlaylist(${id})">Delete</button>
                        </div>
                    </div>
                `;
            }).join('');
        }
    } catch (error) {
        console.error('Error loading playlists:', error);
        showMessage('Error loading playlists: ' + error.message, 'error');
        
        // Show empty state on error
        document.getElementById('playlistsGrid').style.display = 'none';
        document.getElementById('emptyState').style.display = 'block';
    }
}
        
        // Open create modal
        function openCreateModal() {
            console.log('Opening create modal');
            document.getElementById('modalTitle').textContent = 'Create New Playlist';
            document.getElementById('playlistForm').reset();
            document.getElementById('playlistId').value = '';
            document.getElementById('playlistModal').classList.add('active');
        }
        
        // Close modal
        function closeModal() {
            console.log('Closing modal');
            document.getElementById('playlistModal').classList.remove('active');
        }
        
        // Save playlist
        // Save playlist
async function savePlaylist() {
    console.log('Save playlist clicked');
    
    const playlistId = document.getElementById('playlistId').value;
    const playlistName = document.getElementById('playlistName').value;
    const playlistDescription = document.getElementById('playlistDescription').value;
    
    if (!playlistName.trim()) {
        alert('Please enter a playlist name');
        return;
    }
    
    if (!currentUser || !currentUser.userId) {
        alert('User session error. Please login again.');
        window.location.href = '/login';
        return;
    }
    
    const userId = currentUser.userId;
    console.log('Using userId:', userId);
    
    const playlistData = {
        playlistName: playlistName,
        description: playlistDescription,
        isShuffle: false,
        isRepeat: false
    };
    
    console.log('Playlist data to save:', playlistData);
    
    try {
        let url = '';
        let method = '';
        
        if (playlistId && playlistId !== '') {
            // Update existing playlist
            method = 'PUT';
            url = 'http://localhost:8081/api/playlists/' + playlistId;
        } else {
            // Create new playlist
            method = 'POST';
            url = 'http://localhost:8081/api/playlists/user/' + userId;
        }
        
        console.log('Making ' + method + ' request to:', url);
        
        const response = await fetch(url, {
            method: method,
            headers: { 
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(playlistData)
        });
        
        console.log('Response status:', response.status);
        
        if (response.ok) {
            const result = await response.json();
            console.log('Success response:', result);
            showMessage(playlistId ? 'Playlist updated!' : 'Playlist created!', 'success');
            closeModal();
            loadPlaylists();
        } else {
            const errorText = await response.text();
            console.error('Error response:', errorText);
            showMessage('Error: ' + errorText, 'error');
        }
    } catch (error) {
        console.error('Fetch error:', error);
        showMessage('Error: ' + error.message, 'error');
    }
}
        
        // Edit playlist
        async function editPlaylist(playlistId) {
            console.log('Editing playlist:', playlistId);
            try {
                const response = await fetch(`http://localhost:8081/api/playlists/${playlistId}`);
                const playlist = await response.json();
                console.log('Loaded playlist for editing:', playlist);
                
                document.getElementById('modalTitle').textContent = 'Edit Playlist';
                document.getElementById('playlistId').value = playlist.playlistId;
                document.getElementById('playlistName').value = playlist.playlistName;
                document.getElementById('playlistDescription').value = playlist.description || '';
                document.getElementById('playlistModal').classList.add('active');
            } catch (error) {
                console.error('Error loading playlist:', error);
                showMessage('Error loading playlist: ' + error.message, 'error');
            }
        }
        
        // Delete playlist
        async function deletePlaylist(playlistId) {
            if (!confirm('Are you sure you want to delete this playlist?')) return;
            
            console.log('Deleting playlist:', playlistId);
            try {
                const response = await fetch(`http://localhost:8081/api/playlists/${playlistId}`, {
                    method: 'DELETE'
                });
                
                if (response.ok) {
                    showMessage('Playlist deleted!', 'success');
                    loadPlaylists();
                } else {
                    showMessage('Error deleting playlist', 'error');
                }
            } catch (error) {
                console.error('Error deleting playlist:', error);
                showMessage('Error: ' + error.message, 'error');
            }
        }
        
        // View playlist
        function viewPlaylist(playlistId) {
            console.log('Viewing playlist:', playlistId);
            window.location.href = `/playlist/view?id=${playlistId}`;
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