// Holds all in-memory order state so it can be protected by a single lock.
type OrderStore record {|
    map<Order> orders;
    int nextId;
|};

// In-memory store for orders, protected for concurrent access.
isolated OrderStore orderStore = {
    orders: {},
    nextId: 1
};
