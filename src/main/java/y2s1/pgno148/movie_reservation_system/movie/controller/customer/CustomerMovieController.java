package y2s1.pgno148.movie_reservation_system.movie.controller.customer;

import y2s1.pgno148.movie_reservation_system.movie.model.Movie;
import y2s1.pgno148.movie_reservation_system.movie.model.Schedule;
import y2s1.pgno148.movie_reservation_system.movie.service.MovieService;
import y2s1.pgno148.movie_reservation_system.movie.service.ScheduleService;
import y2s1.pgno148.movie_reservation_system.user.model.User;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Controller
public class CustomerMovieController {

    private final MovieService movieService;
    private final ScheduleService scheduleService;

    public CustomerMovieController(MovieService movieService, ScheduleService scheduleService) {
        this.movieService = movieService;
        this.scheduleService = scheduleService;
    }

    // Show all movies (selection page)
    @GetMapping("/customer/movies")
    public String listMovies(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        try {
            List<Movie> movies = movieService.getAllMovies();
            model.addAttribute("movies", movies);
            model.addAttribute("loggedInUser", loggedInUser);
            return "movie/customer/movies"; // ✅ JSP path: movie/customer/movies.jsp
        } catch (Exception e) {
            model.addAttribute("error", "Failed to load movies: " + e.getMessage());
            return "movie/customer/movies";
        }
    }

    // Show details of one movie + its schedules
    @GetMapping("/customer/movies/{id}")
    public String viewMovieDetails(@PathVariable("id") int movieId, Model model) {
        Movie movie = movieService.getMovieById(movieId);
        List<Schedule> schedules = scheduleService.getSchedulesByMovie(movieId);

        // Group schedules by date
        Map<LocalDate, List<Schedule>> schedulesByDate =
                schedules.stream().collect(Collectors.groupingBy(Schedule::getShowDate));

        model.addAttribute("movie", movie);
        model.addAttribute("schedulesByDate", schedulesByDate);

        // TEMP: Hardcode customer ID for now (replace later with logged-in user's ID)
        model.addAttribute("customerId", 1L);

        return "movie/customer/movie-details"; // ✅ JSP path: movie/customer/movie-details.jsp
    }
}
