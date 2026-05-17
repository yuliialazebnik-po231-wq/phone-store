package phonestore.model;

import java.io.Serializable;
import java.math.BigDecimal;

public class CartItem implements Serializable {

    private Long phoneId;
    private String phoneName;
    private BigDecimal unitPrice;
    private int quantity;
    private String imageUrl;

    public CartItem() {}

    public CartItem(Phone phone, int quantity) {
        this.phoneId = phone.getId();
        this.phoneName = phone.getFullName();
        this.unitPrice = phone.getPrice();
        this.quantity = quantity;
        this.imageUrl = phone.getImageUrl();
    }

    public Long getPhoneId() { return phoneId; }
    public void setPhoneId(Long phoneId) { this.phoneId = phoneId; }
    public String getPhoneName() { return phoneName; }
    public void setPhoneName(String phoneName) { this.phoneName = phoneName; }
    public BigDecimal getUnitPrice() { return unitPrice; }
    public void setUnitPrice(BigDecimal unitPrice) { this.unitPrice = unitPrice; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public BigDecimal getSubtotal() {
        return unitPrice.multiply(BigDecimal.valueOf(quantity));
    }
}