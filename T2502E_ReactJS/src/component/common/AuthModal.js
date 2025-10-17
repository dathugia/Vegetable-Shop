import { useState } from 'react';
import { Modal, Button, Form, Tabs, Tab } from 'react-bootstrap';

const AuthModal = ({ show, onHide }) => {
  const [activeKey, setActiveKey] = useState('login');

  // Login state
  const [loginEmail, setLoginEmail] = useState('');
  const [loginPassword, setLoginPassword] = useState('');

  // Register state
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');

  const onSubmitLogin = (e) => {
    e.preventDefault();
    // TODO: call login API
    console.log({ loginEmail, loginPassword });
  };

  const onSubmitRegister = (e) => {
    e.preventDefault();
    if (password !== confirmPassword) {
      alert('Passwords do not match');
      return;
    }
    // TODO: call register API
    console.log({ name, email, password });
  };

  return (
    <Modal show={show} onHide={onHide} centered>
      <Modal.Header closeButton>
        <Modal.Title>{activeKey === 'login' ? 'Login' : 'Register'}</Modal.Title>
      </Modal.Header>
      <Modal.Body>
        <Tabs activeKey={activeKey} onSelect={(k)=>setActiveKey(k || 'login')} className="mb-3" justify>
          <Tab eventKey="login" title="Login">
            <Form onSubmit={onSubmitLogin}>
              <Form.Group className="mb-3">
                <Form.Label>Email</Form.Label>
                <Form.Control type="email" value={loginEmail} onChange={(e)=>setLoginEmail(e.target.value)} required />
              </Form.Group>
              <Form.Group className="mb-3">
                <Form.Label>Password</Form.Label>
                <Form.Control type="password" value={loginPassword} onChange={(e)=>setLoginPassword(e.target.value)} required />
              </Form.Group>
              <div className="d-grid">
                <Button type="submit" variant="success">Login</Button>
              </div>
            </Form>
          </Tab>
          <Tab eventKey="register" title="Register">
            <Form onSubmit={onSubmitRegister}>
              <Form.Group className="mb-3">
                <Form.Label>Full name</Form.Label>
                <Form.Control type="text" value={name} onChange={(e)=>setName(e.target.value)} required />
              </Form.Group>
              <Form.Group className="mb-3">
                <Form.Label>Email</Form.Label>
                <Form.Control type="email" value={email} onChange={(e)=>setEmail(e.target.value)} required />
              </Form.Group>
              <Form.Group className="mb-3">
                <Form.Label>Password</Form.Label>
                <Form.Control type="password" value={password} onChange={(e)=>setPassword(e.target.value)} required />
              </Form.Group>
              <Form.Group className="mb-4">
                <Form.Label>Confirm password</Form.Label>
                <Form.Control type="password" value={confirmPassword} onChange={(e)=>setConfirmPassword(e.target.value)} required />
              </Form.Group>
              <div className="d-grid">
                <Button type="submit" variant="success">Create account</Button>
              </div>
            </Form>
          </Tab>
        </Tabs>
      </Modal.Body>
    </Modal>
  );
};

export default AuthModal;


