-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.lib.nocasetable
-- Decompile time: 0.84 ms

return function(a1) -- Line: 4
    local v1 = {
        __index = function(a1, a2) -- Line: 6
            return (rawget(a1, (a2:lower())))
        end,
        __newindex = function(a1, a2, a3) -- Line: 9
            local v1 = a2:lower()
            rawset(a1, v1, a3)
        end,
    }
    local v2 = setmetatable(
        {},
        v1
    )

    for k, v in pairs(a1) do
        v2[k] = v
    end

    return v2
end