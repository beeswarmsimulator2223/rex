-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Backgrounds.isPlusExclusiveBackground
-- Decompile time: 0.84 ms

local getTemporaryPlusBackgroundIds = require(script.Parent.getTemporaryPlusBackgroundIds)
return function(a1, a2) -- Line: 3; upvalues: getTemporaryPlusBackgroundIds (val); types: a2: boolean?
    if a2 ~= nil then
        return a2
    end

    local v1, v2 = getTemporaryPlusBackgroundIds()

    if v2 then
        return a1 ~= nil
    end

    local v3 = false

    if a1 ~= nil then
        v3 = v1[tostring(a1)] == true
    end

    return v3
end