-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.chain
-- Decompile time: 0.72 ms

return function(...) -- Line: 14
    local u0 = {}
    u0[1] = ...
    local u2 = #u0
    local u3 = 1

    return function() -- Line: 18; upvalues: u3 (ref), u2 (val), u0 (val)
        local v1

        while u3 <= u2 do
            v1 = {u0[u3]()}

            if v1[1] ~= nil then
                return table.unpack(v1)
            end

            u3 = u3 + 1
        end

        return nil
    end
end