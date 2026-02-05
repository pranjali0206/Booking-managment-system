package models;

public class UserType {
    public static final int AUDIENCE = 1;  
    public static final int PRODUCER = 2;  
    public static final int MULTIPLEX_COMPANY = 3;  
    public static final int MULTIPLEX_MANAGER = 4;  

    private Integer userTypeId;
    private String type;

    public UserType() {
        super();
    }

    public UserType(Integer userTypeId, String type) {
        super();

        this.userTypeId = userTypeId;
        this.type = type;
    }
    
    public UserType(Integer userTypeId) {
        super();

        this.userTypeId = userTypeId;
    }

    public void setUserTypeId(Integer userTypeId) {
        this.userTypeId = userTypeId;
    }

    public Integer getUserTypeId() {
        return userTypeId;
    }

    public void setType(String type) {
        this.type = type;
    }

    public String getType() {
        return type;
    }
}