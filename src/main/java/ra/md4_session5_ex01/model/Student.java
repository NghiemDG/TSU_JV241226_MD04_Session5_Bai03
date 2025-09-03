package ra.md4_session5_ex01.model;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDate;

@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
public class Student {
    private int id;
    private String studentName;
    private String email;
    @DateTimeFormat(pattern="yyyy-MM-dd")
    private LocalDate birthday;
    private float avgMark;
}
