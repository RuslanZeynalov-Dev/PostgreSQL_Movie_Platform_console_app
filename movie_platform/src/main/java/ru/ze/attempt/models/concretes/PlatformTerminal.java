package ru.ze.attempt.models.concretes;

import java.sql.ResultSet;
import java.util.Scanner;

public class PlatformTerminal {
    private Platform platform;
    public PlatformTerminal(Platform platform){
        this.platform=platform;
        startTerminal();
    }

    public void startTerminal(){
        Scanner scanner=new Scanner(System.in);
        String input="";

        while (!input.equals("exit")) {
            try {
                System.out.print(">");
                input = scanner.nextLine().toLowerCase();

                switch (input) {
                    case "show all" -> {
                        platform.showAll();
                    }
                    case "filter" -> {
                        System.out.print("Category: ");
                        String category = scanner.nextLine().trim();
                        System.out.print("year: ");
                        String year = scanner.nextLine();
                        platform.filter(category, year);
                    }
                    case "search" -> {
                        System.out.print("Name: ");
                        String name = scanner.nextLine().trim();
                        platform.search(name.replace("%", "\\%").replace("_", "\\_"));
                    }
                    default -> System.out.println("Wrong command");
                }
            }catch (Exception e){
                System.out.println(e);
            }
        }
    }



}
