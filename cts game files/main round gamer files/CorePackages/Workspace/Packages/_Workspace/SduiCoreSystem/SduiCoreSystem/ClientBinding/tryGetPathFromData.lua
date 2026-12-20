-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.tryGetPathFromData
-- Decompile time: 0.93 ms

return function(a1, a2, a3) -- Line: 12; types: a1: table?, a2: table?, a3: number?
    if a1 ~= nil and a2 ~= nil then
        local v1
        local v2 = a1
        local v3 = #a2

        for i = a3 or 1, v3 do
            v1 = a2[i]

            if v2 == nil then
                return false, nil
            end

            v2 = v2[v1]
        end

        return v2 ~= nil, v2
    end

    return false, nil
end