package models;

public class ShowPrice {
    private Integer showPriceId;
    private Show show;
    private Level level;
    private Integer price;

    public Integer getShowPriceId() {
        return showPriceId;
    }
    public void setShowPriceId(Integer showPriceId) {
        this.showPriceId = showPriceId;
    }
    public Show getShow() {
        return show;
    }
    public void setShow(Show show) {
        this.show = show;
    }
    public Level getLevel() {
        return level;
    }
    public void setLevel(Level level) {
        this.level = level;
    }
    public Integer getPrice() {
        return price;
    }
    public void setPrice(Integer price) {
        this.price = price;
    }
}
