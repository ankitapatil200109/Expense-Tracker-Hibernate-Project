package com.db;

import java.util.Properties;
import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;
import org.hibernate.service.ServiceRegistry;
import org.hibernate.boot.registry.StandardServiceRegistryBuilder;

import com.entity.Expenses;
import com.entity.Register;

public class HibbernateUtil {

    private static SessionFactory sessionFactory;

    public static SessionFactory getSessionFactory() {
        if (sessionFactory == null) {
            try {
                // Create Configuration instance
                Configuration configuration = new Configuration();

                // Create a Properties object
                Properties properties = new Properties();
                properties.put("hibernate.connection.driver_class", "com.mysql.cj.jdbc.Driver");
                properties.put("hibernate.connection.url", "jdbc:mysql://localhost:3306/expensetracker");
                properties.put("hibernate.connection.username", "root");
                properties.put("hibernate.connection.password", "root");
                properties.put("hibernate.dialect", "org.hibernate.dialect.MySQL8Dialect");
                properties.put("hibernate.hbm2ddl.auto", "update");
                properties.put("hibernate.show_sql", "true");
                properties.put("hibernate.format_sql", "true");

                // Add properties to configuration
                configuration.addProperties(properties);

                // Add annotated classes
                configuration.addAnnotatedClass(Register.class);
                configuration.addAnnotatedClass(Expenses.class);

                // Build ServiceRegistry
                ServiceRegistry serviceRegistry =
                        new StandardServiceRegistryBuilder().applySettings(configuration.getProperties()).build();

                // Build SessionFactory
                sessionFactory = configuration.buildSessionFactory(serviceRegistry);
                System.out.println("✅ Hibernate SessionFactory created successfully!");

            } catch (Exception e) {
                e.printStackTrace();
                System.out.println("❌ Error creating SessionFactory: " + e.getMessage());
            }
        }
        return sessionFactory;
    }

    public static void shutdown() {
        if (sessionFactory != null) {
            sessionFactory.close();
        }
    }
}
