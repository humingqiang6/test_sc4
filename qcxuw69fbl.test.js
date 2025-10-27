import React from 'react';
import { render, screen } from '@testing-library/react';
import SampleComponent from './SampleComponent';

describe('SampleComponent - Random Test File', () => {
  test('should render with default props', () => {
    render(<SampleComponent name="Test User" age={28} />);
    
    expect(screen.getByText(/Hello, Test User!/i)).toBeInTheDocument();
    expect(screen.getByText(/You are 28 years old./i)).toBeInTheDocument();
  });
  
  test('should handle different prop values', () => {
    const { rerender } = render(<SampleComponent name="Alice" age={22} />);
    
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
    
    rerender(<SampleComponent name="Bob" age={35} />);
    expect(screen.getByText(/Hello, Bob!/i)).toBeInTheDocument();
    expect(screen.getByText(/You are 35 years old./i)).toBeInTheDocument();
  });
});