package y2s1.pgno148.movie_reservation_system.movie.service;

import y2s1.pgno148.movie_reservation_system.movie.model.Movie;
import y2s1.pgno148.movie_reservation_system.movie.repository.MovieRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class MovieService {

    private final MovieRepository movieRepository;

    public MovieService(MovieRepository movieRepository) {
        this.movieRepository = movieRepository;
    }

    public List<Movie> getAllMovies() {
        return movieRepository.findAll();
    }

    public Movie getMovieById(int id) {
        return movieRepository.findById(id).orElse(null);
    }

    public Movie saveMovie(Movie movie) {
        return movieRepository.save(movie);
    }

    public void deleteMovie(int id) {
        movieRepository.deleteById(id);
    }

    public int countMovies() {
        return movieRepository.findAll().size();
    }

    public List<Movie> searchByTitle(String title) {
        if (title == null || title.isEmpty()) {
            return movieRepository.findAll(); // return all if query is empty
        }
        return movieRepository.findByTitleContainingIgnoreCase(title);
    }
}