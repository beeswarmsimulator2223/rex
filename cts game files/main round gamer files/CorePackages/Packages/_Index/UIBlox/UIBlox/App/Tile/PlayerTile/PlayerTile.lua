-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.PlayerTile.PlayerTile
-- Decompile time: 19.12 ms

local App = script:FindFirstAncestor("App")
local Parent_2 = App.Parent
local Core = Parent_2.Core
local Parent = Parent_2.Parent
local t = require(Parent.t)
local Roact = require(Parent.Roact)
local Object = require(Parent.LuauPolyfill).Object
local Cryo = require(Parent.Cryo)
local Dictionary = Cryo.Dictionary
local List = Cryo.List
local Images = require(App.ImageSet.Images)
local validateImageSetData = require(Core.ImageSet.Validator.validateImageSetData)
local ControlState = require(Core.Control.Enum.ControlState)
local withStyle = require(Core.Style.withStyle)
local getContentStyle = require(Core.Button.getContentStyle)
local PlayerTileButton = require(App.Tile.PlayerTile.PlayerTileButton)
local PlayerContext = require(App.Indicator.PlayerContext)
local SpringAnimatedItem = require(Parent_2.Utility.SpringAnimatedItem)
local validateFontInfo = require(Core.Style.Validator.validateFontInfo)
local validateTypographyInfo = require(Parent_2.Core.Style.Validator.validateTypographyInfo)
local Tile = require(App.Tile.BaseTile.Tile)
local u78 = Roact.PureComponent:extend("PlayerTile")
local v1 = t.union(t.string, validateImageSetData)
u78.validateProps = t.strictInterface({
    title = t.optional(t.string),
    subtitle = t.optional(t.string),
    subtitleFontStyle = t.optional(t.union(validateFontInfo, validateTypographyInfo)),
    hasVerifiedBadge = t.optional(t.boolean),
    Selectable = t.optional(t.boolean),
    thumbnail = t.optional(t.union(t.string, t.table)),
    buttons = t.optional(
        t.array(
            t.strictInterface({
                icon = t.optional(v1),
                onActivated = t.optional(t.callback),
                isSecondary = t.optional(t.boolean),
                isDisabled = t.optional(t.boolean),
            })
        )
    ),
    relevancyInfo = t.strictInterface({
        text = t.optional(t.string),
        icon = t.optional(t.union(t.string, t.table)),
        iconSize = t.optional(t.UDim2),
        iconColor = t.optional(t.Color3),
        iconTransparency = t.optional(t.number),
        onActivated = t.optional(t.callback),
        fontStyle = t.optional(t.union(validateFontInfo, validateTypographyInfo)),
        horizontalAlignment = t.optional(t.EnumItem),
        textXAlignment = t.optional(t.EnumItem),
    }),
    tileSize = t.optional(t.UDim2),
    thumbnailFrameSize = t.optional(t.UDim2),
    isCircular = t.optional(t.boolean),
    horizontalAlignment = t.optional(t.EnumItem),
    footerTopPadding = t.optional(t.integer),
    onActivated = t.optional(t.callback),
    forwardedRef = t.optional(t.table),
    openTypeFeatures = t.optional(t.string),
    isRoactGamepadEnabled = t.optional(t.boolean),
    buttonRef = t.optional(t.table),
})
u78.defaultProps = {
    Selectable = false,
    isCircular = false,
    isRoactGamepadEnabled = true,
    buttons = {},
    relevancyInfo = {},
    tileSize = UDim2.new(0, 150, 0, 150),
    onActivated = function() -- Line: 88
    end,
}
local u205 = {dampingRatio = 1, frequency = 4}
local u206 = {[ControlState.Default] = "SystemPrimaryContent"}
local u209 = Images["component_assets/vignette_246"]

