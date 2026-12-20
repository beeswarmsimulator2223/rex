-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.GetCurrentHumanoidDescription
-- Decompile time: 1.15 ms

local CorePackages = game:GetService("CorePackages")
local Players = game:GetService("Players")
local Promise = require(CorePackages.Packages.Promise)

return function() -- Line: 6; upvalues: Promise (val), Players (val)
    return Promise.new(function(a1, a2) -- Line: 7; upvalues: Players (upval)
        local success, err = pcall(function() -- Line: 8; upvalues: Players (upval)
            return Players:GetHumanoidDescriptionFromUserIdAsync(Players.LocalPlayer.UserId)
        end)

        if success then
            a1(err)
            return
        end

        a2()
    end)
end