const React = require('react');
const { render, screen } = require('@testing-library/react');
const SampleComponent = require('./SampleComponent').default;

describe('SampleComponent', () => {
  test('renders component with correct name and age', () => {
    render(<SampleComponent name="John" age={25} />);
    
    const nameElement = screen.getByText(/Hello, John!/i);
    expect(nameElement).toBeInTheDocument();
    
    const ageElement = screen.getByText(/You are 25 years old./i);
    expect(ageElement).toBeInTheDocument();
  });
  
  test('renders different name and age correctly', () => {
    render(<SampleComponent name="Jane" age={30} />);
    
    const nameElement = screen.getByText(/Hello, Jane!/i);
    expect(nameElement).toBeInTheDocument();
    
    const ageElement = screen.getByText(/You are 30 years old./i);
    expect(ageElement).toBeInTheDocument();
  });
});