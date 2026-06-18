package org.movie.project_001.models;

public class RentedMovieDto {
    private Movie movie;
    private Rental rental;
    private int daysRemaining;
    private int progressPercent;

    public RentedMovieDto(Movie movie, Rental rental, int daysRemaining, int progressPercent) {
        this.movie = movie;
        this.rental = rental;
        this.daysRemaining = daysRemaining;
        this.progressPercent = progressPercent;
    }

    public Movie getMovie() {
        return movie;
    }

    public void setMovie(Movie movie) {
        this.movie = movie;
    }

    public Rental getRental() {
        return rental;
    }

    public void setRental(Rental rental) {
        this.rental = rental;
    }

    public int getDaysRemaining() {
        return daysRemaining;
    }

    public void setDaysRemaining(int daysRemaining) {
        this.daysRemaining = daysRemaining;
    }

    public int getProgressPercent() {
        return progressPercent;
    }

    public void setProgressPercent(int progressPercent) {
        this.progressPercent = progressPercent;
    }
}
