package y2s1.pgno148.movie_reservation_system.food.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import y2s1.pgno148.movie_reservation_system.food.dto.FoodDTOs;
import y2s1.pgno148.movie_reservation_system.food.services.FoodService;
import y2s1.pgno148.movie_reservation_system.user.model.User;

import java.util.List;

@Controller
@RequestMapping("/admin/food")
public class AdminFoodController {

    @Autowired
    private FoodService foodService;

    // ✅ Display all food items (Admin Dashboard)
    @GetMapping
    public String listFood(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        model.addAttribute("loggedInUser", loggedInUser);
        model.addAttribute("foods", foodService.getAllFoods());
        return "food/admin_dashboard";
    }

    // ✅ Search food by name
    @GetMapping("/search")
    public String searchFood(@RequestParam("query") String query, HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        List<FoodDTOs.FoodListItem> foods;
        if (query != null && !query.isBlank()) {
            foods = foodService.findByNameContainingIgnoreCase(query);
        } else {
            foods = foodService.getAllFoods();
        }

        model.addAttribute("foods", foods);
        model.addAttribute("searchQuery", query);
        model.addAttribute("loggedInUser", loggedInUser);

        return "food/admin_dashboard"; // same JSP as list
    }


    // ✅ Add new food
    @PostMapping("/add")
    public String addFood(@ModelAttribute FoodDTOs.CreateFoodRequest request,
                          HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        try {
            foodService.createFood(request);
            return "redirect:/admin/food?success=Food item added successfully";
        } catch (Exception e) {
            return "redirect:/admin/food?error=Failed to add food item: " + e.getMessage();
        }
    }

    // ✅ Edit food form
    @GetMapping("/{id}/edit")
    public String editFoodForm(@PathVariable Long id, HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        try {
            model.addAttribute("food", foodService.getFoodById(id));
            model.addAttribute("loggedInUser", loggedInUser);
            return "food/food_management/edit_food";
        } catch (Exception e) {
            return "redirect:/admin/food?error=Failed to load food item: " + e.getMessage();
        }
    }

    // ✅ Update food
    @PostMapping("/update")
    public String updateFood(
            @RequestParam("id") Long id,           // get ID from hidden input
            @RequestParam("name") String name,
            @RequestParam("price") Double price,
            @RequestParam("description") String description,
            @RequestParam("imageUrl") String imageUrl,
            HttpSession session) {

        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        try {
            FoodDTOs.UpdateFoodRequest request = new FoodDTOs.UpdateFoodRequest();
            request.setName(name);
            request.setPrice(price);
            request.setDescription(description);
            request.setImageUrl(imageUrl);

            foodService.updateFood(id, request);
            return "redirect:/admin/food?success=Food item updated successfully";
        } catch (Exception e) {
            return "redirect:/admin/food?error=Failed to update food item: " + e.getMessage();
        }
    }




    // ✅ Delete food (soft delete)
    @GetMapping("/{id}/delete")
    public String deleteFood(@PathVariable Long id, HttpSession session) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
            return "redirect:/login";
        }

        try {
            foodService.deleteFood(id);
            return "redirect:/admin/food?success=Food item deleted successfully";
        } catch (Exception e) {
            return "redirect:/admin/food?error=Failed to delete food item: " + e.getMessage();
        }
    }

}
