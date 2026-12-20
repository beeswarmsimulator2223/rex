-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.RedVoiceDot
-- Decompile time: 3.11 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local React = require(CorePackages.Packages.React)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local ChromeShared = script.Parent.Parent.ChromeShared
local GetStyleTokens = require(ChromeShared.Utility.GetStyleTokens)
local FFlagExpChatContinuousListeningChatIconDot = require(CorePackages.Workspace.Packages.SharedFlags).FFlagExpChatContinuousListeningChatIconDot
local RedDot = if not FFlagExpChatContinuousListeningChatIconDot then
    nil
else
    require(script.Parent.RedDot)
local useVoiceState = require(RobloxGui.Modules.VoiceChat.Hooks.useVoiceState)
local Constants = require(RobloxGui.Modules.VoiceChat.Constants)
local v1 = GetStyleTokens()
local u62 = Color3.new(0.918, 0.2, 0.137)
local u70 = UDim2.new(0, v1.Size.Size_100, 0, v1.Size.Size_100)

return function(a1)
    -- Line: 21
    -- upvalues: useVoiceState (val), Players (val), Constants (val), FFlagExpChatContinuousListeningChatIconDot (val)
    -- upvalues: React (val), RedDot (val), u70 (val), u62 (val)
    local v1 = useVoiceState(Players.LocalPlayer and Players.LocalPlayer.UserId or 0)
    local v2 = true

    if v1 ~= Constants.VOICE_STATE.INACTIVE then
        v2 = v1 == Constants.VOICE_STATE.TALKING
    end

    if FFlagExpChatContinuousListeningChatIconDot then
        return React.createElement(
            RedDot,
            {name = "RedVoiceDot", position = a1.position, visible = v2}
        )
    end

    return React.createElement(
        "Frame",
        {
            Name = "RedVoiceDot",
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = a1.position,
            Size = u70,
            BackgroundColor3 = u62,
            Visible = v2,
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
        }
    )
end