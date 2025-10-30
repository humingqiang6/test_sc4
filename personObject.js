const person = {
  _name: '',

  getName: function() {
    return this._name;
  },

  setName: function(name) {
    this._name = name;
  }
};

module.exports = person;