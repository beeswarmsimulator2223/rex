-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getIsDeleteWarningModalOptedOut
-- Decompile time: 1.38 ms

local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)
local getLocalUserId = require(Parent.Utils.getLocalUserId)
local getUserIdsFromString = require(Parent.Utils.getUserIdsFromString)

return function()
    -- Line: 10
    -- upvalues: AppStorageService (val), Constants (val), getUserIdsFromString (val), getLocalUserId (val)
    -- upvalues: Players (val)
    local success, err = pcall(function() -- Line: 11; upvalues: AppStorageService (upval), Constants (upval)
        return AppStorageService:GetItem(Constants.DeleteWarningModalOptOutStorageKey)
    end)

    if success and err ~= "" and (getUserIdsFromString(err))[getLocalUserId(Players) or ""] then
        return true
    end

    return false
end