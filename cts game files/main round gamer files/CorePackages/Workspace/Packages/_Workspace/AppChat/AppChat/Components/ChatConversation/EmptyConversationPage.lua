-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.EmptyConversationPage
-- Decompile time: 2.02 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useIsChatUserMessagesEnabled = require(AppChat.Hooks.useIsChatUserMessagesEnabled)
local loadFoundationCloudAsset = require(AppChat.Utils.loadFoundationCloudAsset)
local u24 = loadFoundationCloudAsset("pictograms/chat")
local u28 = loadFoundationCloudAsset("pictograms/voice_chat")

return React.memo(function()
    -- Line: 15
    -- upvalues: useTokens (val), useIsChatUserMessagesEnabled (val), React (val), Foundation (val), u28 (val)
    -- upvalues: u24 (val)
    return React.createElement(
        Foundation.View,
        {tag = "size-full"},
        {
            ChatIcon = React.createElement(
                Foundation.Image,
                {
                    tag = "position-center-center anchor-center-center",
                    Image = if not (useIsChatUserMessagesEnabled()) then u24 else u28,
                    imageStyle = (useTokens()).Color.Content.Emphasis,
                    ScaleType = Enum.ScaleType.Fit,
                    Size = UDim2.new(0, 320, 0, 320),
                }
            ),
        }
    )
end)