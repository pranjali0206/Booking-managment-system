package models;

public class MovieClip {
    private Integer movieClipId;
    private MovieLanguage movieLanguage;
    private String clip;	
    private Boolean clipType;

    public Integer getMovieClipId() {
        return movieClipId;
    }
    public void setMovieClipId(Integer movieClipId) {
        this.movieClipId = movieClipId;
    }
    public MovieLanguage getMovieLanguage() {
        return movieLanguage;
    }
    public void setMovieLanguage(MovieLanguage movieLanguage) {
        this.movieLanguage = movieLanguage;
    }
    public String getClip() {
        return clip;
    }
    public void setClip(String clip) {
        this.clip = clip;
    }
    public Boolean getClipType() {
        return clipType;
    }
    public void setClipType(Boolean clipType) {
        this.clipType = clipType;
    }
}
