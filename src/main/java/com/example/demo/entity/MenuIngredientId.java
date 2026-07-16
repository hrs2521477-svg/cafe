package com.example.demo.entity;

import java.io.Serializable;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class MenuIngredientId implements Serializable {

    private Integer menuId;

    private Integer ingredientId;
}