package models;

import java.sql.*;

public class Booking {
    private Integer bookingId;
    private ShowPrice showPrice;
    private String seatNumbers;
    private Timestamp bookingTime;
    private Integer seatCount;

    public Integer getBookingId() {
        return bookingId;
    }
    public void setBookingId(Integer bookingId) {
        this.bookingId = bookingId;
    }
    public ShowPrice getShowPrice() {
        return showPrice;
    }
    public void setShowPrice(ShowPrice showPrice) {
        this.showPrice = showPrice;
    }
    public String getSeatNumbers() {
        return seatNumbers;
    }
    public void setSeatNumbers(String seatNumbers) {
        this.seatNumbers = seatNumbers;
    }
    public Timestamp getBookingTime() {
        return bookingTime;
    }
    public void setBookingTime(Timestamp bookingTime) {
        this.bookingTime = bookingTime;
    }
    public Integer getSeatCount() {
        return seatCount;
    }
    public void setSeatCount(Integer seatCount) {
        this.seatCount = seatCount;
    }   
}
