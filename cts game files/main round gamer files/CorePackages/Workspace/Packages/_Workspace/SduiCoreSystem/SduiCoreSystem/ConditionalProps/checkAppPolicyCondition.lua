-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ConditionalProps.checkAppPolicyCondition
-- Decompile time: 2.59 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.UniversalAppPolicy)

local resolveSduiPolicyField = require(SduiCoreSystem.ClientBinding.resolveSduiPolicyField)

local function checkSingleField(a1, a2) -- Line: 19; upvalues: resolveSduiPolicyField (val)
    if type(a2) ~= "string" then
        return false
    end

    local v1, v2 = resolveSduiPolicyField(a1, a2)

    if v1 then
        return not not v2
    end

    local v3 = a1.getRawPolicy()
    local v4 = false

    if v3 ~= nil then
        v4 = not not v3[a2]
    end

    return v4
end

return function(a1, a2) -- Line: 31; upvalues: resolveSduiPolicyField (val)
    if a1 ~= nil and type(a2) == "table" then
        local v1, v2, v3, v4

        if #a2 == 0 then
            return false
        end

        local v5 = nil
        local v6 = nil
        local v7 = a1

        for i, j in a2, v5, v6 do
            if type(j) == "string" then
                v3, v4 = resolveSduiPolicyField(v7, j)

                if not v3 then
                    v1 = v7.getRawPolicy()
                    v2 = false

                    if v1 ~= nil then
                        v2 = not not v1[j]
                    end
                else
                    v2 = not not v4
                end
            else
                v2 = false
            end

            if not v2 then
                return false
            end
        end

        return true
    end

    return false
end