package y2s1.pgno148.movie_reservation_system.seat.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import y2s1.pgno148.movie_reservation_system.seat.model.HallSeatLayout;
import y2s1.pgno148.movie_reservation_system.seat.model.SeatCategory;
import y2s1.pgno148.movie_reservation_system.seat.service.SeatService;
import y2s1.pgno148.movie_reservation_system.user.model.User;

import java.util.List;

@Controller
@RequestMapping("/admin/seats")
public class AdminSeatController {

    private final SeatService seatService;

    public AdminSeatController(SeatService seatService) {
        this.seatService = seatService;
    }

    // Redirect root /admin/seats to layouts list
    @GetMapping({"", "/"})
    public String redirectToLayouts() {
        return "redirect:/admin/seats/layouts";
    }

    // List all layouts
    @GetMapping("/layouts")
    public String viewLayouts(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }
        model.addAttribute("layouts", seatService.getAllLayouts());
        model.addAttribute("loggedInUser", loggedInUser);
        return "seat/admin/seat-layout"; // /WEB-INF/views/seat/admin/seat-layout.jsp
    }

    // Show form to add new layout
    @GetMapping("/layouts/add")
    public String addLayoutForm(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }
        model.addAttribute("loggedInUser", loggedInUser);
        model.addAttribute("layout", null); // empty layout for form
        return "seat/admin/seat-layout-form"; // /WEB-INF/views/seat/admin/seat-layout-form.jsp
    }

    // Save new layout
    @PostMapping("/layouts/save")
    public String saveLayout(
            @RequestParam String layoutName,
            @RequestParam(required = false) String description,
            @RequestParam int rows,
            @RequestParam int columns,
            @RequestParam int totalSeats,
            @RequestParam(required = false) List<String> categoryName,
            @RequestParam(required = false) List<Double> categoryPrice,
            HttpSession session) {

        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        HallSeatLayout layout = seatService.createLayout(layoutName, description, rows, columns, totalSeats);

        if (categoryName != null && categoryPrice != null) {
            for (int i = 0; i < categoryName.size(); i++) {
                if (!categoryName.get(i).isEmpty() && categoryPrice.get(i) != null) {
                    SeatCategory category = new SeatCategory();
                    category.setCategoryName(categoryName.get(i));
                    category.setPriceLKR(categoryPrice.get(i));
                    category.setLayout(layout);
                    seatService.saveCategory(category);
                }
            }
        }

        return "redirect:/admin/seats/layouts?success=Layout created successfully";
    }

    // Edit layout form
    @GetMapping("/layouts/edit/{id}")
    public String editLayoutForm(@PathVariable int id, HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        HallSeatLayout layout = seatService.getLayoutById(id);
        if (layout == null) {
            return "redirect:/admin/seats/layouts?error=Layout not found";
        }

        model.addAttribute("layout", layout);
        model.addAttribute("loggedInUser", loggedInUser);
        return "seat/admin/seat-layout-form";
    }

    // Update layout
    @PostMapping("/layouts/update")
    public String updateLayout(
            @RequestParam int layoutId,
            @RequestParam String layoutName,
            @RequestParam(required = false) String description,
            @RequestParam int rows,
            @RequestParam int columns,
            @RequestParam int totalSeats,
            @RequestParam(required = false) List<String> categoryName,
            @RequestParam(required = false) List<Double> categoryPrice,
            HttpSession session) {

        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        HallSeatLayout updatedLayout = new HallSeatLayout();
        updatedLayout.setLayoutId(layoutId);
        updatedLayout.setLayoutName(layoutName);
        updatedLayout.setDescription(description);
        updatedLayout.setRows(rows);
        updatedLayout.setColumns(columns);
        updatedLayout.setTotalSeats(totalSeats);

        seatService.updateLayout(updatedLayout);
        seatService.deleteCategoriesByLayoutId(layoutId);

        if (categoryName != null && categoryPrice != null) {
            for (int i = 0; i < categoryName.size(); i++) {
                if (!categoryName.get(i).isEmpty() && categoryPrice.get(i) != null) {
                    SeatCategory category = new SeatCategory();
                    category.setCategoryName(categoryName.get(i));
                    category.setPriceLKR(categoryPrice.get(i));
                    category.setLayout(updatedLayout);
                    seatService.saveCategory(category);
                }
            }
        }

        return "redirect:/admin/seats/layouts?success=Layout updated successfully";
    }

    // Delete layout
    @GetMapping("/layouts/delete/{id}")
    public String deleteLayout(@PathVariable int id, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        seatService.deleteLayout(id);
        return "redirect:/admin/seats/layouts?success=Layout deleted successfully";
    }
}

