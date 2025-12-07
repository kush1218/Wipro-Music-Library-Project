package com.music.user.service;

import com.music.user.entity.Playlist;
import com.music.user.entity.PlaylistSong;
import com.music.user.repository.PlaylistRepository;
import com.music.user.repository.PlaylistSongRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class PlaylistSongService {
    
    @Autowired
    private PlaylistSongRepository playlistSongRepository;
    
    @Autowired
    private PlaylistRepository playlistRepository;
    
    // Add Song to Playlist
    @Transactional
    public PlaylistSong addSongToPlaylist(Integer playlistId, PlaylistSong playlistSong) {
        Playlist playlist = playlistRepository.findById(playlistId)
                .orElseThrow(() -> new RuntimeException("Playlist not found!"));
        
        // Check if song already exists in playlist
        if (playlistSongRepository.existsByPlaylist_PlaylistIdAndSongId(playlistId, playlistSong.getSongId())) {
            throw new RuntimeException("Song already exists in this playlist!");
        }
        
        playlistSong.setPlaylist(playlist);
        return playlistSongRepository.save(playlistSong);
    }
    
    // Get All Songs in Playlist
    public List<PlaylistSong> getPlaylistSongs(Integer playlistId) {
        return playlistSongRepository.findByPlaylist_PlaylistId(playlistId);
    }
    
    // Search Songs in Playlist by Name
    public List<PlaylistSong> searchSongsInPlaylist(Integer playlistId, String songName) {
        return playlistSongRepository.findByPlaylist_PlaylistIdAndSongNameContainingIgnoreCase(playlistId, songName);
    }
    
    // Remove Song from Playlist
    @Transactional
    public void removeSongFromPlaylist(Integer playlistId, Integer songId) {
        playlistSongRepository.deleteByPlaylist_PlaylistIdAndSongId(playlistId, songId);
    }
    
    // Update Song in Playlist (if needed)
    @Transactional
    public PlaylistSong updatePlaylistSong(Integer playlistSongId, PlaylistSong updatedSong) {
        PlaylistSong song = playlistSongRepository.findById(playlistSongId)
                .orElseThrow(() -> new RuntimeException("Song not found in playlist!"));
        
        song.setSongName(updatedSong.getSongName());
        song.setArtist(updatedSong.getArtist());
        song.setAlbum(updatedSong.getAlbum());
        song.setGenre(updatedSong.getGenre());
        song.setDuration(updatedSong.getDuration());
        song.setSongUrl(updatedSong.getSongUrl());
        
        return playlistSongRepository.save(song);
    }
}