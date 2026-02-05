package models;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import utils.DBConnect;

public class Level {
    private Integer levelId;
    private Screen screen;
    private String label;
    private Integer capacity;
    private Integer rows;
    private Integer columns;
    private String disabled;

    public Level() {

    }
    
    public Level(Screen screen, String label, Integer capacity, Integer rows, Integer columns, String disabled) {
        this.screen = screen;
        this.label = label;
        this.capacity = capacity;
        this.rows = rows;
        this.columns = columns;
        this.disabled = disabled;
    }    

    public Level(Integer levelId, Screen screen, String label, Integer capacity, Integer rows, Integer columns,
            String disabled) {
        this.levelId = levelId;
        this.screen = screen;
        this.label = label;
        this.capacity = capacity;
        this.rows = rows;
        this.columns = columns;
        this.disabled = disabled;
    }

    public static ArrayList<Level> collectAllLevels(Integer screenId) {
        ArrayList<Level> levels = new ArrayList<>();

        try {
            Connection con = DBConnect.getConnection();

            String query = "select * from levels where screen_id=? order by level_id";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, screenId);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
                levels.add(new Level(rs.getInt("level_id"), new Screen(rs.getInt("screen_id")), rs.getString("label"), rs.getInt("capacity"), rs.getInt("rowz"), rs.getInt("columns"), rs.getString("disabled")));
            }

        } catch(SQLException e) {
            e.printStackTrace();
        }

        return levels;
    }

    public boolean saveLevel() {
        boolean flag = false;

        try {
            Connection con = DBConnect.getConnection();
            
            String query = "insert into levels (screen_id,label,capacity,rowz,columns,disabled) "
                            + "value (?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, screen.getScreenId());
            ps.setString(2, label);
            ps.setInt(3, capacity);
            ps.setInt(4, rows);
            ps.setInt(5, columns);
            ps.setString(6, disabled);

            int val = ps.executeUpdate();

            if(val == 1) 
                flag = true;
        } catch(SQLException e) {
            e.printStackTrace();
        }

        return flag;
    }

    public Integer getLevelId() {
        return levelId;
    }
    public void setLevelId(Integer levelId) {
        this.levelId = levelId;
    }
    public Screen getScreen() {
        return screen;
    }
    public void setScreen(Screen screen) {
        this.screen = screen;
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
    public Integer getRows() {
        return rows;
    }
    public void setRows(Integer rows) {
        this.rows = rows;
    }
    public Integer getColumns() {
        return columns;
    }
    public void setColumns(Integer columns) {
        this.columns = columns;
    }
    public String getDisabled() {
        return disabled;
    }
    public void setDisabled(String disabled) {
        this.disabled = disabled;
    } 
    
    
}
