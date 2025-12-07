package com.music.user.repository;

import com.music.user.entity.Playlist;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface PlaylistRepository extends JpaRepository<Playlist, Integer> {
    
    // Find all playlists by user ID
    List<Playlist> findByUser_UserId(Integer userId);
    
    // Find playlist by name and user ID
    List<Playlist> findByPlaylistNameContainingIgnoreCaseAndUser_UserId(String playlistName, Integer userId);
}