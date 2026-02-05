package models;

import java.sql.*;

public class Show {
    private Integer showId;
    private MovieDimension movieDimension;
    private Screen screen;
    private Timestamp schedule;
    private Integer bookings;

    public Integer getShowId() {
        return showId;
    }
    public void setShowId(Integer showId) {
        this.showId = showId;
    }
    public MovieDimension getMovieDimension() {
        return movieDimension;
    }
    public void setMovieDimension(MovieDimension movieDimension) {
        this.movieDimension = movieDimension;
    }
    public Screen getScreen() {
        return screen;
    }
    public void setScreen(Screen screen) {
        this.screen = screen;
    }
    public Timestamp getSchedule() {
        return schedule;
    }
    public void setSchedule(Timestamp schedule) {
        this.schedule = schedule;
    }
    public Integer getBookings() {
        return bookings;
    }
    public void setBookings(Integer bookings) {
        this.bookings = bookings;
    }
}
