package y2s1.pgno148.movie_reservation_system.movie.controller.admin;

import jakarta.servlet.http.HttpSession;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import y2s1.pgno148.movie_reservation_system.movie.model.Movie;
import y2s1.pgno148.movie_reservation_system.movie.service.MovieService;
import y2s1.pgno148.movie_reservation_system.user.model.User;

import java.util.List;

@Controller
@RequestMapping("/admin/movies")
public class AdminMovieController {

    private final MovieService movieService;

    public AdminMovieController(MovieService movieService) {
        this.movieService = movieService;
    }

    // ✅ List movies with session check
    @GetMapping
    public String listMovies(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login"; // redirect if not logged in or not admin
        }

        model.addAttribute("movies", movieService.getAllMovies());
        model.addAttribute("loggedInUser", loggedInUser);
        return "movie/admin/movies";
    }

    // ✅ Search movies by title
    @GetMapping("/search")
    public String searchMovies(@RequestParam(value = "query", required = false) String query,
                               HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equalsIgnoreCase(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        List<Movie> movies;
        if (query == null || query.isEmpty()) {
            movies = movieService.getAllMovies();
        } else {
            movies = movieService.searchByTitle(query);
        }

        model.addAttribute("movies", movies);
        model.addAttribute("loggedInUser", loggedInUser);
        model.addAttribute("query", query); // <-- pass back the search term
        return "movie/admin/movies";
    }



    @GetMapping("/add")
    public String addMovieForm(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("movie", new Movie());
        model.addAttribute("loggedInUser", loggedInUser);
        return "movie/admin/movie-form";
    }

    @PostMapping("/save")
    public String saveMovie(@Valid @ModelAttribute("movie") Movie movie, BindingResult result, Model model, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        if (result.hasErrors()) {
            model.addAttribute("loggedInUser", loggedInUser);
            return "movie/admin/movie-form";
        }
        movieService.saveMovie(movie);
        return "redirect:/admin/movies";
    }

    @GetMapping("/edit/{id}")
    public String editMovieForm(@PathVariable int id, Model model, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        Movie movie = movieService.getMovieById(id);
        model.addAttribute("movie", movie);
        model.addAttribute("loggedInUser", loggedInUser);
        return "movie/admin/movie-form";
    }

    @GetMapping("/delete/{id}")
    public String deleteMovie(@PathVariable int id, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        movieService.deleteMovie(id);
        return "redirect:/admin/movies";
    }
}
