select A, B, C,
    case
        when A + B <= C or A + C <= B or B + C <= A or A <= 0 or B <= 0 or C <= 0 then 'Not A Triangle'
        when A = B and B = C and C = A then 'Equilateral'
        when A = B or B = C or C = A then 'Isosceles'
        else 'Scalene'
    end as triangle_type
from Triangles