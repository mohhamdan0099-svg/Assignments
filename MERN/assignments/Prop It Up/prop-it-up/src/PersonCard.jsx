import {useState} from 'react';
function PersonCard(props) {
    const [age, setAge] = useState(props.age);
    function increaseAge() {setAge(age + 1);}
    return (
        <div>
            <h2>{props.firstName} {props.lastName}</h2>
            <p>Age: {age}</p>
            <p>Hair Color: {props.hairColor}</p>
            <button onClick={increaseAge}>Birthday button for {props.firstName} {props.lastName} </button>
        </div>
    );
}

export default PersonCard;