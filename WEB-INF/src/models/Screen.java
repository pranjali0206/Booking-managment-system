package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import utils.DBConnect;

public class Screen {
    private Integer screenId;
    private Multiplex multiplex;
    private String label;
    private Integer capacity;

    public Screen() {

    }

    public Screen(Integer screenId) {
        this.screenId = screenId;
    }

    public Screen(String label, Multiplex multiplex) {
        this.label = label;
        this.multiplex = multiplex;
    }

    public void updateCapacity(Integer capacity) {
        try {
            Connection con = DBConnect.getConnection();

            String query = "update screens set capacity=capacity+? where screen_id=?";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, capacity);
            ps.setInt(2, screenId);

            ps.executeUpdate();
        } catch(SQLException e) {
            e.printStackTrace();
        }
    }

    public Screen(Integer screenId, Multiplex multiplex, String label, Integer capacity) {
        this.screenId = screenId;
        this.multiplex = multiplex;
        this.label = label;
        this.capacity = capacity;
    }

    public static ArrayList<Screen> collectAllScreens(Multiplex multiplex) {
        ArrayList<Screen> screens = new ArrayList<Screen>();

        try {
            Connection con = DBConnect.getConnection();

            String query = "select * from screens where multiplex_id=? order by screen_id";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setInt(1, multiplex.getMultiplexId());

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                screens.add(new Screen(rs.getInt("screen_id"), multiplex, rs.getString("label"), rs.getInt("capacity")));
            }

        } catch(SQLException e) {
            e.printStackTrace();
        }

        return screens;
    } 

    public int saveScreen() {
        int screenId = 0;

        try {
            Connection con = DBConnect.getConnection();

            String query = "insert into screens (multiplex_id,label) value (?,?)";

            PreparedStatement ps = con.prepareStatement(query, PreparedStatement.RETURN_GENERATED_KEYS);
            ps.setInt(1, multiplex.getMultiplexId());
            ps.setString(2, label);

            int res = ps.executeUpdate();
            if(res == 1) {
                ResultSet rs = ps.getGeneratedKeys();
                if(rs.next()) {
                    screenId = rs.getInt("screen_id");
                }
            }
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return screenId;
    }

    

    public Integer getScreenId() {
        return screenId;
    }
    public void setScreenId(Integer screenId) {
        this.screenId = screenId;
    }
    public Multiplex getMultiplex() {
        return multiplex;
    }
    public void setMultiplex(Multiplex multiplex) {
        this.multiplex = multiplex;
    }
    public String getLabel() {
        return label;
    }
    public void setLabel(String label) {
        this.label = label;
    }
    public Integer getCapacity() {
        return capacity;
    }
    public void setCapacity(Integer capacity) {
        this.capacity = capacity;
    }

    
}
