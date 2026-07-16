package com.example.demo;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseBody;

import com.example.demo.entity.Ingredient;
import com.example.demo.entity.InventoryHistory;
import com.example.demo.entity.Menu;
import com.example.demo.entity.MenuIngredient;
import com.example.demo.repository.IngredientRepository;
import com.example.demo.repository.InventoryHistoryRepository;
import com.example.demo.repository.MenuIngredientRepository;
import com.example.demo.repository.MenuRepository;
import com.example.demo.service.OrderService;


@Controller
public class MenuController {

    @Autowired
    private MenuRepository menuRepository;

    @Autowired
    private OrderService orderService;
    
    @Autowired
    private InventoryHistoryRepository inventoryHistoryRepository;
    
    @Autowired
    private MenuIngredientRepository menuIngredientRepository;
    
    @Autowired
    private IngredientRepository ingredientRepository;

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @GetMapping("/menu")
    public String menu(Model model) {

        model.addAttribute(
                "menus",
                menuRepository.findAll());

        return "menu";
    }

    @GetMapping("/menu/{category}")
    public String menuByCategory(
            @PathVariable String category,
            Model model) {

        model.addAttribute(
                "menus",
                menuRepository.findByCategory(category));

        return "menu";
    }

    @GetMapping("/cart")
    public String cart() {
        return "cart";
    }

    @GetMapping("/staff")
    public String staff(Model model) {

        model.addAttribute(
                "orderItems",
                orderService.findAll()
        );
        
        model.addAttribute(
                "ingredients",
                ingredientRepository.findAll()
        );
        
        Map<String, Integer> makeCounts =
                new HashMap<>();

        for(Menu menu : menuRepository.findAll()) {

            List<MenuIngredient> ingredients =
                    menuIngredientRepository
                    .findByMenuId(menu.getId());

            int maxMakeCount = Integer.MAX_VALUE;

            for(MenuIngredient mi : ingredients) {

                Ingredient stock =
                        ingredientRepository
                        .findById(mi.getIngredientId())
                        .orElseThrow();

                int possible =
                        stock.getStockQuantity()
                        / mi.getQuantity();

                maxMakeCount =
                        Math.min(maxMakeCount, possible);
            }

            makeCounts.put(
                    menu.getName(),
                    maxMakeCount);
        }

        model.addAttribute(
                "makeCounts",
                makeCounts
        );

        return "staff";
    }
    
    @PostMapping("/complete-order")
    @ResponseBody
    public Map<String,Integer> completeOrder(
            @RequestBody Map<String,Object> data) {

        String menuName =
                (String)data.get("name");

        Integer count =
                ((Number)data.get("count"))
                .intValue();

        Menu menu =
                menuRepository.findByName(menuName);
        
        List<MenuIngredient> ingredients =
        		menuIngredientRepository
        		.findByMenuId(menu.getId());

        for (MenuIngredient ingredient : ingredients) {
        	
        	Ingredient stock =
        	        ingredientRepository.findById(
        	                ingredient.getIngredientId()
        	        ).orElseThrow();
        	
        	stock.setStockQuantity(
        	        stock.getStockQuantity()
        	        - (ingredient.getQuantity() * count)
        	);
        	
        	ingredientRepository.save(stock);

            InventoryHistory history =
                    new InventoryHistory();

            history.setIngredientId(
                    ingredient.getIngredientId());

            history.setQuantityChange(
                    -ingredient.getQuantity() * count);

            history.setChangeType("SALE");

            history.setCreatedAt(
                    LocalDateTime.now());

            inventoryHistoryRepository.save(history);
        }
        
        Map<String,Integer> makeCounts =
                new HashMap<>();

        for(Menu m : menuRepository.findAll()) {

            List<MenuIngredient> menuIngredients =
                    menuIngredientRepository
                    .findByMenuId(m.getId());

            int maxMakeCount = Integer.MAX_VALUE;

            for(MenuIngredient mi : menuIngredients) {

                Ingredient stock =
                        ingredientRepository
                        .findById(mi.getIngredientId())
                        .orElseThrow();

                int possible =
                        stock.getStockQuantity()
                        / mi.getQuantity();

                maxMakeCount =
                        Math.min(maxMakeCount, possible);
            }

            makeCounts.put(
                    m.getName(),
                    maxMakeCount
            );
        }

        return makeCounts;
    }
}