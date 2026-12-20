-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getTimedOptionForItemData
-- Decompile time: 1.52 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
require(Parent.AvatarExperienceModel)
require(Parent.UnifiedEventEnums)

local UnifiedEventLogEnums = require(script.Parent.Parent.UnifiedEventLogEnums)
local u18 = {
    [0] = UnifiedEventLogEnums.MarketplaceTimedOption.PERMANENT,
    [3] = UnifiedEventLogEnums.MarketplaceTimedOption.DAYS_3,
    [7] = UnifiedEventLogEnums.MarketplaceTimedOption.DAYS_7,
    [14] = UnifiedEventLogEnums.MarketplaceTimedOption.DAYS_14,
}

function getTimedOptionForItemData(a1)
    -- Line: 22
    -- upvalues: u18 (val), UnifiedEventLogEnums (val)
    -- types: a1: table?
    if a1 and a1.timedOptions then
        for i, j in a1.timedOptions do
            if j.selected then
                return u18[j.days]
            end
        end

        return UnifiedEventLogEnums.MarketplaceTimedOption.PERMANENT
    end

    return UnifiedEventLogEnums.MarketplaceTimedOption.PERMANENT
end

return getTimedOptionForItemData