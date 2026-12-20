-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.iterable
-- Decompile time: 1.40 ms

require(script.Parent.Types)
return function(a1) -- Line: 11; types: a1: table
    local u1 = 1
    local u2 = true
    local u3 = nil

    return function() -- Line: 16; upvalues: u2 (ref), a1 (val), u1 (ref), u3 (ref)
        if u2 then
            local v1 = a1[u1]

            if v1 ~= nil then
                local v2 = u1
                u1 = u1 + 1

                return v2, v1
            else
                u2 = false
            end
        end

        repeat
            u3 = next(a1, u3)
        until typeof(u3) ~= "number" or not (u3 > 0) or not (u3 < u1) or u3 % 1 ~= 0

        if u3 == nil then
            return nil
        end

        return u3, a1[u3]
    end
end