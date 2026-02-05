package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import org.jasypt.util.password.StrongPasswordEncryptor;

import utils.DBConnect;

public class User {
    private Integer userId;
    private String name;
    private String email;
    private String password;
    private City city;
    private String contact;
    private String profilePic;
    private Status status;
    private String activationCode;
    private UserType userType;  
    
    static StrongPasswordEncryptor spe = new StrongPasswordEncryptor();

    public User(String name, String email, String password, City city, String contact, UserType userType) {
        this.name = name;
        this.email = email;
        this.password = password;
        this.city = city;
        this.contact = contact;
        this.userType = userType;
    }

    public User(Integer userId) {
        this.userId = userId;
    }

    public User(String email, String password) {
        this.email = email;
        this.password = password;
    }
    
    public void signinUser() {
        status = new Status(-1); // -1 = no account with the given email...

        try {
            Connection con = DBConnect.getConnection();

            String query = "select * from users where email=?";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            System.out.println(ps);
            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                if(spe.checkPassword(password, rs.getString("password"))) {
                    name = rs.getString("name");
                    status = new Status(rs.getInt("status_id"));                    
                    userId = rs.getInt("user_id");
                    city = new City(rs.getInt("city_id"));
                    contact = rs.getString("contact");
                    profilePic = rs.getString("profile_pic");   
                    userType = new UserType(rs.getInt("user_type_id"));   
                } else {
                    status = new Status(0); // password mismatched...
                }
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }
    }

    public boolean saveUser() {
        boolean flag = false;

        try {
            Connection con =  DBConnect.getConnection();
            if(con != null) {
                String query = "insert into users (name,email,password,contact,city_id,user_type_id) value (?,?,?,?,?,?)";
            
                PreparedStatement ps = con.prepareStatement(query, PreparedStatement.RETURN_GENERATED_KEYS);
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, spe.encryptPassword(password));
                ps.setString(4, contact);
                ps.setInt(5, city.getCityId());
                ps.setInt(6, userType.getUserTypeId());
                int res = ps.executeUpdate();

                if(res == 1) {
                    flag = true;
                    ResultSet rs = ps.getGeneratedKeys();
                    if(rs.next()) {
                        userId = rs.getInt(1);
                    }
                } 
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return flag;
    }

    public Integer getUserId() {
        return userId;
    }
    public void setUserId(Integer userId) {
        this.userId = userId;
    }
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }
    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }
    public String getPassword() {
        return password;
    }
    public void setPassword(String password) {
        this.password = password;
    }
    public City getCity() {
        return city;
    }
    public void setCity(City city) {
        this.city = city;
    }
    public String getContact() {
        return contact;
    }
    public void setContact(String contact) {
        this.contact = contact;
    }
    public String getProfilePic() {
        return profilePic;
    }
    public void setProfilePic(String profilePic) {
        this.profilePic = profilePic;
    }
    public Status getStatus() {
        return status;
    }
    public void setStatus(Status status) {
        this.status = status;
    }
    public String getActivationCode() {
        return activationCode;
    }
    public void setActivationCode(String activationCode) {
        this.activationCode = activationCode;
    }
    public UserType getUserType() {
        return userType;
    }
    public void setUserType(UserType userType) {
        this.userType = userType;
    }
    
}
