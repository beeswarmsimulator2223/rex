-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.accumulateSduiCacheSubEntries
-- Decompile time: 1.80 ms

local Parent = (script:FindFirstAncestor("SduiSharedUtilities")).Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 7; upvalues: Cryo (val); types: a1: table, a2: table?
    local v1, v2
    local v3 = Cryo.Dictionary.join(
        a2 or {},
        {}
    )
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = v3[i]
        v2 = if not v1 then j else Cryo.Dictionary.join(v1, j)
        v3[i] = v2
    end

    return v3
end