const { add, multiply, isEven } = require('./calculate');
const { expect } = require('chai');

// Mocha test suite for the calculate.js functions
describe('Calculate Functions', function() {
    describe('add()', function() {
        it('should return the sum of two positive numbers', function() {
            const result = add(2, 3);
            expect(result).to.equal(5);
        });

        it('should return the sum of a positive and negative number', function() {
            const result = add(5, -2);
            expect(result).to.equal(3);
        });

        it('should return the sum of two negative numbers', function() {
            const result = add(-3, -4);
            expect(result).to.equal(-7);
        });
    });

    describe('multiply()', function() {
        it('should return the product of two positive numbers', function() {
            const result = multiply(3, 4);
            expect(result).to.equal(12);
        });

        it('should return zero when multiplying by zero', function() {
            const result = multiply(5, 0);
            expect(result).to.equal(0);
        });

        it('should return a negative number when multiplying positive and negative numbers', function() {
            const result = multiply(3, -4);
            expect(result).to.equal(-12);
        });
    });

    describe('isEven()', function() {
        it('should return true for even numbers', function() {
            const result = isEven(4);
            expect(result).to.be.true;
        });

        it('should return false for odd numbers', function() {
            const result = isEven(5);
            expect(result).to.be.false;
        });

        it('should return true for zero', function() {
            const result = isEven(0);
            expect(result).to.be.true;
        });

        it('should return false for negative odd numbers', function() {
            const result = isEven(-3);
            expect(result).to.be.false;
        });

        it('should return true for negative even numbers', function() {
            const result = isEven(-6);
            expect(result).to.be.true;
        });
    });
});