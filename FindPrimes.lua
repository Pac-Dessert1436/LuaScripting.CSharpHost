function find_primes(n)
    if not (type(n) == "number" and n >= 0 and math.floor(n) == n) then
        error("n must be a positive integer") 
    elseif n < 2 then 
        return {}
    end
    local primes = {}
    for i = 2, n do
        local is_prime = true
        for j = 2, math.sqrt(i) do
            if i % j == 0 then
                is_prime = false
                break
            end
        end
        if is_prime then table.insert(primes, i) end
    end
    return primes
end

-- on start:
print("Primes up to 100: " .. table.concat(find_primes(100), ", "))
