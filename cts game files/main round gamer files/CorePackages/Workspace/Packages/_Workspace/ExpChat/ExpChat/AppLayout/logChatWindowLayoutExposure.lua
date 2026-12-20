-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.AppLayout.logChatWindowLayoutExposure
-- Decompile time: 1.21 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Players = game:GetService("Players")
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)
local u18 = {}

return function(a1)
    -- Line: 12
    -- upvalues: u18 (val), Players (val), isUserChatEnabled (val), IXPServiceWrapper (val)
    -- types: a1: string
    if u18[a1] then
        return
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil and isUserChatEnabled(LocalPlayer.ChatAvailabilityStatus) then
        u18[a1] = true
        IXPServiceWrapper:LogFlagLinkedUserLayerExposure(a1)
    end
end