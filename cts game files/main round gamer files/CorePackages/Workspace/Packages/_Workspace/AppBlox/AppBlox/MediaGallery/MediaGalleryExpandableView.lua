-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.MediaGalleryExpandableView
-- Decompile time: 17.96 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local UIBlox = require(Parent.UIBlox)
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useCursor = UIBlox.App.SelectionCursor.useCursor
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local View = Foundation.View
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppEdpConsoleMediaGalleryVideo = SharedFlags.FFlagLuaAppEdpConsoleMediaGalleryVideo
local FFlagLuaAppEdpConsoleMediaGalleryVideoPlayIcon = SharedFlags.FFlagLuaAppEdpConsoleMediaGalleryVideoPlayIcon
local Constants = require(script.Parent.Constants)

require(script.Parent.MediaGalleryTypes)

local u60 = {
    titleText = "Media",
    numItemsShown = 4,
    itemAspectRatio = 1.7777777777777777,
    animationConfig = {dampingRatio = 1, frequency = 6.666666666666667},
}

function u60.onActivated() -- Line: 39
end

function u60.onSelectionGained() -- Line: 40
end

function u60.exitFullscreen() -- Line: 41
end

return function(a1)
    -- Line: 79
    -- upvalues: Cryo (val), u60 (val), useStyle (val), FFlagLuaAppEdpConsoleMediaGalleryVideoPlayIcon (val)
    -- upvalues: useTokens (val), Constants (val), ReactOtter (val), React (val), useCursor (val)
    -- upvalues: useSelectionCursor (val), CursorKind (val), View (val), Icon (val), IconSize (val)
    -- upvalues: FFlagLuaAppEdpConsoleMediaGalleryVideo (val), StyledTextLabel (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u60, a1)
    local v1 = useStyle()
    local u12 = if not FFlagLuaAppEdpConsoleMediaGalleryVideoPlayIcon then nil else useTokens()
    local v2 = Cryo.Dictionary.join(
        Constants.getDefaultStyleProps(v1),
        u6.styleProps or {}
    )
    local borderRadius = v2.borderRadius
    local gutter = v2.gutter
    local contentGap = v2.contentGap
    local titleFont = v2.titleFont
    local titleTextColor = v2.titleTextColor
    local v3, u38 = ReactOtter.useAnimatedBinding(0)
    local u42, u43 = React.useState(Vector2.zero)
    local useCallback = React.useCallback
    local v4 = {gutter, u6.itemAspectRatio, u6.numItemsShown}
    local v5 = useCallback(
        function(a1, a2, a3, a4) -- Line: 96; upvalues: gutter (val), u6 (val), u43 (val); types: a2: boolean
            local v1 = (a1.AbsoluteSize.X - gutter * (u6.numItemsShown - 1))
                / u6.numItemsShown
            u43(Vector2.new(v1, v1 / u6.itemAspectRatio))
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {
        u6.expandableAreaHeightOffset,
        u6.animationConfig,
        u6.exitFullscreen,
        u6.mediaGalleryGainFocused,
    }
    local v7 = useCallback_2(
        function(a1, a2, a3, a4)
            -- Line: 110
            -- upvalues: u38 (val), ReactOtter (upval), u6 (val)
            -- types: a1: userdata?, a2: boolean, a3: userdata?, a4: userdata?
            if not a1 then
                return nil
            end

            local v1 = false

            if a4 ~= nil then
                v1 = a4:IsDescendantOf(a1)
            end

            local v2 = false

            if a3 ~= nil then
                v2 = a3:IsDescendantOf(a1)
            end

            if v1 and not v2 then
                u38(ReactOtter.spring(u6.expandableAreaHeightOffset, u6.animationConfig))
                u6.mediaGalleryGainFocused(true)

                return nil
            end

            if not (not v1 and v2) then
                return nil
            end

            local v3 = false

            if a4 ~= nil then
                v3 = a3.AbsolutePosition.Y < a4.AbsolutePosition.Y
            end

            if not v3 then
                u38(ReactOtter.spring(0, u6.animationConfig))
            end

            u6.exitFullscreen()
            u6.mediaGalleryGainFocused(false)

            return nil
        end,
        v6
    )
    v4 = useCursor(borderRadius)
    v6 = useSelectionCursor(CursorKind.Invisible)
    local u71 = if not u6.showCursor then v6 else v4
    local useMemo = React.useMemo
    local v8 = {}
    local items = u6.items
    local onActivated = u6.onActivated
    local onSelectionGained = u6.onSelectionGained
    v8[1] = u42
    v8[2] = items
    v8[3] = onActivated
    v8[4] = onSelectionGained
    v8[5] = u71
    v8[6] = borderRadius
    v8[7] = if not FFlagLuaAppEdpConsoleMediaGalleryVideoPlayIcon then nil else u12

    return React.createElement(
        "CanvasGroup",
        {
            BackgroundTransparency = 1,
            GroupTransparency = u6.groupTransparency,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ref = if not FFlagLuaAppEdpConsoleMediaGalleryVideo then nil else u6.rootRef,
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, contentGap),
                }
            ),
            ExpandableArea = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = v3:map(function(a1) -- Line: 229
                        return UDim2.new(1, 0, 0, a1)
                    end),
                }
            ),
            Title = React.createElement(
                StyledTextLabel,
                {
                    layoutOrder = 2,
                    text = u6.titleText,
                    fontStyle = titleFont,
                    colorStyle = titleTextColor,
                    textXAlignment = Enum.TextXAlignment.Left,
                    size = UDim2.new(1, 0, 0, if not titleFont.RelativeSize then titleFont.FontSize else titleFont.RelativeSize * v1.Font.BaseSize),
                }
            ),
            MediaGallery = React.createElement(
                "ScrollingFrame",
                {
                    Size = UDim2.new(1, 0, 0, u42.Y),
                    BackgroundTransparency = 1,
                    AutomaticCanvasSize = Enum.AutomaticSize.XY,
                    ScrollBarImageTransparency = 1,
                    ScrollBarThickness = 0,
                    ScrollingDirection = Enum.ScrollingDirection.X,
                    Selectable = false,
                    LayoutOrder = 3,
                    [React.Change.AbsoluteSize] = v5,
                    [React.Event.SelectionChanged] = v7,
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, gutter),
                        }
                    ),
                    Items = React.createElement(
                        React.Fragment,
                        {},
                        (useMemo(
                            function()
                                -- Line: 161
                                -- upvalues: u6 (val), React (upval), u42 (val), u71 (val), borderRadius (val)
                                -- upvalues: FFlagLuaAppEdpConsoleMediaGalleryVideoPlayIcon (upval), View (upval)
                                -- upvalues: Icon (upval), IconSize (upval), u12 (val)
                                local createElement, v1, v2, v3
                                local v4 = {}
                                local v5 = nil
                                local v6 = nil

                                for i, j in u6.items, v5, v6 do
                                    v2 = "Item" .. i
                                    createElement = React.createElement
                                    v3 = {
                                        LayoutOrder = i,
                                        Size = UDim2.fromOffset(u42.X, u42.Y),
                                        Image = j.imageId,
                                        ScaleType = Enum.ScaleType.Crop,
                                        BackgroundTransparency = 1,
                                        AutoButtonColor = false,
                                        SelectionImageObject = u71,
                                    }

                                    v3[React.Event.Activated] = function() -- Line: 172; upvalues: u6 (upval), i (val)
                                        u6.onActivated(i)
                                    end

                                    v3[React.Event.SelectionGained] = function()
                                        -- Line: 175
                                        -- upvalues: u6 (upval), i (val)
                                        u6.onSelectionGained(i)
                                    end

                                    v1 = {
                                        Corner = React.createElement(
                                            "UICorner",
                                            {CornerRadius = borderRadius}
                                        ),
                                    }
                                    v1.PlayIcon = if not FFlagLuaAppEdpConsoleMediaGalleryVideoPlayIcon
                                        or not j.videoId then
                                        nil
                                    else
                                        React.createElement(
                                            View,
                                            {
                                                tag = "auto-xy padding-medium radius-circle bg-over-media-100",
                                                ZIndex = 2,
                                                AnchorPoint = Vector2.new(0.5, 0.5),
                                                Position = UDim2.fromScale(0.5, 0.5),
                                                selection = {Selectable = false},
                                            },
                                            {
                                                Icon = React.createElement(
                                                    Icon,
                                                    {name = "play-large", size = IconSize.Medium, style = u12.Color.Content.Emphasis}
                                                ),
                                            }
                                        )
                                    v4[v2] = (createElement("ImageButton", v3, v1))
                                end

                                return v4
                            end,
                            v8
                        ))
                    ),
                }
            ),
        }
    )
end