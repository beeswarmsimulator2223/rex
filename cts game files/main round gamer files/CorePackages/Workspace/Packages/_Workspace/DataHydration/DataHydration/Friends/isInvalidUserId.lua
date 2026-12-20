-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends.isInvalidUserId
-- Decompile time: 0.47 ms

return function(a1) -- Line: 2
    if a1 ~= nil and tostring(a1) ~= "" then
        local v1 = tonumber(a1)
        local v2 = false

        if v1 ~= nil then
            v2 = v1 <= 0
        end

        return v2
    end

    return true
end