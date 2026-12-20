-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiLineLimitedText
-- Decompile time: 3.10 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local TextSize = require(Parent.TextSize)
local getPreferredTextSizeLineBudget = require(Parent.SduiSharedUtilities).getPreferredTextSizeLineBudget
local SduiText = require(script.Parent.SduiText)
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 21
    -- upvalues: useTokens (val), SignalsReact (val), TextSize (val), getPreferredTextSizeLineBudget (val), React (val)
    -- upvalues: SduiText (val), Cryo (val)
    local v1 = useTokens()
    local v2 = SignalsReact.useSignalState(function(a1) -- Line: 23; upvalues: TextSize (upval)
        return TextSize.getTextSizeStore(a1).getTextSizeOffset(a1)
    end)
    local v3 = math.max(a1.maxLines or 1, 1)
    local fontStyle = a1.fontStyle or v1.Typography.BodyMedium

    return React.createElement(
        SduiText,
        Cryo.Dictionary.join(
            a1,
            {
                automaticSize = Cryo.None,
                maxLines = Cryo.None,
                size = UDim2.new(if not a1.size then UDim.new(1, 0) else a1.size.X, UDim.new(0, (math.ceil(v3 * fontStyle.FontSize * fontStyle.LineHeight + getPreferredTextSizeLineBudget(v2, v3))))),
                textWrapped = if a1.textWrapped == nil then v3 > 1 else a1.textWrapped,
                textTruncate = if a1.textTruncate == nil then
                    Enum.TextTruncate.SplitWord
                else
                    a1.textTruncate,
            }
        )
    )
end