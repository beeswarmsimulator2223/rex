-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.ReleaseHelpers.setupIsRolloutEnabledForUser
-- Decompile time: 0.80 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local throttleUserId = require(script.Parent.throttleUserId)

return function(a1) -- Line: 5; upvalues: dependencies (val), throttleUserId (val); types: a1: function
    return function() -- Line: 6; upvalues: dependencies (upval), throttleUserId (upval), a1 (val)
        local LocalPlayer = dependencies.Players.LocalPlayer

        if LocalPlayer and LocalPlayer.UserId then
            return throttleUserId({throttle = a1(), userId = LocalPlayer.UserId})
        end

        return false
    end
end