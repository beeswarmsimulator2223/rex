-- Script path: game:GetService("CorePackages").Packages._Index.Cryo.Cryo.Dictionary.join
-- Decompile time: 1.47 ms

local None = require(script.Parent.Parent.None)
return function(...) -- Line: 12; upvalues: None (val)
    local v1
    local v2 = select("#", ...)

    if v2 == 0 then
        return {}
    end

    if v2 == 1 then
        v1 = table.clone(...)
        setmetatable(v1, nil)

        return v1
    end

    v1 = table.clone(select(1, ...))
    setmetatable(v1, nil)

    for i = 2, v2 do
        for k, v in pairs((select(i, ...))) do
            if v ~= None then
                v1[k] = v
            else
                v1[k] = nil
            end
        end
    end

    return v1
end