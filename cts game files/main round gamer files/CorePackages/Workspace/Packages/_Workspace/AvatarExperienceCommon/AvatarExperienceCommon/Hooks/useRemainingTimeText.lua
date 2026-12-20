-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useRemainingTimeText
-- Decompile time: 2.31 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local useRemainingTime = require(Parent.AvatarExperienceUIKit).Hooks.useRemainingTime
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getRemainingTimeText = require(AvatarExperienceCommon.Utils.getRemainingTimeText)

return function(a1)
    -- Line: 13
    -- upvalues: useRemainingTime (val), useLocalization (val), getRemainingTimeText (val)
    -- types: a1: string?
    local v1 = useRemainingTime(a1)
    local value = if v1 == nil then 0 else v1.value
    local v2 = useLocalization({
        daySingular = "Feature.InExperienceShop.Label.Timer.Day.Singular",
        hourSingular = "Feature.InExperienceShop.Label.Timer.Hour.Singular",
        minuteSingular = "Feature.InExperienceShop.Label.Timer.Minute.Singular",
        secondSingular = "Feature.InExperienceShop.Label.Timer.Second.Singular",
        dayPlural = {"Feature.InExperienceShop.Label.Timer.Day.Plural", number = value},
        hourPlural = {"Feature.InExperienceShop.Label.Timer.Hour.Plural", number = value},
        minutePlural = {"Feature.InExperienceShop.Label.Timer.Minute.Plural", number = value},
        secondPlural = {"Feature.InExperienceShop.Label.Timer.Second.Plural", number = value},
    })

    if v1 ~= nil and not (v1.value <= 0) then
        return getRemainingTimeText(v1, v2)
    end

    return nil
end