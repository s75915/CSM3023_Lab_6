/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package lab6.com;
import java.util.regex.*;

/**
 * Task 3: Create Records Constrained by Regular Expression in JSP
 * @author S75915 MOHD AZAMUDDIN BIN MAT YAMAN
 * @Date : 13 Mei 2026
 */

public class Book {
    private String stuid;
    private String stuname;
    private String stuprogram;

    public Book() {}

    // Getter and Setter with Regular Expression for stuid
    public String getStuid() { return stuid; }
    
    public void setStuid(String stuid) {
        // Regex: Starts with capital letters followed by numbers (e.g., ABC123)
        String regex = "^[A-Z]+\\d+$"; 
        if (Pattern.matches(regex, stuid)) {
            this.stuid = stuid;
        } else {
            this.stuid = "INVALID";
        }
    }

    public String getStuname() { return stuname; }
    public void setStuname(String stuname) { this.stuname = stuname; }

    public String getStuprogram() { return stuprogram; }
    public void setStuprogram(String stuprogram) { this.stuprogram = stuprogram; }
}