package y2s1.pgno148.movie_reservation_system.user.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import y2s1.pgno148.movie_reservation_system.movie.model.Movie;
import y2s1.pgno148.movie_reservation_system.movie.service.MovieService;

import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@Controller
public class HomeController {

    private final MovieService movieService;

    public HomeController(MovieService movieService) {
        this.movieService = movieService;
    }

    // Show Home Page
    @GetMapping({"/", "/home"})
    public String showHomePage(@RequestParam(value = "genre", required = false) String genre, Model model) {
        List<Movie> allMovies = movieService.getAllMovies();

        // Separate Ongoing and Upcoming movies
        List<Movie> ongoingMovies = allMovies.stream()
                .filter(movie -> movie.getReleaseDate() != null &&
                        !movie.getReleaseDate().isAfter(LocalDate.now()))
                .collect(Collectors.toList());

        List<Movie> upcomingMovies = allMovies.stream()
                .filter(movie -> movie.getReleaseDate() != null &&
                        movie.getReleaseDate().isAfter(LocalDate.now()))
                .collect(Collectors.toList());

        // Filter by genre if user selects one
        if (genre != null && !genre.isEmpty()) {
            ongoingMovies = ongoingMovies.stream()
                    .filter(movie -> movie.getGenre() != null && movie.getGenre().equalsIgnoreCase(genre))
                    .collect(Collectors.toList());

            upcomingMovies = upcomingMovies.stream()
                    .filter(movie -> movie.getGenre() != null && movie.getGenre().equalsIgnoreCase(genre))
                    .collect(Collectors.toList());
        }

        model.addAttribute("ongoingMovies", ongoingMovies);
        model.addAttribute("upcomingMovies", upcomingMovies);
        model.addAttribute("selectedGenre", genre);

        return "user/home"; // ✅ Points to src/main/webapp/user/home.jsp
    }
}

