package com.music.user.service;

import com.music.user.entity.Playlist;
import com.music.user.entity.User;
import com.music.user.repository.PlaylistRepository;
import com.music.user.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
public class PlaylistService {
    
    @Autowired
    private PlaylistRepository playlistRepository;
    
    @Autowired
    private UserRepository userRepository;
    
    // Create Playlist
    @Transactional
    public Playlist createPlaylist(Integer userId, Playlist playlist) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found!"));
        
        playlist.setUser(user);
        return playlistRepository.save(playlist);
    }
    
    // Get All Playlists by User
    public List<Playlist> getUserPlaylists(Integer userId) {
        return playlistRepository.findByUser_UserId(userId);
    }
    
    // Get Playlist by ID
    public Optional<Playlist> getPlaylistById(Integer playlistId) {
        return playlistRepository.findById(playlistId);
    }
    
    // Update Playlist
    @Transactional
    public Playlist updatePlaylist(Integer playlistId, Playlist updatedPlaylist) {
        Playlist playlist = playlistRepository.findById(playlistId)
                .orElseThrow(() -> new RuntimeException("Playlist not found!"));
        
        playlist.setPlaylistName(updatedPlaylist.getPlaylistName());
        playlist.setDescription(updatedPlaylist.getDescription());
        playlist.setIsShuffle(updatedPlaylist.getIsShuffle());
        playlist.setIsRepeat(updatedPlaylist.getIsRepeat());
        
        return playlistRepository.save(playlist);
    }
    
    // Delete Playlist
    @Transactional
    public void deletePlaylist(Integer playlistId) {
        if (!playlistRepository.existsById(playlistId)) {
            throw new RuntimeException("Playlist not found!");
        }
        playlistRepository.deleteById(playlistId);
    }
    
    // Search Playlist by Name
    public List<Playlist> searchPlaylistByName(Integer userId, String playlistName) {
        return playlistRepository.findByPlaylistNameContainingIgnoreCaseAndUser_UserId(playlistName, userId);
    }
}