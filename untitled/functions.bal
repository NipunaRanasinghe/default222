import ballerina/time;

// Calculates the total amount for a set of order items.
isolated function calculateTotal(OrderItem[] items) returns decimal {
    decimal total = 0;
    foreach OrderItem item in items {
        total += item.price * item.quantity;
    }
    return total;
}

// Creates and stores a new order, returning the stored order.
isolated function addOrder(NewOrder newOrder) returns Order {
    decimal totalAmount = calculateTotal(newOrder.items);
    string createdAt = time:utcToString(time:utcNow());

    lock {
        string orderId = orderStore.nextId.toString();
        orderStore.nextId += 1;
        Order 'order = {
            id: orderId,
            customerName: newOrder.customerName,
            items: newOrder.items.clone(),
            totalAmount: totalAmount,
            createdAt: createdAt
        };
        orderStore.orders[orderId] = 'order;
        return 'order.clone();
    }
}

// Returns all stored orders.
isolated function getAllOrders() returns Order[] {
    lock {
        return orderStore.orders.toArray().clone();
    }
}
