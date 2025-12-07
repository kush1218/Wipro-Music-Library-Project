package com.music.user.repository;

import com.music.user.entity.PlaylistSong;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface PlaylistSongRepository extends JpaRepository<PlaylistSong, Integer> {
    
    // Find all songs in a playlist
    List<PlaylistSong> findByPlaylist_PlaylistId(Integer playlistId);
    
    // Search songs by name in a playlist
    List<PlaylistSong> findByPlaylist_PlaylistIdAndSongNameContainingIgnoreCase(Integer playlistId, String songName);
    
    // Check if song exists in playlist
    boolean existsByPlaylist_PlaylistIdAndSongId(Integer playlistId, Integer songId);
    
    // Delete song from playlist
    void deleteByPlaylist_PlaylistIdAndSongId(Integer playlistId, Integer songId);
}