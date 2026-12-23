
package com.ecommerce.dao;

import com.ecommerce.entity.Admin;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class AdminDaoImpl implements AdminDao {

    private final JdbcTemplate jdbcTemplate;

    public AdminDaoImpl(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    @Override
    public Admin findByUsername(String username) {

        String sql = """
                SELECT
                    ADMIN_ID,
                    ADMIN_NAME,
                    USERNAME,
                    EMAIL,
                    PASSWORD,
                    STATUS,
                    CREATED_AT
                FROM ADMIN_USERS
                WHERE USERNAME = ?
                """;

        List<Admin> admins = jdbcTemplate.query(sql, (rs, rowNum) -> {

            Admin admin = new Admin();

            admin.setAdminId(rs.getInt("ADMIN_ID"));
            admin.setAdminName(rs.getString("ADMIN_NAME"));
            admin.setUsername(rs.getString("USERNAME"));
            admin.setEmail(rs.getString("EMAIL"));
            admin.setPassword(rs.getString("PASSWORD"));
            admin.setStatus(rs.getString("STATUS"));
            admin.setCreatedAt(rs.getTimestamp("CREATED_AT"));

            return admin;
        }, username);

        return admins.isEmpty() ? null : admins.get(0);
    }
}
