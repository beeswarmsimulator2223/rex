-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getDeferredPurchaseSourceTile
-- Decompile time: 4.99 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent

require(Parent.UnifiedEventEnums)

local UnifiedEventLogConstants = require(AvatarExperienceAnalytics.UnifiedEventLogConstants)

return function(a1, a2, a3, a4)
    -- Line: 25
    -- upvalues: UnifiedEventLogConstants (val)
    -- types: a1: table, a2: userdata, a3: string?
    local SKIP_IMPRESSION_DETECTION, v1, v2

    if a3 == nil then
        return nil
    end

    local v3 = UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemId"
    local v4 = UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemType"
    local v5 = nil
    local v6 = nil
    local v7 = nil
    local v8, v9, v10 = a2, a3, a4

    for i, j in a1, v6, v7 do
        if j ~= v8 then
            v1 = tostring((j:GetAttribute(v3)))

            if v1 == tostring(v9) then
                v1 = tostring((j:GetAttribute(v4)))

                if v1 == tostring(v10) then
                    SKIP_IMPRESSION_DETECTION = UnifiedEventLogConstants.SKIP_IMPRESSION_DETECTION
                    v1 = j:GetAttribute(SKIP_IMPRESSION_DETECTION) == true
                    v2 = j:IsA("GuiObject")

                    if v2 then
                        v2 = false

                        if 0 < j.AbsoluteSize.X then
                            v2 = 0 < j.AbsoluteSize.Y
                        end
                    end

                    if v1 and v2 then
                        return j
                    end

                    if v5 == nil then
                        v5 = j
                    end
                end
            end
        end
    end

    return v5
end