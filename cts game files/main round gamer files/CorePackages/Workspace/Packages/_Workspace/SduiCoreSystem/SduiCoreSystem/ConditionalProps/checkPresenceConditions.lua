-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ConditionalProps.checkPresenceConditions
-- Decompile time: 2.90 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local SduiConditionKey = require(SduiCoreSystem.ConditionalProps.SduiConditionalPropTypes).SduiConditionKey

return function(a1, a2) -- Line: 10; upvalues: SduiConditionKey (val); types: a1: table?, a2: table
    local v1, v2, v3, v4
    local v5 = {}

    if not a1 then
        return v5
    end

    assert(a1, "allConditionalProps must exist")

    local v6 = nil
    local v7 = nil

    for i, j in a1, v6, v7 do
        v4 = nil

        if j.conditions then
            v1 = nil
            v2 = nil

            for k, n in j.conditions, v1, v2 do
                if k == SduiConditionKey.friendInGame then
                    v4 = true
                    v3 = a2[tostring(n)]

                    if v3 then
                        for m in v3 do
                            v4 = false
                            break
                        end
                    end

                    if v4 then
                        break
                    end
                end
            end
        end

        v5[i] = v4
    end

    return v5
end