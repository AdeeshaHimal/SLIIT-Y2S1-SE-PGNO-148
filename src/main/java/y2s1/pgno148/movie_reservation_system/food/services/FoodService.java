package y2s1.pgno148.movie_reservation_system.food.services;

import y2s1.pgno148.movie_reservation_system.food.dto.FoodDTOs;
import y2s1.pgno148.movie_reservation_system.food.models.FoodModel;
import y2s1.pgno148.movie_reservation_system.food.repos.FoodRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class FoodService {

    @Autowired
    private FoodRepo foodRepo;

    public FoodDTOs.FoodResponse createFood(FoodDTOs.CreateFoodRequest request) {

        FoodModel food = new FoodModel(request.getName(), request.getPrice(), request.getDescription(), request.getImageUrl());
        FoodModel savedFood = foodRepo.save(food);
        return convertToFoodResponse(savedFood);
    }

    public List<FoodDTOs.FoodListItem> getAllFoods() {
        List<FoodModel> foods = foodRepo.findAllActiveFoods();
        return foods.stream().map(this::convertToFoodListItem).collect(Collectors.toList());
    }

    public List<FoodDTOs.FoodListItem> findByNameContainingIgnoreCase(String query) {
        List<FoodModel> foods = foodRepo.findByNameContainingIgnoreCaseAndDeleteStatusFalse(query);
        return foods.stream().map(this::convertToFoodListItem).collect(Collectors.toList());
    }


    public FoodDTOs.FoodResponse getFoodById(Long id) {
        FoodModel food = foodRepo.findByIdAndDeleteStatusFalse(id).orElseThrow();
        return convertToFoodResponse(food);
    }

    public FoodDTOs.FoodResponse updateFood(Long id, FoodDTOs.UpdateFoodRequest request) {
        FoodModel food = foodRepo.findByIdAndDeleteStatusFalse(id).orElseThrow();
        food.setName(request.getName());
        food.setPrice(request.getPrice());
        food.setDescription(request.getDescription());
        food.setImageUrl(request.getImageUrl());
        FoodModel updatedFood = foodRepo.save(food);
        return convertToFoodResponse(updatedFood);
    }

    public void deleteFood(Long id) {
        FoodModel food = foodRepo.findByIdAndDeleteStatusFalse(id).orElseThrow();
        food.setDeleteStatus(true);
        foodRepo.save(food);
    }

    private FoodDTOs.FoodResponse convertToFoodResponse(FoodModel food) {
        FoodDTOs.FoodResponse response = new FoodDTOs.FoodResponse();
        response.setId(food.getId());
        response.setName(food.getName());
        response.setPrice(food.getPrice());
        response.setDescription(food.getDescription());
        response.setImageUrl(food.getImageUrl());
        response.setCreatedAt(food.getCreatedAt());
        response.setUpdatedAt(food.getUpdatedAt());
        return response;
    }

    private FoodDTOs.FoodListItem convertToFoodListItem(FoodModel food) {
        FoodDTOs.FoodListItem item = new FoodDTOs.FoodListItem();
        item.setId(food.getId());
        item.setName(food.getName());
        item.setPrice(food.getPrice());
        item.setImageUrl(food.getImageUrl());
        item.setDescription(food.getDescription());
        return item;
    }
}