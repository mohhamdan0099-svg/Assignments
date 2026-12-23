import order from "./data.js";
import calculateOrderTotal from "./utils.js";


console.log(`Order ${order.id}`);
console.log(`Created: ${order.createdAt}`);
console.log(`Total: $${calculateOrderTotal(order.items)}`);