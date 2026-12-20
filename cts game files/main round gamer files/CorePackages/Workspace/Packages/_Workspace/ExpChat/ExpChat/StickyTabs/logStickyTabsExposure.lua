-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.StickyTabs.logStickyTabsExposure
-- Decompile time: 1.47 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Players = game:GetService("Players")
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)
local u23 = game:DefineFastString("ExpChatStickyTabsIxpLayer", "User.Communication.SwitchChatTab.HasChatAccess.UserId")
local u24 = false

return function(a1, a2)
    -- Line: 15
    -- upvalues: u24 (ref), Players (val), isUserChatEnabled (val), IXPServiceWrapper (val), u23 (val)
    -- types: a1: string, a2: string?
    if u24 or a1 == a2 then
        return
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil and isUserChatEnabled(LocalPlayer.ChatAvailabilityStatus) then
        u24 = true
        IXPServiceWrapper:LogFlagLinkedUserLayerExposure(u23)
    end
end