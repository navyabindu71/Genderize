package io.genderize;

import org.junit.Test;
import org.openqa.selenium.*;
import org.openqa.selenium.chrome.ChromeDriver;

public class Gender {
    @Test
    public void test() throws InterruptedException {
        WebDriver driver = new ChromeDriver();
        driver.get("https://genderize.io/");
        driver.manage().window().maximize();

        String[] names = {"peter", "lois", "stewie"};

        for (String name : names) {
            WebElement firstName = driver.findElement(By.id("trial-input"));
            firstName.clear();
            Thread.sleep(2000);
            firstName.sendKeys(name);
            firstName.sendKeys(Keys.ENTER);
            Thread.sleep(2000);

            WebElement resultElement = driver.findElement(By.xpath("//*[@id=\"genderize\"]/main/div[1]/div[1]/div/p"));
            String result = resultElement.getText();
            System.out.println("Name: " + name + " => " + result);
        }

    }

    }
