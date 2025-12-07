package com.music.admin.controller;

import com.music.admin.entity.SongsLibrary;
import com.music.admin.service.SongsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api/songs")
@CrossOrigin(origins = "*")
public class SongsController {
    
    @Autowired
    private SongsService songsService;
    
    // Add Song
    @PostMapping("/add")
    public ResponseEntity<?> addSong(@RequestBody SongsLibrary song) {
        try {
            SongsLibrary savedSong = songsService.addSong(song);
            return new ResponseEntity<>(savedSong, HttpStatus.CREATED);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.BAD_REQUEST);
        }
    }
    
    // Show All Songs
    @GetMapping("/all")
    public ResponseEntity<List<SongsLibrary>> getAllSongs() {
        List<SongsLibrary> songs = songsService.getAllSongs();
        return new ResponseEntity<>(songs, HttpStatus.OK);
    }
    
    // Show Available Songs
    @GetMapping("/available")
    public ResponseEntity<List<SongsLibrary>> getAvailableSongs() {
        List<SongsLibrary> songs = songsService.getAvailableSongs();
        return new ResponseEntity<>(songs, HttpStatus.OK);
    }
    
    // Show Free Songs
    @GetMapping("/free")
    public ResponseEntity<List<SongsLibrary>> getFreeSongs() {
        List<SongsLibrary> songs = songsService.getFreeSongs();
        return new ResponseEntity<>(songs, HttpStatus.OK);
    }
    
    // Update Song
    @PutMapping("/{id}")
    public ResponseEntity<?> updateSong(@PathVariable Integer id, @RequestBody SongsLibrary song) {
        try {
            SongsLibrary updatedSong = songsService.updateSong(id, song);
            return new ResponseEntity<>(updatedSong, HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.NOT_FOUND);
        }
    }
    
    // Delete Song
    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteSong(@PathVariable Integer id) {
        try {
            songsService.deleteSong(id);
            return new ResponseEntity<>("Song deleted successfully!", HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.NOT_FOUND);
        }
    }
}
