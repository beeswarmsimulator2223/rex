-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiCountdownTextIconRow
-- Decompile time: 1.84 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local SduiTextIconRow = require(ServerDrivenUi.Content.SduiTextIconRow)
local useCountdownSubtitleTextBinding = (require(Parent.GameCollections)).useCountdownSubtitleTextBinding

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), useCountdownSubtitleTextBinding (val), React (val), SduiTextIconRow (val), Cryo (val)
    local v1 = useTokens()
    local fontStyle = a1.fontStyle or v1.Typography.BodyMedium
    local textColor = a1.textColor or v1.Color.Content.Default.Color3

    return React.createElement(
        SduiTextIconRow,
        Cryo.Dictionary.join(
            {
                testId = "--sdui-countdown-text-icon-row",
                gap = a1.gap or v1.Gap.XXSmall,
                fontStyle = fontStyle,
                textColor = textColor,
                textFlexMode = Enum.UIFlexMode.Shrink,
                icon = a1.icon,
                iconWidth = a1.iconWidth or v1.Size.Size_400,
                iconColor = textColor,
                selectable = a1.onActivated ~= nil,
            },
            a1,
            {
                text = useCountdownSubtitleTextBinding(a1.endTimestamp, a1.formatStringHoursMinutes, a1.defaultString),
            }
        )
    )
end)