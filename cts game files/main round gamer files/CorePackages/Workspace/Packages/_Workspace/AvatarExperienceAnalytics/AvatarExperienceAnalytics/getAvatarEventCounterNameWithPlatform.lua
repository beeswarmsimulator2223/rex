-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.getAvatarEventCounterNameWithPlatform
-- Decompile time: 1.75 ms

local UserInputService = game:GetService("UserInputService")
local Parent = (script:FindFirstAncestor("AvatarExperienceAnalytics")).Parent
local isSpatial = (require(Parent.AppCommonLib)).isSpatial

return function(a1) -- Line: 8; upvalues: UserInputService (val), isSpatial (val); types: a1: string
    local Platform = UserInputService:GetPlatform()

    if isSpatial() then
        return "VR" .. a1
    end

    if Platform == Enum.Platform.Android then
        return "Android" .. a1
    end

    if Platform == Enum.Platform.IOS then
        return "IOS" .. a1
    end

    if Platform == Enum.Platform.Windows then
        return "Windows" .. a1
    end

    if Platform == Enum.Platform.OSX then
        return "OSX" .. a1
    end

    if Platform ~= Enum.Platform.PS4 and Platform ~= Enum.Platform.PS5 then
        if Platform == Enum.Platform.XBoxOne or Platform == Enum.Platform.XBox360 then
            a1 = "Xbox-" .. a1
        end

        return a1
    end

    return "PlayStation" .. a1
end