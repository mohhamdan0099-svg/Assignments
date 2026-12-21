const shoppingCart = [
    { name: "Laptop Stand", price: 25, quantity: 2 },
    { name: "Wireless Mouse", price: 18, quantity: 1 },
    { name: "USB-C Cable", price: 9.5, quantity: 3 }
];

const emptyCart = [];



const one = shoppingCart.map( item => item.name)
console.log(one)


const two=shoppingCart.map( item=> {return { name: item.name , price: item.price*item.quantity}})
console.log(two);

const three= shoppingCart.filter(item=> item.quantity>1)
console.log(three);


const four = shoppingCart.filter(item=> item.price<20).map( item => item.name)
console.log(four);

//-------------------------------------------------------------------------------//
const emptyone = emptyCart.map( item => item.name)
console.log(emptyone)


const emptytwo=emptyCart.map( item=> {return { name: item.name , price: item.price*item.quantity}})
console.log(emptytwo);

const emptythree= emptyCart.filter(item=> item.quantity>1)
console.log(emptythree);


const emptyfour = emptyCart.filter(item=> item.price<20).map( item => item.name)
console.log(emptyfour);


console.log( shoppingCart)
