import { Link } from "react-router-dom";
import axios_instance from "../../util/axios_instance";
import { useEffect, useState } from 'react';
import UserContext from "../../context/context";
import { useContext } from "react";
import { Badge } from "react-bootstrap";
import AuthModal from "./AuthModal";

const Menu = () => {
    const { state, dispatch } = useContext(UserContext);
    const [categories, setCategories] = useState([]);
    const [showAuth, setShowAuth] = useState(false);
    const get_menu = async () => {
        const url = "/categories.php";
        const rs = await axios_instance.get(url);
        setCategories(rs.data.data);
    }
    useEffect(() => {
        get_menu();
    }, []);
    return (
        <nav className="navbar navbar-expand-lg bg-body-tertiary">
            <div className="container-fluid">
                <div className="collapse navbar-collapse" id="navbarSupportedContent">
                <ul className="navbar-nav me-auto mb-2 mb-lg-0">
                    <li className="nav-item">
                    <Link className="nav-link active" aria-current="page" to="/">Home</Link>
                    </li>

                    {
                        categories.map((e,k) => {
                            return <li className="nav-item">
                                <Link className="nav-link" to={"/category/"+e.id}>{e.name}</Link>
                            </li>
                        })
                    }
                    
                    <li>
                        <Link className="nav-link" to={"/cart"}>Cart <Badge bg="secondary">{state.cart.length}</Badge></Link>
                    </li>
                </ul>
                
                <form className="d-flex align-items-center gap-2" role="search" onSubmit={(e)=>e.preventDefault()}>
                    <input className="form-control me-2" type="search" placeholder="Search" aria-label="Search"/>
                    <button className="btn btn-outline-success me-2" type="button">Search</button>
                    <button type="button" className="btn btn-outline-success btn-sm me-2" onClick={()=>setShowAuth(true)}>Login</button>
                    <button type="button" className="btn btn-success btn-sm" onClick={()=>setShowAuth(true)}>Register</button>
                </form>
                </div>
            </div>
            <AuthModal show={showAuth} onHide={()=>setShowAuth(false)} />
        </nav>
    )
}

export default Menu;