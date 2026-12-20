-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChatPrompt.Components.VoiceChatPrompt
-- Decompile time: 2.09 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local FFlagVoiceChatBanDurationUseServerTime = require(script.Parent.Parent.Parent.VoiceChat.Flags.FFlagVoiceChatBanDurationUseServerTime)
local InGameMenuPolicy = require(script.Parent.Parent.Parent.InGameMenu.InGameMenuPolicy)
local VoiceChatPromptFrame = require(script.Parent.VoiceChatPromptFrame)
local v1 = Roact.PureComponent:extend("VoiceChatPrompt")
v1.validateProps = t.strictInterface({
    promptSignal = t.optional(t.RBXScriptSignal),
    errorText = t.optional(t.string),
    bannedUntil = t.optional(
        if not FFlagVoiceChatBanDurationUseServerTime then
            t.string
        else
            t.interface({minutes = t.number, absoluteSeconds = t.number})
    ),
    onContinueFunc = t.optional(t.callback),
    onPrimaryActivated = t.optional(t.callback),
    onSecondaryActivated = t.optional(t.callback),
    onReadyForSignal = t.optional(t.callback),
    Analytics = t.optional(t.table),
    VoiceChatServiceManager = t.optional(t.table),
    policyMapper = t.optional(t.callback),
    settingsAppAvailable = t.optional(t.boolean),
})

function v1.render(a1) -- Line: 34; upvalues: Roact (val), InGameMenuPolicy (val), VoiceChatPromptFrame (val)
    return Roact.createElement(
        "ScreenGui",
        {
            AutoLocalize = false,
            DisplayOrder = 9,
            IgnoreGuiInset = true,
            OnTopOfCoreBlur = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        },
        {
            PolicyProvider = Roact.createElement(
                InGameMenuPolicy.Provider,
                {policy = {a1.props.policyMapper or InGameMenuPolicy.Mapper}},
                {Content = Roact.createElement(VoiceChatPromptFrame, a1.props)}
            ),
        }
    )
end

return v1