local function footer(a1) -- Line: 107; upvalues: withStyle (val), Object (val), Roact (val), PlayerContext (val)
    return withStyle(function(a1_2)
        -- Line: 108
        -- upvalues: Object (upval), a1 (val), Roact (upval), PlayerContext (upval)
        local Tokens = a1_2.Tokens
        local assign = Object.assign
        local v1 = {iconPadding = 0}
        local CaptionMedium = if not a1.playerContext.onActivated then
            Tokens.Typography.BodySmall
        else
            Tokens.Typography.CaptionMedium
        v1.fontStyle = CaptionMedium
        v1.iconTextSpacing = Tokens.Size.Size_100
        v1.iconSize = UDim2.fromOffset(Tokens.Size.Size_300, Tokens.Size.Size_300)
        v1.textHeight = Tokens.Size.Size_700
        v1.horizontalAlignment = a1.horizontalAlignment
        v1.textXAlignment = a1.textXAlignment

        return Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            {
                PlayerContext = Roact.createElement(
                    PlayerContext,
                    (assign(
                        {},
                        v1,
                        a1.playerContext
                    ))
                ),
            }
        )
    end)
end

local function thumbnailOverlayComponents(a1)
    -- Line: 137
    -- upvalues: withStyle (val), getContentStyle (val), u206 (val), Roact (val), Cryo (val), SpringAnimatedItem (val)
    -- upvalues: u205 (val), u209 (val), List (val), PlayerTileButton (val)
    return withStyle(function(a1_2)
        -- Line: 138
        -- upvalues: getContentStyle (upval), u206 (upval), a1 (val), Roact (upval), Cryo (upval)
        -- upvalues: SpringAnimatedItem (upval), u205 (upval), u209 (upval), List (upval), PlayerTileButton (upval)
        local Tokens = a1_2.Tokens
        local Size_200 = Tokens.Size.Size_200
        local Size_200_2 = Tokens.Size.Size_200
        local Size_900 = Tokens.Size.Size_900
        local v1 = getContentStyle(u206, a1.controlState, a1_2)
        local createElement = Roact.createElement
        local v2 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
        local v3 = {
            ButtonBackgroundGradient = not a1.isCircular
                and not Cryo.isEmpty(a1.buttons)
                    and Roact.createElement(
                        "Frame",
                        {
                            LayoutOrder = 1,
                            Size = UDim2.new(1, 0, 0, Size_900 + Size_200 * 2),
                            AnchorPoint = Vector2.new(0, 1),
                            Position = UDim2.new(0, 0, 1, 0),
                        },
                        {
                            UIGradient = Roact.createElement(
                                "UIGradient",
                                {
                                    Rotation = 90,
                                    Color = ColorSequence.new({
                                        ColorSequenceKeypoint.new(0, a1_2.Theme.BackgroundUIContrast.Color),
                                        (ColorSequenceKeypoint.new(1, a1_2.Theme.BackgroundUIContrast.Color)),
                                    }),
                                    Transparency = NumberSequence.new({
                                        NumberSequenceKeypoint.new(0, 1),
                                        (NumberSequenceKeypoint.new(1, a1_2.Theme.BackgroundUIContrast.Transparency)),
                                    }),
                                }
                            ),
                            UICorner = Roact.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(0, 8)}
                            ),
                        }
                    ),
        }
        local createElement_5 = Roact.createElement
        local AnimatedImageLabel = SpringAnimatedItem.AnimatedImageLabel
        local v4 = {
            springOptions = u205,
            animatedValues = {imageTransparency = if not a1.mouseEntered then 1 else 0.6},
            mapValuesToProps = function(a1) -- Line: 177
                return {ImageTransparency = a1.imageTransparency}
            end,
        }
        local v5 = {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Image = u209.Image,
            ImageRectSize = u209.ImageRectSize,
            ImageRectOffset = u209.ImageRectOffset,
            ImageColor3 = v1.Color,
            ImageTransparency = 0,
            LayoutOrder = 2,
        }
        v5[Roact.Event.MouseEnter] = a1.hoverMouseEnter
        v5[Roact.Event.MouseLeave] = a1.hoverMouseLeave
        v4.regularProps = v5
        v5 = {}
        local createElement_6 = Roact.createElement
        local v6 = {}
        local v7 = if not a1.isCircular then UDim.new(0, 8) else UDim.new(0.5, 0)
        v6.CornerRadius = v7
        v5.corner = createElement_6("UICorner", v6)
        v3.HoverTransparency = createElement_5(AnimatedImageLabel, v4, v5)
        v3.ButtonContainer = Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.new(1, 0, 1, 0)},
            {
                PlayerTileButtons = Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 3,
                        ZIndex = 2,
                        Position = UDim2.new(1, 0, 1, 0),
                        Size = UDim2.new(0, a1.tileSize.X.Offset - Size_200 * 2, 0, Size_900),
                        AnchorPoint = Vector2.new(1, 1),
                    },
                    List.join(
                        List.map(
                            a1.buttons,
                            function(a1_2)
                                -- Line: 215
                                -- upvalues: Roact (upval), PlayerTileButton (upval), Size_900 (val), Size_200 (val)
                                -- upvalues: a1 (upval)
                                return Roact.createElement(
                                    PlayerTileButton,
                                    {
                                        buttonHeight = Size_900,
                                        outerButtonPadding = Size_200,
                                        tileSize = a1.tileSize,
                                        icon = a1_2.icon,
                                        isSecondary = a1_2.isSecondary,
                                        isDisabled = a1_2.isDisabled,
                                        onActivated = a1_2.onActivated,
                                        mouseEnter = a1.hoverMouseEnter,
                                        mouseLeave = a1.hoverMouseLeave,
                                        isRoactGamepadEnabled = a1.isRoactGamepadEnabled,
                                    }
                                )
                            end
                        ),
                        {
                            Roact.createElement(
                                "UIListLayout",
                                {
                                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                    Padding = UDim.new(0, Size_200_2),
                                    FillDirection = Enum.FillDirection.Horizontal,
                                }
                            ),
                        }
                    )
                ),
                UIPadding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingBottom = UDim.new(0, Size_200),
                        PaddingRight = UDim.new(0, Size_200),
                    }
                ),
            }
        )

        return createElement("Frame", v2, v3)
    end)
