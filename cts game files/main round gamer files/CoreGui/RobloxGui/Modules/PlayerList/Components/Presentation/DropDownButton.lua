-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Presentation.DropDownButton
-- Decompile time: 21.91 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local IconSize = Foundation.Enums.IconSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local FFlagCoreUiMigrateUIBloxToFoundation = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagCoreUiMigrateUIBloxToFoundation
local Parent = script.Parent.Parent
local Connection = Parent.Connection
local WithLayoutValues = (require(Connection.LayoutValues)).WithLayoutValues
local IconButton = require(Parent.PresentationCommon.IconButton)
local Colors = require(CorePackages.Workspace.Packages.Style).Colors
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled

local function isFoundationIconName(a1) -- Line: 32; upvalues: IconName (val)
    return IconName[a1] ~= nil
end

local v1 = Roact.PureComponent:extend("DropDownButton")
v1.validateProps = t.strictInterface({
    text = t.string,
    layoutOrder = t.optional(t.integer),
    icon = t.union(t.string, t.table),
    lastButton = t.boolean,
    forceShowOptions = t.boolean,
    screenSizeX = t.number,
    screenSizeY = t.number,
    onActivated = t.optional(t.callback),
    onDecline = t.optional(t.callback),
    onDismiss = t.optional(t.callback),
    animatingAccept = t.optional(t.boolean),
    animatingDecline = t.optional(t.boolean),
    animatingPercentage = t.optional(t.number),
})

function v1.init(a1) -- Line: 55
    a1.state = {
        isHovered = false,
        isPressed = false,
        sizeX = 100,
        absolutePosX = 0,
        absolutePosY = 0,
    }
end

function v1:getColorBackgroundAnimation(a2) -- Line: 65
    if self.props.animatingPercentage == nil then
        return 0, 0
    end

    local v1 = self.state.sizeX - a2.DropDownRightOptionSize
    local DropDownRightOptionSize = a2.DropDownRightOptionSize

    if self.props.animatingDecline then
        v1 = v1 - a2.DropDownRightOptionSize
    end

    local v2 = self.state.sizeX - a2.DropDownRightOptionSize
    local v3 = DropDownRightOptionSize + v2 * self.props.animatingPercentage
    v1 = v1 - v2 * self.props.animatingPercentage * 0.5

    if self.state.sizeX < v1 + v3 then
        v1 = v1 - (v1 + v3 - self.state.sizeX)
    end

    return v1, v3
end

