-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.createUniqueKey
-- Decompile time: 0.82 ms

return function() -- Line: 4
    local u0 = {}
    return function(a1) -- Line: 7; upvalues: u0 (val)
        local v1

        if u0[a1] == nil then
            u0[a1] = 1
            return a1
        end

        repeat
            u0[a1] = u0[a1] + 1
            v1 = ("%*_%*"):format(a1, u0[a1])
        until u0[v1] == nil

        return v1
    end
end