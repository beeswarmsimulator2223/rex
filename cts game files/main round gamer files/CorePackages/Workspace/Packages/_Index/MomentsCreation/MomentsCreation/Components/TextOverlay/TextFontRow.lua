-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.TextFontRow
-- Decompile time: 7.75 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local Constants = require(MomentsCreation.Constants)

require(MomentsCreation.Types.CreationFlowTypes)

local useTextFontRowState = require(MomentsCreation.Components.TextOverlay.useTextFontRowState)
local FFlagMomentsTextOverlayColorPickerIcon = require(MomentsCreation.Flags.FFlagMomentsTextOverlayColorPickerIcon)
local u36 = {}
local v1 = {label = "Builder", font = Enum.Font.BuilderSansMedium}
local v2 = {label = "Source Sans", font = Enum.Font.SourceSans}
local v3 = {label = "Luckiest Guy", font = Enum.Font.LuckiestGuy}
local v4 = {label = "Bangers", font = Enum.Font.Bangers}
local v5 = {label = "Permanent Marker", font = Enum.Font.PermanentMarker}
local v6 = {label = "Creepster", font = Enum.Font.Creepster}
local v7 = {label = "Arcade", font = Enum.Font.Arcade}
local v8 = {label = "Sci-Fi", font = Enum.Font.SciFi}
local v9 = {label = "Indie Flower", font = Enum.Font.IndieFlower}
local v10 = {label = "Grenze Gotisch", font = Enum.Font.GrenzeGotisch}
local v11 = {label = "Special Elite", font = Enum.Font.SpecialElite}
u36[1] = v1
u36[2] = v2
u36[3] = v3
u36[4] = v4
u36[5] = v5
u36[6] = v6
u36[7] = v7
u36[8] = v8
u36[9] = v9
u36[10] = v10
u36[11] = v11
local u59 = {Transparency = 0}
u59.Color3 = Color3.fromRGB(32, 34, 39)

return function(a1)
    -- Line: 58
    -- upvalues: useTokens (val), useTextFontRowState (val), u36 (val), React (val), View (val)
    -- upvalues: FFlagMomentsTextOverlayColorPickerIcon (val), Text (val), u59 (val), Constants (val), Foundation (val)
    -- upvalues: IconButton (val), BuilderIcons (val)
    -- types: a1: table
    local Surface_0, createElement_7, v1, v2, v3, v4
    local v5 = useTokens()
    local u227 = useTextFontRowState(a1.controller)
    local v6 = {}
    local v7 = nil
    local v8 = nil

    for i, j in u36, v7, v8 do
        v4 = u227.font == j.font
        v1 = "Chip" .. i
        createElement_7 = React.createElement
        v2 = {
            tag = "row align-x-center align-y-center size-0-800 auto-x radius-circle clip",
            LayoutOrder = i,
        }
        v3 = {
            left = UDim.new(0, v5.Padding.Medium),
            right = UDim.new(0, v5.Padding.Medium),
        }
        v3.top = if not FFlagMomentsTextOverlayColorPickerIcon then
            nil
        else
            if j.font ~= Enum.Font.LuckiestGuy then
                nil
            else
                UDim.new(0, v5.Size.Size_100)
        v2.padding = v3
        Surface_0 = if not v4 then
            v5.Color.ActionStandard.Background
        else
            v5.Inverse.Surface.Surface_0
        v2.backgroundStyle = Surface_0

        function v2.onActivated() -- Line: 82; upvalues: u227 (val), j (val), i (val)
            u227.onChipActivated(j.font, i)
        end

        v6[v1] = (createElement_7(
            View,
            v2,
            {
                Label = React.createElement(
                    Text,
                    {
                        tag = "shrink auto-x text-label-medium text-truncate-end",
                        Text = j.label,
                        fontStyle = {Font = j.font},
                        textStyle = if not v4 then v5.Color.ActionStandard.Foreground else u59,
                    }
                ),
            }
        ))
    end

    return React.createElement(
        View,
        {
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.new(1, 0, 0, Constants.TextOverlay.PickerRowHeight),
        },
        {
            Scroll = React.createElement(
                Foundation.ScrollView,
                {
                    Size = UDim2.new(1, 0, 1, 0),
                    scrollingFrameRef = u227.scrollingFrameRef,
                    onCanvasPositionChanged = u227.onScrollViewportChanged,
                    onAbsoluteCanvasSizeChanged = u227.onScrollViewportChanged,
                    onAbsoluteWindowSizeChanged = u227.onScrollViewportChanged,
                    scroll = {
                        scrollBarVisibility = Foundation.Enums.Visibility.None,
                        ScrollingDirection = Enum.ScrollingDirection.X,
                        AutomaticCanvasSize = Enum.AutomaticSize.X,
                    },
                },
                {
                    Row = React.createElement(
                        View,
                        {tag = "row align-y-center gap-medium size-0-full auto-x padding-x-large"},
                        v6
                    ),
                }
            ),
            LeftChevron = if not u227.showLeftChevron then
                nil
            else
                React.createElement(
                    View,
                    {ZIndex = 2, tag = "position-center-left anchor-center-left auto-xy"},
                    {
                        Icon = React.createElement(
                            IconButton,
                            {
                                icon = BuilderIcons.Icon.ChevronSmallLeft,
                                onActivated = u227.onLeftChevronActivated,
                                size = Foundation.Enums.InputSize.Medium,
                            }
                        ),
                    }
                ),
            RightChevron = if not u227.showRightChevron then
                nil
            else
                React.createElement(
                    View,
                    {ZIndex = 2, tag = "position-center-right anchor-center-right auto-xy"},
                    {
                        Icon = React.createElement(
                            IconButton,
                            {
                                icon = BuilderIcons.Icon.ChevronSmallRight,
                                onActivated = u227.onRightChevronActivated,
                                size = Foundation.Enums.InputSize.Medium,
                            }
                        ),
                    }
                ),
        }
    )
end