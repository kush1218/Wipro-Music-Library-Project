package com.music.user.controller;

import com.music.user.entity.PlaylistSong;
import com.music.user.service.PlaylistSongService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/playlist-songs")
@CrossOrigin(origins = "*")
public class PlaylistSongController {
    
    @Autowired
    private PlaylistSongService playlistSongService;
    
    // Add Song to Playlist
    @PostMapping("/playlist/{playlistId}")
    public ResponseEntity<?> addSongToPlaylist(@PathVariable Integer playlistId, @RequestBody PlaylistSong playlistSong) {
        try {
            PlaylistSong addedSong = playlistSongService.addSongToPlaylist(playlistId, playlistSong);
            return new ResponseEntity<>(addedSong, HttpStatus.CREATED);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.BAD_REQUEST);
        }
    }
    
    // Get All Songs in Playlist
    @GetMapping("/playlist/{playlistId}")
    public ResponseEntity<List<PlaylistSong>> getPlaylistSongs(@PathVariable Integer playlistId) {
        List<PlaylistSong> songs = playlistSongService.getPlaylistSongs(playlistId);
        return new ResponseEntity<>(songs, HttpStatus.OK);
    }
    
    // Search Songs in Playlist
    @GetMapping("/playlist/{playlistId}/search")
    public ResponseEntity<List<PlaylistSong>> searchSongs(@PathVariable Integer playlistId, @RequestParam String name) {
        List<PlaylistSong> songs = playlistSongService.searchSongsInPlaylist(playlistId, name);
        return new ResponseEntity<>(songs, HttpStatus.OK);
    }
    
    // Remove Song from Playlist
    @DeleteMapping("/playlist/{playlistId}/song/{songId}")
    public ResponseEntity<?> removeSongFromPlaylist(@PathVariable Integer playlistId, @PathVariable Integer songId) {
        try {
            playlistSongService.removeSongFromPlaylist(playlistId, songId);
            return new ResponseEntity<>("Song removed from playlist successfully!", HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.NOT_FOUND);
        }
    }
    
    // Update Song in Playlist
    @PutMapping("/{playlistSongId}")
    public ResponseEntity<?> updatePlaylistSong(@PathVariable Integer playlistSongId, @RequestBody PlaylistSong playlistSong) {
        try {
            PlaylistSong updatedSong = playlistSongService.updatePlaylistSong(playlistSongId, playlistSong);
            return new ResponseEntity<>(updatedSong, HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.NOT_FOUND);
        }
    }
}