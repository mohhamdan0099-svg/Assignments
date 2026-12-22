
import PersonCard from './PersonCard';

function App() {
    return (
        <div className="App">
            <h1>Prop It Up</h1>

            <PersonCard
                firstName="John"
                lastName="Smith"
                age={88}
                hairColor="Brown"
            />

            <PersonCard
                firstName="Jane"
                lastName="Doe"
                age={45}
                hairColor="Black"
            />

            <PersonCard
                firstName="Millard"
                lastName="Fillmore"
                age={50}
                hairColor="Brown"
            />

            <PersonCard
                firstName="Maria"
                lastName="Smith"
                age={62}
                hairColor="Blonde"
            />
        </div>
    );
}

export default App;
