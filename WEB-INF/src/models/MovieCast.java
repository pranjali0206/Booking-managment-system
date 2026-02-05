package models;

public class MovieCast {
    private Integer movieCastId;
    private Movie movie;
    private Actor actor;

    public Integer getMovieCastId() {
        return movieCastId;
    }
    public void setMovieCastId(Integer movieCastId) {
        this.movieCastId = movieCastId;
    }
    public Movie getMovie() {
        return movie;
    }
    public void setMovie(Movie movie) {
        this.movie = movie;
    }
    public Actor getActor() {
        return actor;
    }
    public void setActor(Actor actor) {
        this.actor = actor;
    }
}
