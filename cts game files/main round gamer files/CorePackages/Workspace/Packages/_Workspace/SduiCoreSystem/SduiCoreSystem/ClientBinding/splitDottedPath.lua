-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.splitDottedPath
-- Decompile time: 0.86 ms

local u0 = {}
return function(a1) -- Line: 21; upvalues: u0 (val); types: a1: string
    local v1 = u0[a1]

    if v1 ~= nil then
        return v1
    end

    local v2 = string.split(a1, ".")
    table.freeze(v2)

    u0[a1] = v2

    return v2
end