package y2s1.pgno148.movie_reservation_system.user.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import y2s1.pgno148.movie_reservation_system.user.model.User;
import y2s1.pgno148.movie_reservation_system.user.UserException;
import y2s1.pgno148.movie_reservation_system.user.service.UserService;

@Controller
public class AuthController {

    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/login")
    public String showLogin() { return "user/login"; }

    @PostMapping("/login")
    public String login(@RequestParam String email,
                        @RequestParam String password,
                        HttpSession session,
                        RedirectAttributes redirectAttributes) {
        try {
            User user = userService.loginUser(email, password)
                    .orElseThrow(() -> new UserException("Invalid email or password"));

            // Store user in session
            session.setAttribute("loggedInUser", user);

            // Redirect based on role
            if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                return "redirect:/admin"; // Admin dashboard
            } else {
                return "redirect:/customer/movies"; // Customer movies page
            }

        } catch (UserException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/login";
        }
    }



    @GetMapping("/register")
    public String showRegister() { return "user/register"; }

    @PostMapping("/register")
    public String register(@RequestParam String name,
                           @RequestParam String email,
                           @RequestParam String password,
                           @RequestParam String confirmPassword,
                           @RequestParam String phone,
                           @RequestParam(required = false) boolean agreeToTerms,
                           RedirectAttributes redirectAttributes) {
        try {
            User user = new User();
            user.setName(name);
            user.setEmail(email);
            user.setPassword(password);
            user.setPhone(phone);

            userService.registerUser(user, confirmPassword, agreeToTerms);

            redirectAttributes.addFlashAttribute("success", "Registration successful!");
            return "redirect:/login";
        } catch (UserException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/register";
        }
    }
}
