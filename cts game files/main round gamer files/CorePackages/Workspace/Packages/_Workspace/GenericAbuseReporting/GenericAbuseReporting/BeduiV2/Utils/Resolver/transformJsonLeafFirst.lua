-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.Resolver.transformJsonLeafFirst
-- Decompile time: 1.74 ms

local transformJsonLeafFirst
local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")

require(GenericAbuseReporting.BeduiV2.Types)

function transformJsonLeafFirst(a1, a2) -- Line: 12; upvalues: transformJsonLeafFirst (val); types: a2: function
    local v1, v2

    if type(a1) ~= "table" then
        return a2(a1)
    end

    local v3 = false

    for k, v in pairs(a1) do
        if type(k) ~= "number" then
            v3 = false
            break
        else
            v3 = true
        end
    end

    if not v3 then
        v1 = {}

        for k2, i in pairs(a1) do
            v1[k2] = (transformJsonLeafFirst(i, a2))
        end

        return a2(v1)
    end

    v1 = {}

    for i2, j in ipairs(a1) do
        v2 = transformJsonLeafFirst(j, a2)

        if v2 ~= nil then
            table.insert(v1, v2)
        end
    end

    return a2(v1)
end

return transformJsonLeafFirst