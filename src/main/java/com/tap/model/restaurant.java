package com.tap.model;

public class restaurant {

    private int RestaurantId;
    private String Name;
    private String CuisineType;
    private int DeliveryTime;
    private String Address;
    private Float Rating;
    private boolean IsActive;
    private String imagePath;

    public restaurant() {

    }

    public restaurant(int restaurantId, String name, String cuisineType,
            int deliveryTime, String address, Float rating,
            boolean isActive, String imagePath) {

        RestaurantId = restaurantId;
        Name = name;
        CuisineType = cuisineType;
        DeliveryTime = deliveryTime;
        Address = address;
        Rating = rating;
        IsActive = isActive;
        this.imagePath = imagePath;
    }

    public restaurant(String name, String cuisineType,
            int deliveryTime, String address, Float rating,
            boolean isActive, String imagePath) {

        Name = name;
        CuisineType = cuisineType;
        DeliveryTime = deliveryTime;
        Address = address;
        Rating = rating;
        IsActive = isActive;
        this.imagePath = imagePath;
    }

    public int getRestaurantId() {
        return RestaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        RestaurantId = restaurantId;
    }

    public String getName() {
        return Name;
    }

    public void setName(String name) {
        Name = name;
    }

    public String getCuisineType() {
        return CuisineType;
    }

    public void setCuisineType(String cuisineType) {
        CuisineType = cuisineType;
    }

    public int getDeliveryTime() {
        return DeliveryTime;
    }

    public void setDeliveryTime(int deliveryTime) {
        DeliveryTime = deliveryTime;
    }

    public String getAddress() {
        return Address;
    }

    public void setAddress(String address) {
        Address = address;
    }

    public Float getRating() {
        return Rating;
    }

    public void setRating(Float rating) {
        Rating = rating;
    }

    public boolean getIsActive() {
        return IsActive;
    }

    public void setIsActive(boolean isActive) {
        IsActive = isActive;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    @Override
    public String toString() {
        return "restaurant [RestaurantId=" + RestaurantId +
                ", Name=" + Name +
                ", CuisineType=" + CuisineType +
                ", DeliveryTime=" + DeliveryTime +
                ", Address=" + Address +
                ", Rating=" + Rating +
                ", IsActive=" + IsActive +
                ", imagePath=" + imagePath + "]";
    }
}