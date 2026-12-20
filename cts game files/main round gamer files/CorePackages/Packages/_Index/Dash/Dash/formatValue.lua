-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.formatValue
-- Decompile time: 1.50 ms

local Parent = script.Parent
return function(a1, a2) -- Line: 19; upvalues: Parent (val); types: a2: string?
    local v1
    local v2 = a2 or ""
    local v3, v4 = v2:find("[A-Za-z#?]+")

    if not v3 then
        v1 = "s"

        if type(a1) == "number" then
            local v5
            _, v5 = math.modf(a1)
            v1 = if v5 ~= 0 then "f" else "d"
        end

        return ("%" .. v2 .. v1):format((tostring(a1)))
    end

    v1 = v2:sub(v3, v4)
    local v6 = "%" .. (v2:sub(1, v3 - 1)) .. (v2:sub(v4 + 1)) .. "s"
    local pretty = require(Parent.pretty)

    if v1 == "#?" then
        return v6:format(
            (pretty(
                a1,
                {multiline = true}
            ))
        )
    end

    if v1 == "?" then
        return v6:format((pretty(a1)))
    end

    return ("%" .. v2):format(a1)
end