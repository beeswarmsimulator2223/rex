-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Components.selfViewListenerChanged
-- Decompile time: 0.45 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
return {
    selfViewVisibilityUpdatedSignal = require(RobloxGui.Modules.SelfView.selfViewVisibilityUpdatedSignal),
    getSelfViewVisibility = (require(RobloxGui.Modules.SelfView.publicApi)).getSelfViewIsOpenAndVisible,
}