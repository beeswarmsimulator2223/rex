-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Components.ChatLineReportInfo
-- Decompile time: 2.39 ms

local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Foundation = require(Parent.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local Constants = require(ChatLineReporting.Common.Constants)
local u29 = {
    stiffness = 400,
    damping = 40,
    mass = 1,
    restingPositionLimit = 0.5,
    restingVelocityLimit = 0.1,
}

return function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), React (val), useLocalization (val), Constants (val), ReactOtter (val), u29 (val)
    -- upvalues: View (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useTokens()
    local u6, u7 = React.useState(false)
    local v2 = useLocalization(Constants.ChatLineLocalizationKeys)
    local useEffect = React.useEffect
    local v3 = {a1.visible}

    useEffect(
        function() -- Line: 37; upvalues: u7 (val), a1 (val)
            u7(a1.visible)
        end,
        v3
    )

    local v4, u23 = ReactOtter.useAnimatedBinding(
        1,
        function() -- Line: 41
        end
    )
    local v5 = {u6}
    local u29_2 = React.useMemo(
        function() -- Line: 43; upvalues: u6 (val)
            if u6 then
                return 0
            end

            return 1
        end,
        v5
    )
    local v6 = {u29_2}

    React.useEffect(
        function() -- Line: 47; upvalues: u23 (val), ReactOtter (upval), u29_2 (val), u29 (upval)
            u23(ReactOtter.spring(u29_2, u29))
        end,
        v6
    )

    local createElement = React.createElement
    v6 = {
        Active = v4:map(function(a1) -- Line: 52
            return a1 == 0
        end),
        AutoButtonColor = false,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Selectable = false,
        Size = UDim2.new(1, 0, 1, 0),
        Text = "",
    }

    v6[React.Event.Activated] = function() -- Line: 61; upvalues: u7 (val)
        u7(false)
    end

    v6.ZIndex = v4:map(function(a1) -- Line: 65; types: a1: number
        return (1 - a1) * 4
    end)

    return createElement(
        "TextButton",
        v6,
        {
            InfoTextFrame = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    ZIndex = 2,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = v4:map(function(a1) -- Line: 73; types: a1: number
                        return (UDim2.new(1, 0, 0, 60)):Lerp(UDim2.new(1, 0, 0, 0), a1)
                    end),
                },
                {
                    InfoTextContainer = React.createElement(
                        View,
                        {
                            tag = "bg-over-media-0 radius-medium anchor-bottom-left position-bottom-left",
                            Size = UDim2.new(1, 0, 1, -8),
                        },
                        {
                            InfoText = React.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    FontFace = normalizeFontFace(v1.Typography.BodySmall.Font),
                                    Text = v2.InfoTextKey,
                                    TextColor3 = v1.Color.Content.Default.Color3,
                                    TextSize = v1.Typography.BodySmall.FontSize,
                                    Size = UDim2.new(1, 0, 1, 0),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end