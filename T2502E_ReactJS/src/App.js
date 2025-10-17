import './App.css';
import { Routes, Route } from 'react-router-dom';
import Home from './component/pages/Home';
import Category from './component/pages/Category';
import Search from './component/pages/Search';
import Detail from './component/pages/Detail';
import Header from './component/common/Header';
import Menu from './component/common/Menu';
import { UserProvider } from './context/context';
import { useReducer } from 'react';
import STATE from './context/initState';
import reducer from './context/reducer';
import Cart from './component/pages/Cart';
import Checkout from './component/pages/Checkout';

function App() {
  let storage = localStorage.getItem("state");
  if (storage != null) {
      storage = JSON.parse(storage);
    } else {
      storage = STATE;
    }
  
  const [state, dispatch] = useReducer(reducer, storage);
  return (
  <UserProvider value={{ state, dispatch }}>
    <div className="App">
    <div className='container'>
      <Header />
      <Menu />
      <main>
        <Routes>
          <Route path='/' Component={Home} />
          <Route path='/category/:id' Component={Category} />
          <Route path='/search' Component={Search} />
          <Route path='/detail/:id' Component={Detail} />
          <Route path='/cart' Component={Cart}/>
          <Route path='/checkout' Component={Checkout}/>
        </Routes>
      </main>
    </div>
    </div>
  </UserProvider>
  );
}

export default App;
