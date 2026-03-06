function hello_world(printer)
    printer("Hello world!")
end

function is_leap_year(year)
    if type(year) ~= "number" then error("year must be a number") end
    return year % 400 == 0 or year % 4 == 0 and year % 100 ~= 0
end

-- on start:
hello_world(print)
local year = 2026
local is_leap = is_leap_year(year)
print(string.format("Is %d a leap year? %s", year, is_leap))
