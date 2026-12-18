class Ninja{
    constructor(name,health,speed=3,strength=3){
        this.name=name
        this.health=health
        this.speed=speed
        this.strength=strength
    }

    sayName(){
        console.log(`this ninja name is ${this.name}`)
    }
    

    showStats(){
        console.log(`this is ${this.name} he has ${this.health} health, his speed is ${this.speed} and his strength is ${this.strength}`)
    } 

    drinkSake(){
        this.health+=10
    }
}


const ninja1 = new Ninja("Hyabusa",5);
ninja1.sayName();
ninja1.showStats();