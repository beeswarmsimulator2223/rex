-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.zip
-- Decompile time: 0.93 ms

return function(a1, a2) -- Line: 10; types: a1: table, a2: table
    local u2 = nil
    local u3 = nil
    local u4 = nil
    local u5 = nil

    return function() -- Line: 12; upvalues: u2 (ref), u4 (ref), a1 (val), u3 (ref), u5 (ref), a2 (val)
        local v1, v2 = next(a1, u2)
        u2 = v1
        u4 = v2
        v1, v2 = next(a2, u3)
        u3 = v1
        u5 = v2

        if u4 and u5 then
            return u4, u5
        end

        return nil
    end
end