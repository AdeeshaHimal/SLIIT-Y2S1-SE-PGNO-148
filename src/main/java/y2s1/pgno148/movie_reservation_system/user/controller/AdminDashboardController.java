package y2s1.pgno148.movie_reservation_system.user.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import y2s1.pgno148.movie_reservation_system.user.model.User;
import y2s1.pgno148.movie_reservation_system.user.service.AdminService;
import y2s1.pgno148.movie_reservation_system.movie.service.MovieService;
//import y2s1.pgno148.movie_reservation_system.booking.services.BookingService;

@Controller
@RequestMapping("/admin")
public class AdminDashboardController {

    private final AdminService adminService;
    private final MovieService movieService;
//    private final BookingService bookingService;

    public AdminDashboardController(AdminService adminService,
                                    MovieService movieService
                                    /*BookingService bookingService*/) {
        this.adminService = adminService;
        this.movieService = movieService;
//        this.bookingService = bookingService;
    }

    @GetMapping({"", "/dashboard"})
    public String dashboard(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equalsIgnoreCase(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("loggedInUser", loggedInUser);

        // --- Fetch dashboard stats ---
        int totalUsers = adminService.countUsers();
        int totalMovies = movieService.countMovies();
//        int totalBookings = bookingService.countBookings();
//        double totalRevenue = bookingService.calculateRevenue();

        // --- Add stats to model ---
        model.addAttribute("totalUsers", totalUsers);
        model.addAttribute("totalMovies", totalMovies);
//        model.addAttribute("totalBookings", totalBookings);
//        model.addAttribute("totalRevenue", totalRevenue);

        return "user/admin-dashboard";
    }
}
