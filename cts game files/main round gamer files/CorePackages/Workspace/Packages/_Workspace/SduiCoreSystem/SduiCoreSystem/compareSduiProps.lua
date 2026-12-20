-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.compareSduiProps
-- Decompile time: 1.61 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local tutils = require(Parent.tutils)

require(SduiCoreSystem.SduiBuilderTypes)

local u12 = {
    extraLocalProps = true,
    localAnalyticsData = true,
    parentAnalyticsContext = true,
    conditionalProps = true,
    extraLocalPropSignals = true,
}

return function(a1, a2) -- Line: 21; upvalues: u12 (val), tutils (val)
    local v1, v2

    if a1 == a2 then
        return true
    end

    local v3 = nil
    local v4 = nil
    local v5, v6 = a1, a2

    for i in u12, v3, v4 do
        v1 = v5[i]
        v2 = v6[i]

        if typeof(v1) == "table" and typeof(v2) == "table" then
            if tutils.shallowEqual(v1, v2) then
                continue
            end

            return false
        end

        if v1 and not v2 then
            return false
        end

        if v2 and not v1 then
            return false
        end
    end

    return tutils.shallowEqual(v5, v6, u12)
end