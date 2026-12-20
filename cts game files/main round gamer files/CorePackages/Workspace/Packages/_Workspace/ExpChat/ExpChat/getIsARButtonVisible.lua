-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.getIsARButtonVisible
-- Decompile time: 2.67 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)

require(ExpChat.Stores.GetPresetChatStore.createPresetChatStore)

local isChatRegionLocked = require(ExpChat.isChatRegionLocked)
local showChatEnabledUI = require(ExpChat.showChatEnabledUI)
local FFlagExpChatTopBannerForPresetChatAccess = ExpChat.Flags.FFlagExpChatTopBannerForPresetChatAccess
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled

return function(a1, a2, a3)
    -- Line: 30
    -- upvalues: isChatRegionLocked (val), showChatEnabledUI (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: FFlagExpChatTopBannerForPresetChatAccess (val)
    -- types: a1: string, a2: boolean
    if isChatRegionLocked() then
        return false
    end

    if showChatEnabledUI(a1) then
        return true
    end

    if FFlagExpChatPresetChatEnabled and FFlagExpChatTopBannerForPresetChatAccess then
        return a2 and a3 ~= "Disabled"
    end

    return false
end