function v1.render(a1)
    -- Line: 86
    -- upvalues: WithLayoutValues (val), withFoundationOrUIBloxStyle (val), Enabled (val), Colors (val), IconName (val)
    -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (val), IconSize (val), Roact (val), Foundation (val)
    -- upvalues: IconVariant (val), ImageSetLabel (val), normalizeFontFace (val), IconButton (val), Images (val)
    return WithLayoutValues(function(a1_2)
        -- Line: 87
        -- upvalues: withFoundationOrUIBloxStyle (upval), Enabled (upval), a1 (val), Colors (upval), IconName (upval)
        -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), IconSize (upval), Roact (upval), Foundation (upval)
        -- upvalues: IconVariant (upval), ImageSetLabel (upval), normalizeFontFace (upval), IconButton (upval)
        -- upvalues: Images (upval)
        return withFoundationOrUIBloxStyle(
            function(a1, a2) -- Line: 88
                return {
                    Tokens = a1,
                    Theme = {
                        BackgroundContrast = {
                            Color = a1.Color.Surface.Surface_100.Color3,
                            Transparency = a1.Color.Surface.Surface_100.Transparency,
                        },
                        BackgroundOnHover = {
                            Color = a1.Color.State.Hover.Color3,
                            Transparency = a1.Color.State.Hover.Transparency,
                        },
                        BackgroundOnPress = {
                            Color = a1.Color.State.Press.Color3,
                            Transparency = a1.Color.State.Press.Transparency,
                        },
                        BackgroundUIContrast = {
                            Color = a1.Color.OverMedia.OverMedia_0.Color3,
                            Transparency = a1.Color.OverMedia.OverMedia_0.Transparency,
                        },
                        Divider = {
                            Color = a1.Color.Stroke.Emphasis.Color3,
                            Transparency = a1.Color.Stroke.Emphasis.Transparency,
                        },
                        IconEmphasis = {
                            Color = a1.Color.Content.Emphasis.Color3,
                            Transparency = a1.Color.Content.Emphasis.Transparency,
                        },
                        TextEmphasis = {
                            Color = a1.Color.Content.Emphasis.Color3,
                            Transparency = a1.Color.Content.Emphasis.Transparency,
                        },
                    },
                    Font = {
                        BaseSize = 1,
                        Header2 = {
                            Font = a1.Typography.TitleLarge.Font,
                            RelativeSize = a1.Typography.TitleLarge.FontSize,
                        },
                    },
                    Settings = {PreferredTransparency = a2.preferredTransparency},
                }
            end,
            function(a1_3)
                -- Line: 132
                -- upvalues: Enabled (upval), a1_2 (val), a1 (upval), Colors (upval), IconName (upval)
                -- upvalues: FFlagCoreUiMigrateUIBloxToFoundation (upval), IconSize (upval), Roact (upval)
                -- upvalues: Foundation (upval), IconVariant (upval), ImageSetLabel (upval), normalizeFontFace (upval)
                -- upvalues: IconButton (upval), Images (upval)
                local Large, v1, v2, v3
                local Color = if not Enabled() then
                    a1_3.Theme.BackgroundContrast.Color
                else
                    a1_3.Theme.BackgroundUIContrast.Color
                local v4 = {
                    Color = Color,
                    Transparency = a1_2.OverrideBackgroundTransparency * a1_3.Settings.PreferredTransparency,
                }
                local BackgroundOnPress = {Transparency = 1, Color = Color3.new(1, 1, 1)}

                if a1.state.isPressed then
                    BackgroundOnPress = a1_3.Theme.BackgroundOnPress
                elseif a1.state.isHovered then
                    BackgroundOnPress = a1_3.Theme.BackgroundOnHover
                end

                local v5 = ""

                if a1.props.lastButton then
                    v5 = "rbxasset://textures/ui/BottomRoundedRect8px.png"
                end

                local animatingAccept = true

                if a1.props.onActivated == nil then
                    animatingAccept = a1.props.animatingAccept
                end

                local animatingDecline = true

                if a1.props.onDecline == nil then
                    animatingDecline = a1.props.animatingDecline
                end

                local forceShowOptions = true

                if a1.props.onDecline == nil then
                    forceShowOptions = true

                    if a1.props.animatingPercentage == nil then
                        forceShowOptions = a1.props.forceShowOptions
                    end
                end

                local v6, v7 = a1:getColorBackgroundAnimation(a1_2)
                local Green = Colors.Green

                if a1.props.animatingDecline then
                    Green = Colors.Red
                elseif a1.props.forceShowOptions then
                    Green = Colors.White
                end

                local v8 = a1_2.DropDownPadding * 2 + a1_2.DropDownIconSize
                local v9 = a1_2.DropDownRightOptionSize * 2

                if forceShowOptions then
                    v8 = v8 + v9
                end

                local function onMouseButton1Down() -- Line: 176; upvalues: forceShowOptions (val), a1 (upval)
                    if not forceShowOptions then
                        a1:setState({isPressed = true})
                    end
                end

                local function onMouseButton1Up() -- Line: 184; upvalues: a1 (upval)
                    a1:setState({isPressed = false})
                end

                local icon = a1.props.icon
                local v10 = IconName[icon] ~= nil

                if v10 then
                    v10 = nil
                    Large = nil

                    if IconName[icon] ~= nil then
                        v10 = IconName[icon]
                        Large = IconSize.Large
                    elseif FFlagCoreUiMigrateUIBloxToFoundation then
                        v10 = if typeof(icon) ~= "string" then nil else icon
                        Large = IconSize.Medium
                    end

                    v1 = if not v10 then
                        Roact.createElement(
                            Foundation.Image,
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 1,
                                Image = icon.Image,
                                imageRect = {offset = icon.ImageRectOffset, size = icon.ImageRectSize},
                                Size = UDim2.new(0, a1_2.DropDownIconSize, 0, a1_2.DropDownIconSize),
                                imageStyle = {
                                    Color3 = a1_3.Theme.IconEmphasis.Color,
                                    Transparency = a1_3.Theme.IconEmphasis.Transparency,
                                },
                            }
                        )
                    else
                        Roact.createElement(
                            "Frame",
                            {
                                LayoutOrder = 1,
                                BackgroundTransparency = 1,
                                Size = UDim2.new(0, a1_2.DropDownIconSize, 0, a1_2.DropDownIconSize),
                            },
                            {
                                Icon = Roact.createElement(
                                    Foundation.Icon,
                                    {
                                        name = v10,
                                        variant = IconVariant.Regular,
                                        size = Large,
                                        style = {
                                            Color3 = a1_3.Theme.IconEmphasis.Color,
                                            Transparency = a1_3.Theme.IconEmphasis.Transparency,
                                        },
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.new(0.5, 0, 0.5, 0),
                                    }
                                ),
                            }
                        )
                elseif not FFlagCoreUiMigrateUIBloxToFoundation then
                    v1 = Roact.createElement(
                        ImageSetLabel,
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, a1_2.DropDownIconSize, 0, a1_2.DropDownIconSize),
                            ImageColor3 = a1_3.Theme.IconEmphasis.Color,
                            Image = a1.props.icon,
                        }
                    )
                else
                    v10 = nil
                    Large = nil

                    if IconName[icon] ~= nil then
                        v10 = IconName[icon]
                        Large = IconSize.Large
                    elseif FFlagCoreUiMigrateUIBloxToFoundation then
                        v10 = if typeof(icon) ~= "string" then nil else icon
                        Large = IconSize.Medium
                    end

                    v1 = if not v10 then
                        Roact.createElement(
                            Foundation.Image,
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 1,
                                Image = icon.Image,
                                imageRect = {offset = icon.ImageRectOffset, size = icon.ImageRectSize},
                                Size = UDim2.new(0, a1_2.DropDownIconSize, 0, a1_2.DropDownIconSize),
                                imageStyle = {
                                    Color3 = a1_3.Theme.IconEmphasis.Color,
                                    Transparency = a1_3.Theme.IconEmphasis.Transparency,
                                },
                            }
                        )
                    else
                        Roact.createElement(
                            "Frame",
                            {
                                LayoutOrder = 1,
                                BackgroundTransparency = 1,
                                Size = UDim2.new(0, a1_2.DropDownIconSize, 0, a1_2.DropDownIconSize),
                            },
                            {
                                Icon = Roact.createElement(
                                    Foundation.Icon,
                                    {
                                        name = v10,
                                        variant = IconVariant.Regular,
                                        size = Large,
                                        style = {
                                            Color3 = a1_3.Theme.IconEmphasis.Color,
                                            Transparency = a1_3.Theme.IconEmphasis.Transparency,
                                        },
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.new(0.5, 0, 0.5, 0),
                                    }
                                ),
                            }
                        )
                end

                local createElement_5 = Roact.createElement
                local v11 = {
                    LayoutOrder = a1.props.layoutOrder,
                    Image = v5,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(8, 8, 24, 16),
                    SliceScale = 0.5,
                }
                v11.ImageTransparency = a1.props.lastButton and v4.Transparency or 1
                v11.ImageColor3 = v4.Color
                v11.Size = UDim2.new(1, 0, 0, a1_2.DropDownButtonSizeY)
                v11.BackgroundTransparency = if not a1.props.lastButton then
                    v4.Transparency
                else
                    1
                v11.BackgroundColor3 = v4.Color
                v11.AutoButtonColor = false
                v11.BorderSizePixel = 0
                local Activated = Roact.Event.Activated
                v11[Activated] = not forceShowOptions and a1.props.onActivated or nil

                v11[Roact.Event.MouseEnter] = function() -- Line: 261; upvalues: forceShowOptions (val), a1 (upval)
                    if not forceShowOptions then
                        a1:setState({isHovered = true})
                    end
                end

                v11[Roact.Event.MouseLeave] = function() -- Line: 269; upvalues: a1 (upval)
                    a1:setState({isHovered = false, isPressed = false})
                end

                v11[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 276; upvalues: a1 (upval)
                    a1:setState({sizeX = a1_2.AbsoluteSize.X})
                end

                v11[Roact.Change.AbsolutePosition] = function(a1_2) -- Line: 282; upvalues: a1 (upval)
                    a1:setState({
                        absolutePosX = a1_2.AbsolutePosition.X,
                        absolutePosY = a1_2.AbsolutePosition.Y,
                    })
                end

                v11[Roact.Event.MouseButton1Down] = onMouseButton1Down
                v11[Roact.Event.MouseButton1Up] = onMouseButton1Up
                local v12 = {}
                local createElement_6 = Roact.createElement
                local v13 = {
                    ZIndex = 1,
                    SliceScale = 0.5,
                    BorderSizePixel = 0,
                    Visible = a1.props.animatingPercentage ~= nil,
                    Size = UDim2.new(0, v7, 1, 0),
                    Position = UDim2.new(0, v6, 0, 0),
                    Image = v5,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(8, 8, 24, 16),
                }
                v13.ImageTransparency = a1.props.lastButton
                    and a1_2.IconButtonBackgroundTransparency
                    or 1
                v13.ImageColor3 = Green
                v13.BackgroundTransparency = if not a1.props.lastButton then
                    a1_2.IconButtonBackgroundTransparency
                else
                    1
                v13.BackgroundColor3 = Green
                v12.ColorBackground = createElement_6("ImageLabel", v13)
                local createElement_7 = Roact.createElement
                v13 = {
                    ZIndex = 2,
                    SliceScale = 0.5,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    Image = v5,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(8, 8, 24, 16),
                }
                v13.ImageTransparency = a1.props.lastButton and BackgroundOnPress.Transparency
                    or 1
                v13.ImageColor3 = BackgroundOnPress.Color
                v13.BackgroundTransparency = if not a1.props.lastButton then
                    BackgroundOnPress.Transparency
                else
                    1
                v13.BackgroundColor3 = BackgroundOnPress.Color
                local v14 = {
                    InitalPadding = Roact.createElement(
                        "UIPadding",
                        {PaddingLeft = UDim.new(0, a1_2.DropDownPadding)}
                    ),
                }
                v14.ListLayout = Roact.createElement(
                    "UIListLayout",
                    {
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, a1_2.DropDownPadding),
                    }
                )
                v14.Icon = v1
                v14.Text = Roact.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, -v8, 1, 0),
                        Text = a1.props.text,
                        FontFace = normalizeFontFace(a1_3.Tokens.Typography.TitleLarge.Font),
                        TextSize = a1_3.Font.BaseSize * a1_3.Font.Header2.RelativeSize,
                        TextColor3 = a1_3.Theme.TextEmphasis.Color,
                        TextTransparency = a1_3.Theme.TextEmphasis.Transparency,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }
                )
                local createElement_11 = Roact.createElement
                local v15 = {
                    LayoutOrder = 3,
                    BackgroundTransparency = 1,
                    Visible = forceShowOptions,
                    Size = UDim2.new(0, v9, 1, 0),
                }
                local v16 = {}

                if not animatingAccept then
                    v2 = nil
                else
                    local createElement_12 = Roact.createElement
                    v3 = IconButton
                    local v17 = {
                        size = UDim2.new(0.5, 0, 1, 0),
                        position = UDim2.new(0.5, 0, 0, 0),
                    }
                    local Green_2 = a1.props.onDecline and Colors.Green or Colors.White
                    v17.backgroundColor = Green_2
                    v17.icon = if not FFlagCoreUiMigrateUIBloxToFoundation then
                        Images["icons/actions/accept"]
                    else
                        "icons/actions/accept"
                    v17.showBackground = a1.props.animatingPercentage == nil
                    v17.onActivated = a1.props.onActivated
                    v2 = createElement_12(v3, v17) or nil
                end

                v16.ConfirmButton = v2

                if not animatingDecline then
                    v2 = nil
                else
                    v3 = IconButton
                    v2 = Roact.createElement(
                        v3,
                        {
                            size = UDim2.new(0.5, 0, 1, 0),
                            position = UDim2.new(0, 0, 0, 0),
                            backgroundColor = Colors.Red,
                            icon = if not FFlagCoreUiMigrateUIBloxToFoundation then
                                Images["icons/actions/reject"]
                            else
                                "icons/actions/reject",
                            showBackground = a1.props.animatingPercentage == nil,
                            onActivated = a1.props.onDecline,
                        }
                    )
                        or nil
                end

                v16.DeclineButton = v2
                v14.ButtonContainer = createElement_11("Frame", v15, v16)
                v12.HoverBackground = createElement_7("ImageLabel", v13, v14)
                local createElement_14 = Roact.createElement
                v13 = {
                    Image = "",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, a1.props.screenSizeX, 0, a1.props.screenSizeY),
                    Position = UDim2.new(0, -a1.state.absolutePosX, 0, -a1.state.absolutePosY),
                    Visible = a1.props.onDismiss ~= nil,
                }
                v13[Roact.Event.Activated] = a1.props.onDismiss
                v12.DismissInputHandler = createElement_14("ImageButton", v13)
                v12.Divider = not a1.props.lastButton
                    and Roact.createElement(
                        "Frame",
                        {
                            ZIndex = 3,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, 1),
                            Position = UDim2.new(0, 0, 1, 0),
                            AnchorPoint = Vector2.new(0, 1),
                            BackgroundTransparency = a1_3.Theme.Divider.Transparency,
                            BackgroundColor3 = a1_3.Theme.Divider.Color,
                        }
                    )

                return createElement_5("ImageButton", v11, v12)
            end
        )
    end)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 406
        return {screenSizeX = a1.screenSize.X, screenSizeY = a1.screenSize.Y}
    end,
    nil
)(v1)