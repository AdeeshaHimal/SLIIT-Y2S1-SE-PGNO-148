package y2s1.pgno148.movie_reservation_system.user.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import y2s1.pgno148.movie_reservation_system.user.model.User;
import y2s1.pgno148.movie_reservation_system.user.service.AdminService;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/admin")
public class AdminController {

    private final AdminService adminService;

    public AdminController(AdminService adminService) { this.adminService = adminService; }

    @GetMapping("/users")
    public String filterUsers(
            @RequestParam(value = "role", required = false, defaultValue = "all") String role,
            @RequestParam(value = "query", required = false) String query,
            Model model,
            HttpSession session) {

        User admin = (User) session.getAttribute("loggedInUser");
        if (admin == null || !"ADMIN".equalsIgnoreCase(admin.getRole())) {
            return "redirect:/login";
        }

        List<User> users;

        if (query != null && !query.isEmpty()) {
            users = adminService.searchUsers(query);
            if (!"all".equalsIgnoreCase(role)) {
                users.removeIf(u -> !u.getRole().equalsIgnoreCase(role));
            }
        } else {
            users = adminService.getUsersByRole(role);
        }

        model.addAttribute("users", users);
        model.addAttribute("selectedRole", role);
        model.addAttribute("searchQuery", query != null ? query : "");
        model.addAttribute("loggedInUser", admin);

        return "user/admin-user-control";
    }




    @GetMapping("/users/search")
    public String searchUsers(@RequestParam("query") String query,
                              @RequestParam(value = "role", required = false, defaultValue = "all") String role,
                              Model model, HttpSession session) {

        User admin = (User) session.getAttribute("loggedInUser");
        if (admin == null || !"ADMIN".equalsIgnoreCase(admin.getRole())) {
            return "redirect:/login";
        }

        // Search users by query and role
        List<User> users = adminService.searchUsers(query); // or filter by role too if needed

        model.addAttribute("users", users);
        model.addAttribute("selectedRole", role);
        model.addAttribute("searchQuery", query);

        return "user/admin-user-control"; // ✅ return the modern JSP
    }


//    @GetMapping("/users/create")
//    public String showCreate(Model model) { model.addAttribute("user", new User()); return "user/create"; }

    @GetMapping("/users/create")
    public String redirectToUsersModal() {
        return "redirect:/admin/users?openCreateModal=true";
    }

    @PostMapping("/users/create")
    public String createUser(@ModelAttribute User user,
                             @RequestParam String confirmPassword,
                             RedirectAttributes redirectAttributes) {
        try {
            adminService.createUser(user, confirmPassword);
            redirectAttributes.addFlashAttribute("success", "User created!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/users"; // <-- updated redirect to Users page
    }


    @PostMapping("/users/delete")
    public String deleteUser(@RequestParam Long id, RedirectAttributes redirectAttributes) {
        try {
            adminService.deleteUser(id);
            redirectAttributes.addFlashAttribute("success", "User deleted");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/users";
    }

    @GetMapping("/users/edit/{id}")
    public String editUser(@PathVariable Long id, Model model) {
        Optional<User> userOpt = adminService.findUserById(id);
        if (userOpt.isEmpty()) return "redirect:/admin";
        model.addAttribute("user", userOpt.get());
        return "user/edit_user";
    }

    @PostMapping("/users/edit")
    public String updateUser(@ModelAttribute User user, RedirectAttributes redirectAttributes) {
        try {
            adminService.updateUser(user);
            redirectAttributes.addFlashAttribute("success", "User updated!");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }
        return "redirect:/admin/users";
    }
}
