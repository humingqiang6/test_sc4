import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import ButtonComponent from './ButtonComponent';

describe('ButtonComponent', () => {
  test('renders button with correct text', () => {
    render(<ButtonComponent>Click me</ButtonComponent>);
    const buttonElement = screen.getByText(/click me/i);
    expect(buttonElement).toBeInTheDocument();
  });

  test('calls onClick handler when clicked', () => {
    const handleClick = jest.fn();
    render(<ButtonComponent onClick={handleClick}>Click me</ButtonComponent>);
    
    const buttonElement = screen.getByTestId('test-button');
    fireEvent.click(buttonElement);
    
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    render(<ButtonComponent disabled={true}>Click me</ButtonComponent>);
    
    const buttonElement = screen.getByTestId('test-button');
    expect(buttonElement).toBeDisabled();
  });

  test('is enabled by default', () => {
    render(<ButtonComponent>Click me</ButtonComponent>);
    
    const buttonElement = screen.getByTestId('test-button');
    expect(buttonElement).not.toBeDisabled();
  });
});