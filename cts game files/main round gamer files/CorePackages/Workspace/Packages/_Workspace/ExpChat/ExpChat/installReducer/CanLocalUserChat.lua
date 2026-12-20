-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.CanLocalUserChat
-- Decompile time: 1.71 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local Actions = ExpChat.Actions
local ChatPrivacySettingsReceived = require(Actions.ChatPrivacySettingsReceived)
local ChatPrivacySettingsFetchFailed = require(Actions.ChatPrivacySettingsFetchFailed)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ChatPrivacySettingsReceived.name] = function(a1, a2) -- Line: 10
    return a2.canUserChat
end

v1[ChatPrivacySettingsFetchFailed.name] = function(a1, a2) -- Line: 14
    return false
end

return createReducer(false, v1)