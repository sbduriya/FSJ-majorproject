package model;

public class Course {

    private int id;
    private String title;
    private String description;
    private String duration;
    private String image;

    // Empty Constructor
    public Course() {

    }

    // Constructor with Parameters
    public Course(int id, String title, String description,
                  String duration, String image) {

        this.id = id;
        this.title = title;
        this.description = description;
        this.duration = duration;
        this.image = image;
    }

    // Getter and Setter for id

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // Getter and Setter for title

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    // Getter and Setter for description

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    // Getter and Setter for duration

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }

    // Getter and Setter for image

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
    }
}