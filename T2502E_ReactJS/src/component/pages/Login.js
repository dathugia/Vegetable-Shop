import { useState } from 'react';
import { Container, Row, Col, Form, Button } from 'react-bootstrap';

function Login() {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");

  const onSubmit = (e) => {
    e.preventDefault();
    // TODO: call login API here
    console.log({ email, password });
  }

  return (
    <Container className="py-4">
      <Row className="justify-content-center">
        <Col xs={12} md={6} lg={4}>
          <h2 className="mb-3 text-center">Login</h2>
          <Form onSubmit={onSubmit}>
            <Form.Group className="mb-3" controlId="loginEmail">
              <Form.Label>Email</Form.Label>
              <Form.Control type="email" value={email} onChange={(e)=>setEmail(e.target.value)} placeholder="you@example.com" required />
            </Form.Group>
            <Form.Group className="mb-3" controlId="loginPassword">
              <Form.Label>Password</Form.Label>
              <Form.Control type="password" value={password} onChange={(e)=>setPassword(e.target.value)} placeholder="••••••••" required />
            </Form.Group>
            <div className="d-grid">
              <Button type="submit" variant="success">Login</Button>
            </div>
          </Form>
        </Col>
      </Row>
    </Container>
  );
}

export default Login;


