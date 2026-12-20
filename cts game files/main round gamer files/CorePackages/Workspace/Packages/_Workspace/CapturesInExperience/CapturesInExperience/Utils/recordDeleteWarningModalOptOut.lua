-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.recordDeleteWarningModalOptOut
-- Decompile time: 2.24 ms

local AppStorageService = game:GetService("AppStorageService")
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Dash = require(Parent_2.Dash)
local Constants = require(Parent.Constants)
local EventNames = require(Parent.Analytics.EventNames)
local getLocalUserId = require(Parent.Utils.getLocalUserId)
local getUserIdsFromString = require(Parent.Utils.getUserIdsFromString)

return function(a1)
    -- Line: 14
    -- upvalues: AppStorageService (val), Constants (val), getUserIdsFromString (val), getLocalUserId (val)
    -- upvalues: Players (val), Dash (val), EventNames (val)
    local success, err = pcall(function() -- Line: 15; upvalues: AppStorageService (upval), Constants (upval)
        return AppStorageService:GetItem(Constants.DeleteWarningModalOptOutStorageKey)
    end)

    if not success then
        return
    end

    local v1 = getUserIdsFromString(err)
    v1[getLocalUserId(Players) or ""] = true
    local u19 = table.concat(Dash.keys(v1), ",")

    if not (pcall(function() -- Line: 28; upvalues: AppStorageService (upval), Constants (upval), u19 (val)
        AppStorageService:SetItem(Constants.DeleteWarningModalOptOutStorageKey, u19)
        AppStorageService:Flush()
    end)) then
        return
    end

    a1.fireEvent(EventNames.CapturesDeleteWarningModalOptedOut)
end