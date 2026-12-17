select A, B, C,
    case
        when A + B <= C or A + C <= B or B + C <= A or A <= 0 or B <= 0 or C <= 0 then 'Not A Triangle'