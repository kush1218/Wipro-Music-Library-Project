package com.music.user.controller;

import com.music.user.entity.Playlist;
import com.music.user.service.PlaylistService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/playlists")
@CrossOrigin(origins = "*")
public class PlaylistController {
    
    @Autowired
    private PlaylistService playlistService;
    
    // Create Playlist
    @PostMapping("/user/{userId}")
    public ResponseEntity<?> createPlaylist(@PathVariable Integer userId, @RequestBody Playlist playlist) {
        try {
            Playlist createdPlaylist = playlistService.createPlaylist(userId, playlist);
            return new ResponseEntity<>(convertToDTO(createdPlaylist), HttpStatus.CREATED);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.BAD_REQUEST);
        }
    }
    
    // Get All Playlists by User
    @GetMapping("/user/{userId}")
    public ResponseEntity<?> getUserPlaylists(@PathVariable Integer userId) {
        try {
            List<Playlist> playlists = playlistService.getUserPlaylists(userId);
            List<Map<String, Object>> playlistDTOs = playlists.stream()
                    .map(this::convertToDTO)
                    .collect(Collectors.toList());
            return new ResponseEntity<>(playlistDTOs, HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.BAD_REQUEST);
        }
    }
    
    // Get Playlist by ID
    @GetMapping("/{playlistId}")
    public ResponseEntity<?> getPlaylistById(@PathVariable Integer playlistId) {
        try {
            Playlist playlist = playlistService.getPlaylistById(playlistId)
                    .orElseThrow(() -> new RuntimeException("Playlist not found!"));
            return new ResponseEntity<>(convertToDTO(playlist), HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.NOT_FOUND);
        }
    }
    
    // Update Playlist
    @PutMapping("/{playlistId}")
    public ResponseEntity<?> updatePlaylist(@PathVariable Integer playlistId, @RequestBody Playlist playlist) {
        try {
            Playlist updatedPlaylist = playlistService.updatePlaylist(playlistId, playlist);
            return new ResponseEntity<>(convertToDTO(updatedPlaylist), HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.NOT_FOUND);
        }
    }
    
    // Delete Playlist
    @DeleteMapping("/{playlistId}")
    public ResponseEntity<?> deletePlaylist(@PathVariable Integer playlistId) {
        try {
            playlistService.deletePlaylist(playlistId);
            return new ResponseEntity<>("Playlist deleted successfully!", HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.NOT_FOUND);
        }
    }
    
    // Search Playlist by Name
    @GetMapping("/user/{userId}/search")
    public ResponseEntity<?> searchPlaylist(@PathVariable Integer userId, @RequestParam String name) {
        try {
            List<Playlist> playlists = playlistService.searchPlaylistByName(userId, name);
            List<Map<String, Object>> playlistDTOs = playlists.stream()
                    .map(this::convertToDTO)
                    .collect(Collectors.toList());
            return new ResponseEntity<>(playlistDTOs, HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.BAD_REQUEST);
        }
    }
    
    // Helper method to convert Playlist to DTO (avoids circular reference)
    private Map<String, Object> convertToDTO(Playlist playlist) {
        Map<String, Object> dto = new HashMap<>();
        dto.put("playlistId", playlist.getPlaylistId());
        dto.put("playlistName", playlist.getPlaylistName());
        dto.put("description", playlist.getDescription());
        dto.put("isShuffle", playlist.getIsShuffle());
        dto.put("isRepeat", playlist.getIsRepeat());
        dto.put("createdAt", playlist.getCreatedAt());
        dto.put("updatedAt", playlist.getUpdatedAt());
        // Don't include user object to avoid circular reference
        return dto;
    }
}