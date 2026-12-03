import ballerina/http;

configurable int servicePort = 8080;

service /orders on new http:Listener(servicePort) {

    // Creates a new order.
    resource function post .(@http:Payload NewOrder newOrder) returns Order|http:BadRequest {
        if newOrder.items.length() == 0 {
            return <http:BadRequest>{
                body: "Order must contain at least one item"
            };
        }
        Order createdOrder = addOrder(newOrder);
        return createdOrder;
    }

    // Lists all orders.
    resource function get .() returns Order[] {
        return getAllOrders();
    }
}
