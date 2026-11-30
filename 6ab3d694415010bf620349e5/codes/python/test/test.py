# Python → JavaScript: function, class, __init__, method, for/range
class Student:
    def __init__(self, name):
        self.name = name
    def greet(self):
        print("Hello", self.name)

def total(values):
    result = 0
    for value in values:
        result = result + value
    return result

s = Student("Mai")
s.greet()
print("Total =", total([1, 2, 3]))
