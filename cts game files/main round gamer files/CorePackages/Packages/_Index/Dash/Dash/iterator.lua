-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.iterator
-- Decompile time: 1.18 ms

require(script.Parent.Types)
return function(a1) -- Line: 13
    if typeof(a1) == "function" then
        return a1
    end

    if typeof(a1) ~= "table" then
        return nil
    end

    if #a1 > 0 then
        return ipairs(a1)
    end

    return pairs(a1)
end