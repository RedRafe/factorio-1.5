return function()
    local starts_with = function(inputstr, start)
        return inputstr:sub(1, #start) == start
    end

    local NE = data.raw['noise-expression']
    local whitelist = {}

    for name, expr in pairs(data.raw['noise-expression']) do
        if not whitelist[name] then
            for _, planet in pairs({
                'gleba',
                'fulgo',
                'vulcanus',
                'aquilo',
                'volcanic',
            }) do
                if starts_with(name, planet) then
                    NE[name] = nil
                    break
                end
            end
        end
    end
end
