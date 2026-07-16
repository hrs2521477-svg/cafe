package com.example.demo.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.example.demo.entity.InventoryHistory;

@Repository
public interface InventoryHistoryRepository
        extends JpaRepository<InventoryHistory, Long> {

}