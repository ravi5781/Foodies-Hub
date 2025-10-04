package model;

public class CartItem {
    private int id;
    private int userId;
    private int foodId;
    private int qty;
    private FoodItem food; // convenience: filled by DAO

    public CartItem() {}

    public CartItem(int id, int userId, int foodId, int qty) {
        this.id = id;
        this.userId = userId;
        this.foodId = foodId;
        this.qty = qty;
    }

    // getters / setters
    public int getId(){ return id; }
    public void setId(int id){ this.id = id; }

    public int getUserId(){ return userId; }
    public void setUserId(int userId){ this.userId = userId; }

    public int getFoodId(){ return foodId; }
    public void setFoodId(int foodId){ this.foodId = foodId; }

    public int getQty(){ return qty; }
    public void setQty(int qty){ this.qty = qty; }

    public FoodItem getFood(){ return food; }
    public void setFood(FoodItem food){ this.food = food; }
}

