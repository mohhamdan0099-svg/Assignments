import { useState } from 'react'
import heroImg from './assets/hero.png'
import reactLogo from './assets/react.svg'
import viteLogo from './assets/vite.svg'
import './App.css'

function App() {
  const [count, setCount] = useState(0)

  return (
    <>
      <h1>Hello Dojo!</h1>
      <ul>
        <li>Learn react</li>
        <li>Climb mt. Everest</li>
        <li>Run a marathon</li>
        <li>Feed a dog</li>
      </ul>
    </>
  )
}

export default App
