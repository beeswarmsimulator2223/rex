-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.pipe
-- Decompile time: 1.18 ms

return function(a1, ...) -- Line: 22; types: a1: function
    local u4 = select("#", ...)

    if u4 == 0 then
        return a1
    end

    local u5 = {}
    u5[1] = ...

    return function(...) -- Line: 28; upvalues: a1 (val), u4 (val), u5 (val)
        local v1 = {a1(...)}

        for i = 1, u4 do
            v1 = {(u5[i](unpack(v1)))}
        end

        return unpack(v1)
    end
end