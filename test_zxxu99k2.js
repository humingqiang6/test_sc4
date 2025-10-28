const { expect } = require('chai');
const { addNumbers, isEven } = require('./testedFunction');

describe('testedFunction', function() {
    describe('addNumbers', function() {
        it('should return the sum of two positive numbers', function() {
            const result = addNumbers(2, 3);
            expect(result).to.equal(5);
        });

        it('should return the sum of two negative numbers', function() {
            const result = addNumbers(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should return the sum of a positive and negative number', function() {
            const result = addNumbers(5, -3);
            expect(result).to.equal(2);
        });

        it('should return the sum when one number is zero', function() {
            const result = addNumbers(0, 5);
            expect(result).to.equal(5);
        });
    });

    describe('isEven', function() {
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

        it('should return true for negative even numbers', function() {
            const result = isEven(-4);
            expect(result).to.be.true;
        });

        it('should return false for negative odd numbers', function() {
            const result = isEven(-3);
            expect(result).to.be.false;
        });
    });
});