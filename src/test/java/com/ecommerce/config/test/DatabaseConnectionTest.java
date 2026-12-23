package com.ecommerce.config.test;

import com.ecommerce.config.RootConfig;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.jdbc.core.JdbcTemplate;

import java.sql.Date;

public class DatabaseConnectionTest {
    public static void main(String[] args) {
        try(AnnotationConfigApplicationContext context = new AnnotationConfigApplicationContext(RootConfig.class)) {
            JdbcTemplate jdbcTemplate = context.getBean(JdbcTemplate.class);

            Date currentDate = jdbcTemplate.queryForObject("SELECT SYSDATE FROM DUAL", Date.class);

            System.out.println("Oracle Connection Success");
            System.out.println("Oracle Current Date : "+currentDate);
        }
    }
}
