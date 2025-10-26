package y2s1.pgno148.movie_reservation_system.user.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import y2s1.pgno148.movie_reservation_system.movie.service.MovieService;
import y2s1.pgno148.movie_reservation_system.user.model.User;

@Controller
public class CustomerController {

    private final MovieService movieService;

    public CustomerController(MovieService movieService) {
        this.movieService = movieService;
    }

    // Home page mapping for logged-in users
    @GetMapping("/customer")
    public String customerHome(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        model.addAttribute("loggedInUser", loggedInUser);
        model.addAttribute("movies", movieService.getAllMovies());
        return "movie/customer/movies"; // match your JSP folder structure
    }




    // Profile page mapping
    @GetMapping("/customer/profile")
    public String customerProfile(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null) {
            return "redirect:/login";
        }

        model.addAttribute("loggedInUser", loggedInUser);
        return "user/profile";
    }
}
