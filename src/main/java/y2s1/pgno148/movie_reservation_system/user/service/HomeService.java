package y2s1.pgno148.movie_reservation_system.user.service;

import org.springframework.stereotype.Service;
import y2s1.pgno148.movie_reservation_system.movie.model.Movie;
import y2s1.pgno148.movie_reservation_system.movie.service.MovieService;

import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class HomeService {

    private final MovieService movieService;

    public HomeService(MovieService movieService) {
        this.movieService = movieService;
    }

    public List<Movie> getOngoingMovies() {
        return movieService.getAllMovies().stream()
                .filter(movie -> movie.getReleaseDate() != null &&
                        !movie.getReleaseDate().isAfter(LocalDate.now()))
                .collect(Collectors.toList());
    }

    public List<Movie> getUpcomingMovies() {
        return movieService.getAllMovies().stream()
                .filter(movie -> movie.getReleaseDate() != null &&
                        movie.getReleaseDate().isAfter(LocalDate.now()))
                .collect(Collectors.toList());
    }
}

