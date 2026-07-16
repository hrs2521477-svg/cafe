package com.example.demo.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.IdClass;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "menu_ingredient")
@IdClass(MenuIngredientId.class)
@Getter
@Setter
public class MenuIngredient {

    @Id
    @Column(name = "menu_id")
    private Integer menuId;

    @Id
    @Column(name = "ingredient_id")
    private Integer ingredientId;

    @Column(name = "quantity")
    private Integer quantity;
}