end

function u78.init(a1) -- Line: 247; upvalues: Roact (val), ControlState (val)
    a1.firstButtonIcon = Roact.createRef()
    a1.secondButtonIcon = Roact.createRef()
    a1.mouseEntered = false
    a1.state = {mouseEntered = false, controlState = ControlState.Initialize}

    function a1.onStateChanged(a1_2, a2) -- Line: 256; upvalues: a1 (val)
        a1:setState({controlState = a2})

        if a1.props.onStateChanged then
            a1.props.onStateChanged(a1_2, a2)
        end
    end

    function a1.hoverMouseEnter() -- Line: 265; upvalues: a1 (val)
        a1:setState({mouseEntered = true})
    end

    function a1.hoverMouseLeave() -- Line: 271; upvalues: a1 (val)
        a1:setState({mouseEntered = false})
    end
end

function u78.render(a1)
    -- Line: 278
    -- upvalues: withStyle (val), Roact (val), Tile (val), Dictionary (val), Object (val), PlayerContext (val)
    -- upvalues: Images (val), getContentStyle (val), u206 (val), Cryo (val), SpringAnimatedItem (val), u205 (val)
    -- upvalues: u209 (val), List (val), PlayerTileButton (val)
    local tileSize = a1.props.tileSize
    local title = a1.props.title
    local onActivated = a1.props.onActivated
    local thumbnail = a1.props.thumbnail

    return withStyle(function(a1_2)
        -- Line: 284
        -- upvalues: a1 (val), Roact (upval), tileSize (val), Tile (upval), Dictionary (upval), withStyle (upval)
        -- upvalues: Object (upval), PlayerContext (upval), title (val), onActivated (val), thumbnail (val)
        -- upvalues: Images (upval), getContentStyle (upval), u206 (upval), Cryo (upval), SpringAnimatedItem (upval)
        -- upvalues: u205 (upval), u209 (upval), List (upval), PlayerTileButton (upval)
        local Tokens = a1_2.Tokens
        local subtitleFontStyle = a1.props.subtitleFontStyle
            or Tokens.Typography.CaptionMedium
        local footerTopPadding = a1.props.footerTopPadding or Tokens.Size.Size_100
        local createElement = Roact.createElement
        local v1 = {Size = tileSize, BackgroundTransparency = 1, LayoutOrder = 1}
        v1[Roact.Ref] = a1.props.forwardedRef
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = {
            hasRoundedCorners = true,
            innerPadding = 0,
            titleRichText = true,
            titleTextLineCount = 1,
            textButtonRef = a1.props.buttonRef,
        }
        local u33 = {}
        local relevancyInfo = if not a1.props.Selectable then
            a1.props.relevancyInfo
        else
            Dictionary.join(
                a1.props.relevancyInfo,
                {Selectable = false}
            )
        u33.playerContext = relevancyInfo
        u33.controlState = a1.state.controlState
        v3.footer = withStyle(function(a1)
            -- Line: 108
            -- upvalues: Object (upval), u33 (val), Roact (upval), PlayerContext (upval)
            local Tokens = a1.Tokens
            local assign = Object.assign
            local v1 = {iconPadding = 0}
            local CaptionMedium = if not u33.playerContext.onActivated then
                Tokens.Typography.BodySmall
            else
                Tokens.Typography.CaptionMedium
            v1.fontStyle = CaptionMedium
            v1.iconTextSpacing = Tokens.Size.Size_100
            v1.iconSize = UDim2.fromOffset(Tokens.Size.Size_300, Tokens.Size.Size_300)
            v1.textHeight = Tokens.Size.Size_700
            v1.horizontalAlignment = u33.horizontalAlignment
            v1.textXAlignment = u33.textXAlignment

            return Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                },
                {
                    PlayerContext = Roact.createElement(
                        PlayerContext,
                        (assign(
                            {},
                            v1,
                            u33.playerContext
                        ))
                    ),
                }
            )
        end)
        v3.Selectable = a1.props.Selectable
        v3.titleTopPadding = Tokens.Size.Size_200
        v3.subtitleTopPadding = Tokens.Size.Size_50
        v3.footerTopPadding = footerTopPadding
        v3.name = title
        v3.nameTextColor = Tokens.Color.Content.Emphasis.Color3
        v3.titleFontStyle = Tokens.Typography.TitleLarge
        v3.hasVerifiedBadge = a1.props.hasVerifiedBadge
        v3.subtitle = a1.props.subtitle
        v3.subtitleFontStyle = subtitleFontStyle
        v3.onActivated = onActivated
        v3.thumbnail = thumbnail
        v3.backgroundImage = Images[a1_2.Theme.PlayerBackgroundDefault.Image]
        local u106 = Dictionary.join(
            a1.props,
            {
                hoverMouseEnter = a1.hoverMouseEnter,
                hoverMouseLeave = a1.hoverMouseLeave,
                mouseEntered = a1.state.mouseEntered,
            }
        )
        v3.thumbnailOverlayComponents = withStyle(function(a1)
            -- Line: 138
            -- upvalues: getContentStyle (upval), u206 (upval), u106 (val), Roact (upval), Cryo (upval)
            -- upvalues: SpringAnimatedItem (upval), u205 (upval), u209 (upval), List (upval), PlayerTileButton (upval)
            local Tokens = a1.Tokens
            local Size_200 = Tokens.Size.Size_200
            local Size_200_2 = Tokens.Size.Size_200
            local Size_900 = Tokens.Size.Size_900
            local v1 = getContentStyle(u206, u106.controlState, a1)
            local createElement = Roact.createElement
            local v2 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
            local v3 = {
                ButtonBackgroundGradient = not u106.isCircular
                    and not Cryo.isEmpty(u106.buttons)
                        and Roact.createElement(
                            "Frame",
                            {
                                LayoutOrder = 1,
                                Size = UDim2.new(1, 0, 0, Size_900 + Size_200 * 2),
                                AnchorPoint = Vector2.new(0, 1),
                                Position = UDim2.new(0, 0, 1, 0),
                            },
                            {
                                UIGradient = Roact.createElement(
                                    "UIGradient",
                                    {
                                        Rotation = 90,
                                        Color = ColorSequence.new({
                                            ColorSequenceKeypoint.new(0, a1.Theme.BackgroundUIContrast.Color),
                                            (ColorSequenceKeypoint.new(1, a1.Theme.BackgroundUIContrast.Color)),
                                        }),
                                        Transparency = NumberSequence.new({
                                            NumberSequenceKeypoint.new(0, 1),
                                            (NumberSequenceKeypoint.new(1, a1.Theme.BackgroundUIContrast.Transparency)),
                                        }),
                                    }
                                ),
                                UICorner = Roact.createElement(
                                    "UICorner",
                                    {CornerRadius = UDim.new(0, 8)}
                                ),
                            }
                        ),
            }
            local createElement_5 = Roact.createElement
            local AnimatedImageLabel = SpringAnimatedItem.AnimatedImageLabel
            local v4 = {
                springOptions = u205,
                animatedValues = {imageTransparency = if not u106.mouseEntered then 1 else 0.6},
                mapValuesToProps = function(a1) -- Line: 177
                    return {ImageTransparency = a1.imageTransparency}
                end,
            }
            local v5 = {
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Image = u209.Image,
                ImageRectSize = u209.ImageRectSize,
                ImageRectOffset = u209.ImageRectOffset,
                ImageColor3 = v1.Color,
                ImageTransparency = 0,
                LayoutOrder = 2,
            }
            v5[Roact.Event.MouseEnter] = u106.hoverMouseEnter
            v5[Roact.Event.MouseLeave] = u106.hoverMouseLeave
            v4.regularProps = v5
            v5 = {}
            local createElement_6 = Roact.createElement
            local v6 = {}
            local v7 = if not u106.isCircular then UDim.new(0, 8) else UDim.new(0.5, 0)
            v6.CornerRadius = v7
            v5.corner = createElement_6("UICorner", v6)
            v3.HoverTransparency = createElement_5(AnimatedImageLabel, v4, v5)
            v3.ButtonContainer = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.new(1, 0, 1, 0)},
                {
                    PlayerTileButtons = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 3,
                            ZIndex = 2,
                            Position = UDim2.new(1, 0, 1, 0),
                            Size = UDim2.new(0, u106.tileSize.X.Offset - Size_200 * 2, 0, Size_900),
                            AnchorPoint = Vector2.new(1, 1),
                        },
                        List.join(
                            List.map(
                                u106.buttons,
                                function(a1)
                                    -- Line: 215
                                    -- upvalues: Roact (upval), PlayerTileButton (upval), Size_900 (val), Size_200 (val)
                                    -- upvalues: u106 (upval)
                                    return Roact.createElement(
                                        PlayerTileButton,
                                        {
                                            buttonHeight = Size_900,
                                            outerButtonPadding = Size_200,
                                            tileSize = u106.tileSize,
                                            icon = a1.icon,
                                            isSecondary = a1.isSecondary,
                                            isDisabled = a1.isDisabled,
                                            onActivated = a1.onActivated,
                                            mouseEnter = u106.hoverMouseEnter,
                                            mouseLeave = u106.hoverMouseLeave,
                                            isRoactGamepadEnabled = u106.isRoactGamepadEnabled,
                                        }
                                    )
                                end
                            ),
                            {
                                Roact.createElement(
                                    "UIListLayout",
                                    {
                                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                                        Padding = UDim.new(0, Size_200_2),
                                        FillDirection = Enum.FillDirection.Horizontal,
                                    }
                                ),
                            }
                        )
                    ),
                    UIPadding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingBottom = UDim.new(0, Size_200),
                            PaddingRight = UDim.new(0, Size_200),
                        }
                    ),
                }
            )

            return createElement("Frame", v2, v3)
        end)
        v3.addSubtitleSpace = title == nil
        v3.isCircular = a1.props.isCircular
        v3.horizontalAlignment = a1.props.horizontalAlignment
        v3.thumbnailFrameSize = a1.props.thumbnailFrameSize
        v3.openTypeFeatures = a1.props.openTypeFeatures
        v2.Tile = createElement_2(Tile, v3)

        return createElement("Frame", v1, v2)
    end)
end

return Roact.forwardRef(function(a1, a2) -- Line: 337; upvalues: Roact (val), u78 (val), Dictionary (val)
    return Roact.createElement(
        u78,
        Dictionary.join(
            a1,
            {forwardedRef = a2}
        )
    )
end)