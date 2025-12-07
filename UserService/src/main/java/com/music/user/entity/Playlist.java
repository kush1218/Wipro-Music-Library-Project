package com.music.user.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "playlists")
public class Playlist {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "playlist_id")
    private Integer playlistId;
    
    @Column(name = "playlist_name", nullable = false)
    private String playlistName;
    
    @Column(name = "description")
    private String description;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;
    
    @OneToMany(mappedBy = "playlist", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<PlaylistSong> playlistSongs = new ArrayList<>();
    
    @Column(name = "is_shuffle", columnDefinition = "BOOLEAN DEFAULT FALSE")
    private Boolean isShuffle = false;
    
    @Column(name = "is_repeat", columnDefinition = "BOOLEAN DEFAULT FALSE")
    private Boolean isRepeat = false;
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();
    }
    
    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }
    
    // Constructors
    public Playlist() {}
    
    // Getters and Setters
    public Integer getPlaylistId() { return playlistId; }
    public void setPlaylistId(Integer playlistId) { this.playlistId = playlistId; }
    
    public String getPlaylistName() { return playlistName; }
    public void setPlaylistName(String playlistName) { this.playlistName = playlistName; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public User getUser() { return user; }
    public void setUser(User user) { this.user = user; }
    
    public List<PlaylistSong> getPlaylistSongs() { return playlistSongs; }
    public void setPlaylistSongs(List<PlaylistSong> playlistSongs) { this.playlistSongs = playlistSongs; }
    
    public Boolean getIsShuffle() { return isShuffle; }
    public void setIsShuffle(Boolean isShuffle) { this.isShuffle = isShuffle; }
    
    public Boolean getIsRepeat() { return isRepeat; }
    public void setIsRepeat(Boolean isRepeat) { this.isRepeat = isRepeat; }
    
    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
    
    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }
}