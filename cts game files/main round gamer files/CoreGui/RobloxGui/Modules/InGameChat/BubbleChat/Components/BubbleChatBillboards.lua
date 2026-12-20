-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Components.BubbleChatBillboards
-- Decompile time: 3.28 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

game:GetService("Players")

local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Cryo = require(CorePackages.Packages.Cryo)
local Constants = require(script.Parent.Parent.Constants)
local u49 = require(script.Parent.Parent.Logger)(script.Name)
local BubbleChatBillboard = require(script.Parent.BubbleChatBillboard)
local GetFFlagBubbleVoiceIndicatorSetting = require(RobloxGui.Modules.Flags.GetFFlagBubbleVoiceIndicatorSetting)
local v1 = Roact.Component:extend("ChatBillboards")
v1.validateProps = t.strictInterface({
    userMessages = t.map(t.string, t.array(t.string)),
    bubbleChatEnabled = t.boolean,
    voiceEnabled = t.boolean,
    participants = t.map(t.string, t.string),
})

function v1.getDerivedStateFromProps(a1, a2) -- Line: 33; upvalues: Cryo (val)
    return {
        userMessages = Cryo.Dictionary.join(
            a2.userMessages or {},
            a1.userMessages
        ),
    }
end

function v1.init(a1) -- Line: 42; upvalues: u49 (val), Cryo (val)
    u49:debug("Initializing")
    a1:setState({userMessages = {}})

    function a1.onBillboardFadeOut(a1_2) -- Line: 48; upvalues: a1 (val), Cryo (upval)
        local v1 = {}
        local join = Cryo.Dictionary.join
        local userMessages = a1.state.userMessages
        local v2 = {}
        v2[a1_2] = Cryo.None
        v1.userMessages = join(userMessages, v2)

        a1:setState(v1)
    end
end

function v1.render(a1) -- Line: 55; upvalues: Constants (val), u49 (val), Roact (val), BubbleChatBillboard (val)
    local v1

    if not a1.props.voiceEnabled and not a1.props.bubbleChatEnabled then
        return
    end

    local v2 = {}

    for k, v in pairs(a1.state.userMessages) do
        v2[k] = false
    end

    for k2, i in pairs(a1.props.participants) do
        if i ~= Constants.VOICE_STATE.HIDDEN then
            v2[k2] = true
        end
    end

    local v3 = {}

    for k3, j in pairs(v2) do
        u49:trace("Rendering billboard for ...{}", (string.sub(tostring(k3), -4)))

        v1 = "BubbleChat_" .. k3
        v3[v1] = (Roact.createElement(
            BubbleChatBillboard,
            {
                userId = k3,
                onFadeOut = a1.onBillboardFadeOut,
                voiceEnabled = a1.props.voiceEnabled and j,
                bubbleChatEnabled = a1.props.bubbleChatEnabled,
            }
        ))
    end

    return Roact.createElement(
        "ScreenGui",
        {ResetOnSpawn = false},
        v3
    )
end

return RoactRodux.connect(function(a1) -- Line: 93; upvalues: GetFFlagBubbleVoiceIndicatorSetting (val)
    local voiceEnabled = a1.components.voiceEnabled

    if GetFFlagBubbleVoiceIndicatorSetting() then
        voiceEnabled = a1.components.voiceEnabled and a1.chatSettings.Voice.ShowIndicator
    end

    return {
        userMessages = a1.userMessages,
        voiceEnabled = voiceEnabled,
        bubbleChatEnabled = a1.components.bubbleChatEnabled,
        participants = a1.voiceState,
    }
end)(v1)