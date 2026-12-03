// Represents an item within an order.
public type OrderItem record {|
    string productId;
    int quantity;
    decimal price;
|};

// Payload required to create a new order.
public type NewOrder record {|
    string customerName;
    OrderItem[] items;
|};

// Represents an order stored in the system.
public type Order record {|
    string id;
    string customerName;
    OrderItem[] items;
    decimal totalAmount;
    string createdAt;
|};
