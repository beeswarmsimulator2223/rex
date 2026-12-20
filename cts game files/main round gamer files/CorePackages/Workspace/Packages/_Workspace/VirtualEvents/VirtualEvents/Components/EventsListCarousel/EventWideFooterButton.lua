-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventsListCarousel.EventWideFooterButton
-- Decompile time: 10.46 ms

local Parent = script:FindFirstAncestor("VirtualEvents").Parent
local React = require(Parent.React)
local Style = require(Parent.Style)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Foundation = require(Parent.Foundation)
local useDesignTokens = Style.useDesignTokens
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FooterCornerButtonStyle = (require(Parent.GameTile)).FooterCornerButtonStyle

return function(a1)
    -- Line: 20
    -- upvalues: useDesignTokens (val), useTokens (val), useLocalization (val), FooterCornerButtonStyle (val)
    -- upvalues: React (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    local v2 = useTokens()
    local v3 = useLocalization({
        notifyMe = "Feature.VirtualEvents.NotifyMe",
        unfollowEvent = "Feature.VirtualEvents.UnfollowEvent",
        joinEvent = "Feature.VirtualEvents.JoinEvent",
    })
    local Color3 = v1.Color.ActionEmphasis.Background.Color3
    local Color3_2 = v1.Color.ActionEmphasis.Foreground.Color3
    local joinEvent = v3.joinEvent

    if a1.buttonStyle == FooterCornerButtonStyle.Follow then
        Color3 = v2.Color.ActionSubEmphasis.Background.Color3
        Color3_2 = v2.Color.ActionSubEmphasis.Foreground.Color3
        joinEvent = v3.notifyMe
    elseif a1.buttonStyle == FooterCornerButtonStyle.Following then
        Color3_2 = v2.Color.ActionStandard.Foreground.Color3
        joinEvent = v3.unfollowEvent
    end

    local v4 = a1.buttonStyle == FooterCornerButtonStyle.Following
    local v5 = if not a1.disabled then 0 else 0.5
    local createElement = React.createElement
    local v6 = {
        Size = UDim2.new(1, 0, 0, v1.Size.Size_700),
        Position = UDim2.new(0, 0, 1, 0),
        AnchorPoint = Vector2.new(0, 1),
        TextSize = v1.Size.Size_350,
        FontFace = normalizeFontFace(v2.Typography.HeadingSmall.Font),
        BackgroundColor3 = Color3,
        TextColor3 = Color3_2,
        AutoButtonColor = false,
        Text = joinEvent,
        BackgroundTransparency = if not v4 then v5 else 1,
        TextTransparency = v5,
    }
    v6[React.Event.Activated] = a1.onActivated

    return createElement(
        "TextButton",
        v6,
        {
            EventButtonCorners = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v1.Size.Size_200)}
            ),
            OutlineFrame = if not v4 then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, -2, 1, -2),
                        Position = UDim2.new(0, 1, 0, 1),
                    },
                    {
                        OutlineCorner = React.createElement(
                            "UICorner",
                            {CornerRadius = UDim.new(0, v1.Size.Size_200 - 2)}
                        ),
                        OutlineStroke = React.createElement(
                            "UIStroke",
                            {Thickness = 1, Color = Color3_2, Transparency = v5}
                        ),
                    }
                ),
        }
    )
end