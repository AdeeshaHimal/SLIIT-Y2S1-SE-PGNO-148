package y2s1.pgno148.movie_reservation_system.movie.controller.admin;

import y2s1.pgno148.movie_reservation_system.movie.model.Movie;
import y2s1.pgno148.movie_reservation_system.movie.model.Schedule;
import y2s1.pgno148.movie_reservation_system.movie.service.MovieService;
import y2s1.pgno148.movie_reservation_system.movie.service.ScheduleService;
import y2s1.pgno148.movie_reservation_system.seat.service.SeatService;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;

import java.util.Comparator;
import java.util.List;

@Controller
@RequestMapping("/admin/movies/{movieId}/schedules")
public class AdminScheduleController {

    private final ScheduleService scheduleService;
    private final MovieService movieService;
    private final SeatService seatService;

    public AdminScheduleController(ScheduleService scheduleService,
                                   MovieService movieService,
                                   SeatService seatService) {
        this.scheduleService = scheduleService;
        this.movieService = movieService;
        this.seatService = seatService;
    }

    // List all schedules for a movie with sorting
    @GetMapping
    public String listSchedules(@PathVariable int movieId,
                                @RequestParam(required = false, defaultValue = "dateAsc") String sort,
                                Model model) {
        Movie movie = movieService.getMovieById(movieId);
        if (movie == null) {
            throw new RuntimeException("Movie not found with id: " + movieId);
        }

        List<Schedule> schedules = scheduleService.getSchedulesByMovie(movieId);

        // Sort based on parameter
        switch (sort) {
            case "dateDesc":
                schedules.sort(Comparator.comparing(Schedule::getShowDate).reversed());
                break;
            case "addedAsc":
                schedules.sort(Comparator.comparing(Schedule::getCreatedAt));
                break;
            case "addedDesc":
                schedules.sort(Comparator.comparing(Schedule::getCreatedAt).reversed());
                break;
            default: // "dateAsc"
                schedules.sort(Comparator.comparing(Schedule::getShowDate));
                break;
        }

        model.addAttribute("movie", movie);
        model.addAttribute("schedules", schedules);
        model.addAttribute("sort", sort);
        return "movie/admin/schedule"; // JSP page
    }

    // Show form to add a new schedule
    @GetMapping("/add")
    public String showAddForm(@PathVariable int movieId, Model model) {
        Movie movie = movieService.getMovieById(movieId);
        if (movie == null) throw new RuntimeException("Movie not found with id: " + movieId);

        Schedule schedule = new Schedule();
        schedule.setMovie(movie);

        model.addAttribute("seatLayouts", seatService.getAllLayouts());
        model.addAttribute("schedule", schedule);
        return "movie/admin/schedule-form";
    }

    // Save a new or edited schedule with validation
    @PostMapping("/save")
    public String saveSchedule(
            @PathVariable int movieId,
            @Valid @ModelAttribute("schedule") Schedule schedule,
            BindingResult result,
            Model model) {

        Movie movie = movieService.getMovieById(movieId);
        schedule.setMovie(movie);

        if (schedule.getShowDate() != null &&
                movie != null &&
                movie.getReleaseDate() != null &&
                schedule.getShowDate().isBefore(movie.getReleaseDate())) {

            result.rejectValue("showDate", "error.schedule",
                    "Show date cannot be before the movie release date");
        }

        if (result.hasErrors()) {
            model.addAttribute("schedule", schedule);
            return "movie/admin/schedule-form";
        }

        scheduleService.saveSchedule(schedule);
        return "redirect:/admin/movies/" + movieId + "/schedules";
    }

    // Show form to edit schedule
    @GetMapping("/edit/{scheduleId}")
    public String showEditForm(@PathVariable int movieId, @PathVariable int scheduleId, Model model) {
        Schedule schedule = scheduleService.getScheduleById(scheduleId);
        if (schedule == null) throw new RuntimeException("Schedule not found with id: " + scheduleId);

        model.addAttribute("seatLayouts", seatService.getAllLayouts());
        model.addAttribute("schedule", schedule);
        return "movie/admin/schedule-form";
    }

    // Delete a schedule
    @GetMapping("/delete/{scheduleId}")
    public String deleteSchedule(@PathVariable int movieId, @PathVariable int scheduleId) {
        Schedule schedule = scheduleService.getScheduleById(scheduleId);
        if (schedule == null) {
            throw new RuntimeException("Schedule not found with id: " + scheduleId);
        }
        scheduleService.deleteSchedule(scheduleId);
        return "redirect:/admin/movies/" + movieId + "/schedules";
    }
}
