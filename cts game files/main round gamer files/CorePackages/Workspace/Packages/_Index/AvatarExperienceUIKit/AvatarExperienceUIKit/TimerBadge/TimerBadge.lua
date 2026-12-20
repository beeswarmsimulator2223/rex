-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.TimerBadge.TimerBadge
-- Decompile time: 1.87 ms

local AvatarExperienceUIKit = script:FindFirstAncestor("AvatarExperienceUIKit")
local Parent = AvatarExperienceUIKit.Parent
local React = require(Parent.React)
local Badge = (require(Parent.Foundation)).Badge
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useRemainingTime = require(AvatarExperienceUIKit.Utils.useRemainingTime)

local function getTimerText(a1, a2) -- Line: 23; types: a2: table
    local unit = a1.unit
    local v1 = a1.value ~= 1

    if unit == "days" then
        if v1 then
            return a2.dayPlural
        end

        return a2.daySingular
    end

    if unit == "hours" then
        if v1 then
            return a2.hourPlural
        end

        return a2.hourSingular
    end

    if unit == "minutes" then
        if v1 then
            return a2.minutePlural
        end

        return a2.minuteSingular
    end

    if v1 then
        return a2.secondPlural
    end

    return a2.secondSingular
end

return function(a1)
    -- Line: 38
    -- upvalues: useRemainingTime (val), useLocalization (val), React (val), Badge (val)
    -- types: a1: table
    local v1 = useRemainingTime(a1.endTime)
    local value = if not v1 then 0 else v1.value
    local v2 = useLocalization({
        daySingular = "Feature.Catalog.Label.Timer.Day.Singular",
        hourSingular = "Feature.Catalog.Label.Timer.Hour.Singular",
        minuteSingular = "Feature.Catalog.Label.Timer.Minute.Singular",
        secondSingular = "Feature.Catalog.Label.Timer.Second.Singular",
        dayPlural = {"Feature.Catalog.Label.Timer.Day.Plural", number = value},
        hourPlural = {"Feature.Catalog.Label.Timer.Hour.Plural", number = value},
        minutePlural = {"Feature.Catalog.Label.Timer.Minute.Plural", number = value},
        secondPlural = {"Feature.Catalog.Label.Timer.Second.Plural", number = value},
    })

    if v1 and not (v1.value < 0) then
        local createElement = React.createElement
        local v3 = {LayoutOrder = a1.LayoutOrder}
        local unit = v1.unit
        local v4 = v1.value ~= 1
        local dayPlural = if unit ~= "days" then
            if unit ~= "hours" then
                if unit ~= "minutes" then
                    if not v4 then v2.secondSingular else v2.secondPlural
                else
                    if not v4 then v2.minuteSingular else v2.minutePlural
            else
                if not v4 then v2.hourSingular else v2.hourPlural
        else
            if not v4 then v2.daySingular else v2.dayPlural
        v3.text = dayPlural
        v3.variant = a1.badgeVariant

        return createElement(Badge, v3)
    end

    return nil
end