from app import app

def test_hello_world():
    """Test the main endpoint."""
    response = app.test_client().get('/')
    assert response.status_code == 200
    assert response.data == b'Hello, DevOps World!'