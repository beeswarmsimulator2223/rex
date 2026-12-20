-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.installReducer.isUsingGamepad
-- Decompile time: 1.33 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Rodux = require(Parent.Rodux)
local ClientAppLoaded = (require(Parent.ExpChatShared)).Actions.ClientAppLoaded
local LastInputTypeChanged = require(ExpChat.Actions.LastInputTypeChanged)
local createReducer = Rodux.createReducer
local v1 = {}

v1[ClientAppLoaded.name] = function(a1, a2) -- Line: 10; types: a1: boolean
    return a2.isGamepadEnabled
end

v1[LastInputTypeChanged.name] = function(a1, a2) -- Line: 13; types: a1: boolean
    if a2.lastInputTypeUsed == Enum.UserInputType.Gamepad1 then
        return true
    end

    if a2.lastInputTypeUsed == Enum.UserInputType.Keyboard then
        return false
    end

    return a1
end

return createReducer(false, v1)