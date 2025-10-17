import { useState } from 'react';
import { Container, Row, Col, Form, Button } from 'react-bootstrap';

function Register() {
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");

  const onSubmit = (e) => {
    e.preventDefault();
    if (password !== confirmPassword) {
      alert("Passwords do not match");
      return;
    }
    // TODO: call register API here
    console.log({ name, email, password });
  }

  return (
    <Container className="py-4">
      <Row className="justify-content-center">
        <Col xs={12} md={6} lg={5}>
          <h2 className="mb-3 text-center">Register</h2>
          <Form onSubmit={onSubmit}>
            <Form.Group className="mb-3" controlId="registerName">
              <Form.Label>Full name</Form.Label>
              <Form.Control type="text" value={name} onChange={(e)=>setName(e.target.value)} placeholder="Your name" required />
            </Form.Group>
            <Form.Group className="mb-3" controlId="registerEmail">
              <Form.Label>Email</Form.Label>
              <Form.Control type="email" value={email} onChange={(e)=>setEmail(e.target.value)} placeholder="you@example.com" required />
            </Form.Group>
            <Form.Group className="mb-3" controlId="registerPassword">
              <Form.Label>Password</Form.Label>
              <Form.Control type="password" value={password} onChange={(e)=>setPassword(e.target.value)} placeholder="••••••••" required />
            </Form.Group>
            <Form.Group className="mb-4" controlId="registerConfirmPassword">
              <Form.Label>Confirm password</Form.Label>
              <Form.Control type="password" value={confirmPassword} onChange={(e)=>setConfirmPassword(e.target.value)} placeholder="••••••••" required />
            </Form.Group>
            <div className="d-grid">
              <Button type="submit" variant="success">Create account</Button>
            </div>
          </Form>
        </Col>
      </Row>
    </Container>
  );
}

export default Register;


