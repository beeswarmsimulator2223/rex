-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getAppChatNavbarItemConfig
-- Decompile time: 2.07 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Foundation = require(Parent.Foundation)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)

return function() -- Line: 8; upvalues: UniversalAppPolicy (val), Foundation (val)
    local getCanSeeChatTerminology = UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology
    local v1 = UDim2.new(0, 0, 0, 0)
    local v2 = if not getCanSeeChatTerminology() then
        "Feature.Squads.Label.Party"
    else
        "CommonUI.Features.Label.Chat"
    local SpeechBubbleAlignCenter = if not getCanSeeChatTerminology() then
        Foundation.Enums.IconName.TwoPeopleSpeechBubble
    else
        Foundation.Enums.IconName.SpeechBubbleAlignCenter

    return {label = v2, icon = SpeechBubbleAlignCenter, badgeOffset = v1}
end