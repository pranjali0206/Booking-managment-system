package models;

import java.sql.Connection;
import java.sql.Date;
import java.sql.Timestamp;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import org.jasypt.util.password.StrongPasswordEncryptor;

import utils.DBConnect;

public class Multiplex {
    // ---- Field Summery -----------------
    static StrongPasswordEncryptor spe = new StrongPasswordEncryptor();

    private Integer multiplexId;
    private String name;
    private String manager;
    private String email;
    private String password;
    private City city;
    private String address;
    private String contact;
    private Timestamp addedOn;
    private Status status;
    private User user;
    private Integer screens;  
    private String pic;  
    
    // Constructor Summary  --------------------------
    public Multiplex() {

    }    
    
    public Multiplex(String email, String password) {
        this.email = email;
        this.password = password;
    }

    public Multiplex(String name, String manager, String email, String password, City city, String address,
        String contact, User user) {
        this.name = name;
        this.manager = manager;
        this.email = email;
        this.password = password;
        this.city = city;
        this.address = address;
        this.contact = contact;
        this.user = user;
    }    

    public Multiplex(Integer multiplexId, String name, String manager, String email, String password, City city,
            String address, String contact, Timestamp addedOn, Status status, User user, Integer screens, String pic) {
        this.multiplexId = multiplexId;
        this.name = name;
        this.manager = manager;
        this.email = email;
        this.password = password;
        this.city = city;
        this.address = address;
        this.contact = contact;
        this.addedOn = addedOn;
        this.status = status;
        this.user = user;
        this.screens = screens;
        this.pic = pic;
    }

    
    // Other Metods -----------------------------
    public void updateScreenCount() {
        try {
            Connection con = DBConnect.getConnection();

            String query = "update multiplexes set screens=screens+1 where multiplex_id=?";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, multiplexId);

            ps.executeUpdate();
        } catch(SQLException e) {
            e.printStackTrace();
        }
    }
    
    public boolean signinManager() {
        boolean flag = false;

        try {
            Connection con = DBConnect.getConnection();

            String query = "select * from multiplexes as m inner join cities as c inner join states as s where email=? and m.city_id=c.city_id and c.state_id=s.state_id";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();
            if(rs.next()) {
                if(spe.checkPassword(password, rs.getString("password"))) {
                    multiplexId = rs.getInt("multiplex_id");
                    name = rs.getString("name");
                    manager = rs.getString("manager");
                    city = new City(rs.getInt("city_id"), rs.getString("city"), new State(rs.getInt("state_id"), rs.getString("state")));
                    address = rs.getString("address");
                    contact = rs.getString("contact");
                    addedOn = rs.getTimestamp("added_on");
                    status = new Status(rs.getInt("status_id"));
                    user = new User(rs.getInt("user_id"));
                    screens = rs.getInt("screens");
                    pic = rs.getString("pic");

                    flag = true;
                }
            }
        } catch(SQLException e) {
            e.printStackTrace();
        } 

        return flag;
    }

    public static ArrayList<Multiplex> collectAllMultiplexes(User user) {
        ArrayList<Multiplex> multiplexes = new ArrayList<>();

        try {
            Connection con = DBConnect.getConnection();

            String query = "select * from multiplexes as m inner join cities as c inner join states as s " 
                            + "where m.city_id=c.city_id and c.state_id=s.state_id and user_id=? order by added_on desc";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, user.getUserId());

            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                multiplexes.add(new Multiplex(rs.getInt("multiplex_id"), rs.getString("name"), rs.getString("manager"), rs.getString("email"), rs.getString("password"), new City(rs.getInt("city_id"), rs.getString("city"), new State(rs.getInt("state_id"), rs.getString("state"))), rs.getString("address"), rs.getString("contact"), rs.getTimestamp("added_on"), new Status(rs.getInt("status_id")), user, rs.getInt("screens"), rs.getString("pic")));
            } 
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return multiplexes;
    }

    public boolean saveMultiplex() {
        boolean flag = false;

        Connection con = DBConnect.getConnection();
        
        try {
            String query = "insert into multiplexes (name,manager,email,password,contact,address," 
                            + "city_id,user_id,added_on) value (?,?,?,?,?,?,?,?,?)";   
            
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, name);
            ps.setString(2, manager);
            ps.setString(3, email);
            ps.setString(4, spe.encryptPassword(password));
            ps.setString(5, contact);
            ps.setString(6, address);
            ps.setInt(7, city.getCityId());
            ps.setInt(8, user.getUserId());
            // ps.setDate(9, new java.sql.Date(new java.util.Date().getTime()));
            // ps.setDate(9, new Date(new java.util.Date().getTime()));
            ps.setTimestamp(9, new Timestamp(System.currentTimeMillis()));

            int result = ps.executeUpdate();
            if(result == 1)
                flag = true;

            con.close();
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return flag;
    }


    // Getter-Setters --------------------------------
    public Integer getMultiplexId() {
        return multiplexId;
    }
    public void setMultiplexId(Integer multiplexId) {
        this.multiplexId = multiplexId;
    }
    public String getName() {
        return name;
    }
    public void setName(String name) {
        this.name = name;
    }
    public String getManager() {
        return manager;
    }
    public void setManager(String manager) {
        this.manager = manager;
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
    public String getAddress() {
        return address;
    }
    public void setAddress(String address) {
        this.address = address;
    }
    public String getContact() {
        return contact;
    }
    public void setContact(String contact) {
        this.contact = contact;
    }
    public Status getStatus() {
        return status;
    }
    public void setStatus(Status status) {
        this.status = status;
    }
    public User getUser() {
        return user;
    }
    public void setUser(User user) {
        this.user = user;
    }
    public Integer getScreens() {
        return screens;
    }
    public void setScreens(Integer screens) {
        this.screens = screens;
    }

    public Timestamp getAddedOn() {
        return addedOn;
    }

    public void setAddedOn(Timestamp addedOn) {
        this.addedOn = addedOn;
    }

    public String getPic() {
        return pic;
    }

    public void setPic(String pic) {
        this.pic = pic;
    }    
    
}
