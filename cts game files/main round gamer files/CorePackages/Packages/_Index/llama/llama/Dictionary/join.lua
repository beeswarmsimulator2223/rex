-- Script path: game:GetService("CorePackages").Packages._Index.llama.llama.Dictionary.join
-- Decompile time: 1.09 ms

local None = require(script.Parent.Parent.None)
return function(...) -- Line: 4; upvalues: None (val)
    local v1
    local v2 = {}

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)

        if v1 then
            for k, v in pairs(v1) do
                if v ~= None then
                    v2[k] = v
                else
                    v2[k] = nil
                end
            end
        end
    end

    return v2
end