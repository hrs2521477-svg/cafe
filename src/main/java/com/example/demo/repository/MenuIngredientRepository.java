package com.example.demo.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.demo.entity.MenuIngredient;
import com.example.demo.entity.MenuIngredientId;

@Repository
public interface MenuIngredientRepository
        extends JpaRepository<MenuIngredient, MenuIngredientId> {

    List<MenuIngredient> findByMenuId(Integer menuId);
}