const cars = ['Tesla', 'Mercedes', 'Honda'];

const [randomCar] = cars;
const [, otherRandomCar] = cars;

console.log(randomCar);
console.log(otherRandomCar);



const employee = {
    name: 'Elon',
    age: 47,
    company: 'Tesla'
}
const { name: otherName } = employee;
//Predict the output
console.log(name);
console.log(otherName);