-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.InfoPeekView
-- Decompile time: 5.20 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Foundation = require(Parent.Foundation)
local PeekView_2 = require(Parent.PeekView)
local PeekView = PeekView_2.PeekView
local PeekViewState = PeekView_2.PeekViewState
local React = require(Parent.React)
local useNavigation = require(Parent.Navigation).useNavigation
local useNavigationProps = (require(Parent.RobloxAppNavigation)).useNavigationProps
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace

return function(a1)
    -- Line: 25
    -- upvalues: useNavigationProps (val), React (val), useNavigation (val), useTokens (val), PeekViewState (val)
    -- upvalues: PeekView (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useNavigationProps(function(a1, a2) -- Line: 26
        return {title = a2.title, body = a2.body}
    end)
    local v2 = React.useRef(nil)
    local u9 = useNavigation()
    local v3 = useTokens()
    local title = a1.title or v1.title
    local body = a1.body or v1.body
    local HeadingSmall = v3.Typography.HeadingSmall
    local Emphasis = v3.Color.Content.Emphasis
    local BodyLarge = v3.Typography.BodyLarge
    local Default = v3.Color.Content.Default

    return React.createElement(
        PeekView,
        {
            hasScrim = true,
            mountAsFullView = true,
            returnToFullView = true,
            showDraggerInClosedState = false,
            thumbstickScrollEnabled = true,
            briefViewContentHeight = UDim.new(0, 0),
            contentFrameRef = v2,
            viewStateChanged = React.useCallback(
                function(a1, a2) -- Line: 46; upvalues: PeekViewState (upval), u9 (val)
                    if a1 == PeekViewState.Closed or a1 == PeekViewState.Hidden then
                        u9.goBack()
                    end
                end,
                {u9}
            ),
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, v3.Padding.Medium),
                }
            ),
            ContentPadding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, v3.Padding.XXLarge),
                    PaddingLeft = UDim.new(0, v3.Padding.XXLarge),
                    PaddingRight = UDim.new(0, v3.Padding.XXLarge),
                    PaddingBottom = UDim.new(0, v3.Padding.XXLarge),
                }
            ),
            TitleText = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    LayoutOrder = 1,
                    Text = title,
                    FontFace = normalizeFontFace(HeadingSmall.Font),
                    TextSize = HeadingSmall.FontSize,
                    TextColor3 = Emphasis.Color3,
                    TextTransparency = Emphasis.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
            ),
            BodyText = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    LayoutOrder = 2,
                    Text = body,
                    FontFace = normalizeFontFace(BodyLarge.Font),
                    TextSize = BodyLarge.FontSize,
                    TextColor3 = Default.Color3,
                    TextTransparency = Default.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.fromScale(1, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
            ),
        }
    )
end