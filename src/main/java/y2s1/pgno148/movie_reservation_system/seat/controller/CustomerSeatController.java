package y2s1.pgno148.movie_reservation_system.seat.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import y2s1.pgno148.movie_reservation_system.seat.model.HallSeatLayout;
import y2s1.pgno148.movie_reservation_system.seat.model.CustomerSeat;
import y2s1.pgno148.movie_reservation_system.seat.model.SeatCategory;
import y2s1.pgno148.movie_reservation_system.seat.service.CustomerSeatService;
import y2s1.pgno148.movie_reservation_system.seat.service.SeatService;
import y2s1.pgno148.movie_reservation_system.movie.model.Schedule;
import y2s1.pgno148.movie_reservation_system.movie.service.ScheduleService;

import java.util.*;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/customer/seats")
public class CustomerSeatController {

    private final CustomerSeatService customerSeatService;
    private final SeatService seatService;
    private final ScheduleService scheduleService;

    public CustomerSeatController(CustomerSeatService customerSeatService,
                                  SeatService seatService,
                                  ScheduleService scheduleService) {
        this.customerSeatService = customerSeatService;
        this.seatService = seatService;
        this.scheduleService = scheduleService;
    }

    // Show seat selection page
    @GetMapping("/select/{scheduleId}")
    public String selectSeats(@PathVariable int scheduleId, Model model) {
        Schedule schedule = scheduleService.getScheduleById(scheduleId);
        if (schedule == null) {
            model.addAttribute("error", "Schedule not found.");
            return "seat/customer/select-seats";
        }

        HallSeatLayout layout = null;
        if (schedule.getLayout() != null) {
            layout = seatService.getLayoutById(schedule.getLayout().getLayoutId());
        }

        // booked seats for this schedule
        List<CustomerSeat> bookedSeats = customerSeatService.getBookedSeats(scheduleId);
        Set<Integer> bookedSet = bookedSeats.stream()
                .map(CustomerSeat::getSeatNumber)
                .collect(Collectors.toSet());

        // categories available for layout (may only contain names/prices)
        List<SeatCategory> categories = Collections.emptyList();
        if (layout != null) {
            categories = seatService.getSeatCategories(layout.getLayoutId());
        }

        // Build seats list (1 .. totalSeats). Use seatService to get per-seat price.
        List<Map<String, Object>> seats = new ArrayList<>();
        int totalSeats = (layout != null) ? layout.getTotalSeats() : 0;
        for (int i = 1; i <= totalSeats; i++) {
            Map<String, Object> seat = new HashMap<>();
            seat.put("seatNumber", i);
            // Determine price using SeatService (implementations of SeatService should handle this)
            double price = seatService.getSeatPrice(scheduleId, i);
            seat.put("price", price);

            // Category: pick a heuristic (first category if exists) — you can change this later
            String categoryName = (categories.isEmpty() ? "General" : categories.get(0).getCategoryName());
            seat.put("categoryName", categoryName);

            seat.put("booked", bookedSet.contains(i));
            seats.add(seat);
        }

        model.addAttribute("schedule", schedule);
        model.addAttribute("layout", layout);
        model.addAttribute("bookedSeats", bookedSeats);
        model.addAttribute("categories", categories);
        model.addAttribute("seats", seats);

        return "seat/customer/select-seats";
    }

    // Helper used by other controllers if needed
    public List<CustomerSeat> getBookedSeats(int scheduleId) {
        return customerSeatService.getBookedSeats(scheduleId);
    }

    /**
     * Build seats for schedule programmatically (used by other controllers)
     */
    public List<Map<String, Object>> getSeatsForSchedule(int scheduleId) {
        var layout = seatService.getLayoutByScheduleId(scheduleId);
        if (layout == null) return Collections.emptyList();

        List<SeatCategory> categories = seatService.getSeatCategories(layout.getLayoutId());
        Set<Integer> booked = getBookedSeats(scheduleId).stream()
                .map(CustomerSeat::getSeatNumber)
                .collect(Collectors.toSet());

        List<Map<String, Object>> seats = new ArrayList<>();
        for (int i = 1; i <= layout.getTotalSeats(); i++) {
            Map<String, Object> seat = new HashMap<>();
            seat.put("seatNumber", i);
            seat.put("price", seatService.getSeatPrice(scheduleId, i));
            seat.put("categoryName", categories.isEmpty() ? "General" : categories.get(0).getCategoryName());
            seat.put("booked", booked.contains(i));
            seats.add(seat);
        }
        return seats;
    }

    // NOTE: booking POST mapping intentionally left in BookingController to avoid mapping conflicts.
}
