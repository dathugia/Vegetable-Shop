import { Link } from 'react-router-dom';
import { Row, Col } from 'react-bootstrap';


function Header() {
  return (
    <header className='header'>
        <Row>
            <Col xs={12} className='text-center'>
                <h1 className='m-0 display-5 font-weight-bold text-success'>Vegetable Shop</h1>
            </Col>
        </Row>
    </header>
  );
}

export default Header;
