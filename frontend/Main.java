package frontend;

import backend.DatabaseConnection;
import backend.User;

public class Main {
    
    public static void main(String[] args) {
        try {
            printWelcomeBanner();
            
            DatabaseConnection dbConnection = DatabaseConnection.getInstance();
            
            if (!dbConnection.testConnection()) {
                ConsoleUI.printError("Failed to connect to database!");
                ConsoleUI.printError("Please check your database.properties file and ensure MySQL is running.");
                return;
            }
            
            runApplication();
            
            dbConnection.closeConnection();
            ConsoleUI.closeScanner();
            
        } catch (Exception e) {
            ConsoleUI.printError("Application Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
    
    private static void runApplication() {
        while (true) {
            User currentUser = LoginView.showWelcomeScreen();
            
            if (currentUser == null) {
                ConsoleUI.printInfo("Exiting application...");
                break;
            }
            
            if (currentUser.isAdmin()) {
                AdminMenu.showAdminDashboard(currentUser);
            } else if (currentUser.isStudent()) {
                StudentMenu.showStudentDashboard(currentUser);
            } else {
                ConsoleUI.printError("Unknown user role!");
            }
        }
    }
    
    private static void printWelcomeBanner() {
        System.out.println("\n");
        System.out.println("╔══════════════════════════════════════════════════════════╗");
        System.out.println("║                                                          ║");
        System.out.println("║           COLLEGE LOST & FOUND TRACKER SYSTEM            ║");
        System.out.println("║                                                          ║");
        System.out.println("║            Keep Track of Lost & Found Items              ║");
        System.out.println("║                                                          ║");
        System.out.println("║                       Version 1.0                        ║");
        System.out.println("║         Developed with Java & MySQL by Vishnupriyan      ║");
        System.out.println("║                                                          ║");
        System.out.println("╚══════════════════════════════════════════════════════════╝");
        System.out.println("\n");
    }
}
