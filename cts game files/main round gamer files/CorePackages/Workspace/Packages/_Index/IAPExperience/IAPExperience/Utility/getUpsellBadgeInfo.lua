-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Utility.getUpsellBadgeInfo
-- Decompile time: 0.89 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Enums = (require(Parent.Foundation)).Enums
local BadgeType = require(Parent_2.Enums.BadgeType)
local GetFFlagIAPExperienceEnableBestValueBadge = require(Parent_2.Flags.GetFFlagIAPExperienceEnableBestValueBadge)

return function(a1, a2)
    -- Line: 24
    -- upvalues: BadgeType (val), GetFFlagIAPExperienceEnableBestValueBadge (val), Enums (val)
    -- types: a2: table
    return {
        text = if a1 ~= BadgeType.Popular then
            if a1 ~= BadgeType.LastPurchased then
                if a1 ~= BadgeType.ForYou then
                    if a1 ~= BadgeType.BetterValue then
                        if a1 ~= BadgeType.BestValue then
                            nil
                        else
                            if not GetFFlagIAPExperienceEnableBestValueBadge() then nil else a2.BestValue
                    else
                        a2.BetterValue
                else
                    a2.ForYouItem
            else
                a2.LastPurchased
        else
            a2.Popular,
        icon = if a1 ~= BadgeType.Popular then
            if a1 ~= BadgeType.ForYou then
                if a1 ~= BadgeType.BetterValue then
                    if a1 ~= BadgeType.BestValue then
                        nil
                    else
                        if not GetFFlagIAPExperienceEnableBestValueBadge() then
                            nil
                        else
                            Enums.IconName.Pig
                else
                    Enums.IconName.Tag
            else
                Enums.IconName.CircleStar
        else
            Enums.IconName.Flame,
    }
end