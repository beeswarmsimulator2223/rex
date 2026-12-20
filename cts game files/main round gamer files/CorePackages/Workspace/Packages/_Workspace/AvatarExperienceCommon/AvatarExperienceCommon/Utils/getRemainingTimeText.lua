-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getRemainingTimeText
-- Decompile time: 0.94 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
require(Parent.AvatarExperienceUIKit)

return function(a1, a2) -- Line: 12; types: a2: table
    local unit = a1.unit
    local v1 = a1.value == 1

    if unit == "days" then
        if v1 then
            return a2.daySingular
        end

        return a2.dayPlural
    end

    if unit == "hours" then
        if v1 then
            return a2.hourSingular
        end

        return a2.hourPlural
    end

    if unit == "minutes" then
        if v1 then
            return a2.minuteSingular
        end

        return a2.minutePlural
    end

    if unit ~= "seconds" then
        warn((("getRemainingTimeText: unexpected TimeUnit \"%*\""):format(unit)))
        return nil
    end

    if v1 then
        return a2.secondSingular
    end

    return a2.secondPlural
end