package com.music.user.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "playlist_songs")
public class PlaylistSong {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "playlist_song_id")
    private Integer playlistSongId;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "playlist_id", nullable = false)
    private Playlist playlist;
    
    @Column(name = "song_id", nullable = false)
    private Integer songId;
    
    @Column(name = "song_name")
    private String songName;
    
    @Column(name = "artist")
    private String artist;
    
    @Column(name = "album")
    private String album;
    
    @Column(name = "genre")
    private String genre;
    
    @Column(name = "duration")
    private String duration;
    
    @Column(name = "song_url")
    private String songUrl;
    
    @Column(name = "added_at")
    private LocalDateTime addedAt;
    
    @PrePersist
    protected void onCreate() {
        addedAt = LocalDateTime.now();
    }
    
    // Constructors
    public PlaylistSong() {}
    
    // Getters and Setters
    public Integer getPlaylistSongId() { return playlistSongId; }
    public void setPlaylistSongId(Integer playlistSongId) { this.playlistSongId = playlistSongId; }
    
    public Playlist getPlaylist() { return playlist; }
    public void setPlaylist(Playlist playlist) { this.playlist = playlist; }
    
    public Integer getSongId() { return songId; }
    public void setSongId(Integer songId) { this.songId = songId; }
    
    public String getSongName() { return songName; }
    public void setSongName(String songName) { this.songName = songName; }
    
    public String getArtist() { return artist; }
    public void setArtist(String artist) { this.artist = artist; }
    
    public String getAlbum() { return album; }
    public void setAlbum(String album) { this.album = album; }
    
    public String getGenre() { return genre; }
    public void setGenre(String genre) { this.genre = genre; }
    
    public String getDuration() { return duration; }
    public void setDuration(String duration) { this.duration = duration; }
    
    public String getSongUrl() { return songUrl; }
    public void setSongUrl(String songUrl) { this.songUrl = songUrl; }
    
    public LocalDateTime getAddedAt() { return addedAt; }
    public void setAddedAt(LocalDateTime addedAt) { this.addedAt = addedAt; }
}