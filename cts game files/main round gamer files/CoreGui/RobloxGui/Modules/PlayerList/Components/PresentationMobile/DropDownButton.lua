-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.PresentationMobile.DropDownButton
-- Decompile time: 18.14 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local Foundation = require(CorePackages.Packages.Foundation)
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local IconSize = Foundation.Enums.IconSize
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useLayoutValues = PlayerList.Common.useLayoutValues
local withStyle = UIBlox.Style.withStyle
local Parent = script.Parent.Parent
local Connection = Parent.Connection
local WithLayoutValues = (require(Connection.LayoutValues)).WithLayoutValues
local IconButton = require(Parent.PresentationCommon.IconButton)
local Colors = require(CorePackages.Workspace.Packages.Style).Colors
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Images = UIBlox.App.ImageSet.Images

local function isFoundationIconName(a1) -- Line: 33; upvalues: IconName (val)
    return IconName[a1] ~= nil
end

local u75 = Roact.PureComponent:extend("DropDownButton")
u75.validateProps = t.strictInterface({
    contentVisible = t.boolean,
    buttonTransparency = t.any,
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
    layoutValues = t.optional(t.table),
})

function u75.init(a1) -- Line: 61
    a1.state = {
        isHovered = false,
        isPressed = false,
        sizeX = 100,
        absolutePosX = 0,
        absolutePosY = 0,
    }
end

function u75:getColorBackgroundAnimation(a2) -- Line: 71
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

function u75.render(a1)
    -- Line: 92
    -- upvalues: WithLayoutValues (val), withStyle (val), Colors (val), IconName (val), Roact (val), Foundation (val)
    -- upvalues: IconVariant (val), IconSize (val), ImageSetLabel (val), normalizeFontFace (val), IconButton (val)
    -- upvalues: Images (val)
    return WithLayoutValues(function(a1_2)
        -- Line: 93
        -- upvalues: withStyle (upval), a1 (val), Colors (upval), IconName (upval), Roact (upval), Foundation (upval)
        -- upvalues: IconVariant (upval), IconSize (upval), ImageSetLabel (upval), normalizeFontFace (upval)
        -- upvalues: IconButton (upval), Images (upval)
        return (withStyle(function(a1_3)
            -- Line: 94
            -- upvalues: a1_2 (ref), a1 (upval), Colors (upval), IconName (upval), Roact (upval), Foundation (upval)
            -- upvalues: IconVariant (upval), IconSize (upval), ImageSetLabel (upval), normalizeFontFace (upval)
            -- upvalues: IconButton (upval), Images (upval)
            local v1, v2
            a1_2 = a1.props.layoutValues
            local BackgroundOnPress = {Transparency = 1, Color = Color3.new(1, 1, 1)}

            if a1.state.isPressed then
                BackgroundOnPress = a1_3.Theme.BackgroundOnPress
            elseif a1.state.isHovered then
                BackgroundOnPress = a1_3.Theme.BackgroundOnHover
            end

            local v3 = ""

            if a1.props.lastButton then
                v3 = "rbxasset://textures/ui/BottomRoundedRect8px.png"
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

            local v4, v5 = a1:getColorBackgroundAnimation(a1_2)
            local Green = Colors.Green

            if a1.props.animatingDecline then
                Green = Colors.Red
            elseif a1.props.forceShowOptions then
                Green = Colors.White
            end

            local v6 = a1_2.DropDownPadding * 2 + a1_2.DropDownIconSize
            local v7 = a1_2.DropDownRightOptionSize * 2

            if forceShowOptions then
                v6 = v6 + v7
            end

            local icon = a1.props.icon
            local v8 = if not (IconName[icon] ~= nil) then
                Roact.createElement(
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
                                name = IconName[icon],
                                variant = IconVariant.Regular,
                                size = IconSize.Large,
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

            local function onMouseButton1Down() -- Line: 162; upvalues: forceShowOptions (val), a1 (upval)
                if not forceShowOptions then
                    a1:setState({isPressed = true})
                end
            end

            local function onMouseButton1Up() -- Line: 170; upvalues: a1 (upval)
                a1:setState({isPressed = false})
            end

            local createElement_4 = Roact.createElement
            local v9 = {
                LayoutOrder = a1.props.layoutOrder,
                Image = v3,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(8, 8, 24, 16),
                SliceScale = 0.5,
            }
            v9.ImageTransparency = a1.props.lastButton and a1.props.buttonTransparency or 1
            v9.ImageColor3 = Color3.fromRGB(0, 0, 0)
            v9.Size = UDim2.new(1, 0, 0, a1_2.DropDownButtonSizeY)
            v9.BackgroundTransparency = if not a1.props.lastButton then
                a1.props.buttonTransparency
            else
                1
            v9.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            v9.AutoButtonColor = false
            v9.BorderSizePixel = 0
            v9.Selectable = not forceShowOptions
            local Activated = Roact.Event.Activated
            v9[Activated] = not forceShowOptions and a1.props.onActivated or nil

            v9[Roact.Event.MouseEnter] = function() -- Line: 194; upvalues: forceShowOptions (val), a1 (upval)
                if not forceShowOptions then
                    a1:setState({isHovered = true})
                end
            end

            v9[Roact.Event.MouseLeave] = function() -- Line: 202; upvalues: a1 (upval)
                a1:setState({isHovered = false, isPressed = false})
            end

            v9[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 209; upvalues: a1 (upval)
                a1:setState({sizeX = a1_2.AbsoluteSize.X})
            end

            v9[Roact.Change.AbsolutePosition] = function(a1_2) -- Line: 215; upvalues: a1 (upval)
                a1:setState({
                    absolutePosX = a1_2.AbsolutePosition.X,
                    absolutePosY = a1_2.AbsolutePosition.Y,
                })
            end

            v9[Roact.Event.MouseButton1Down] = onMouseButton1Down
            v9[Roact.Event.MouseButton1Up] = onMouseButton1Up
            local v10 = {}
            local createElement_5 = Roact.createElement
            local v11 = {ZIndex = 1, SliceScale = 0.5, BorderSizePixel = 0}
            local contentVisible = false

            if a1.props.animatingPercentage ~= nil then
                contentVisible = a1.props.contentVisible
            end

            v11.Visible = contentVisible
            v11.Size = UDim2.new(0, v5, 1, 0)
            v11.Position = UDim2.fromOffset(v4, 0)
            v11.Image = v3
            v11.ScaleType = Enum.ScaleType.Slice
            v11.SliceCenter = Rect.new(8, 8, 24, 16)
            v11.ImageTransparency = a1.props.lastButton and a1_2.IconButtonBackgroundTransparency
                or 1
            v11.ImageColor3 = Green
            v11.BackgroundTransparency = if not a1.props.lastButton then
                a1_2.IconButtonBackgroundTransparency
            else
                1
            v11.BackgroundColor3 = Green
            v10.ColorBackground = createElement_5("ImageLabel", v11)
            local createElement_6 = Roact.createElement
            v11 = {
                ZIndex = 2,
                SliceScale = 0.5,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                Visible = a1.props.contentVisible,
                Image = v3,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(8, 8, 24, 16),
            }
            v11.ImageTransparency = a1.props.lastButton and BackgroundOnPress.Transparency or 1
            v11.ImageColor3 = BackgroundOnPress.Color
            v11.BackgroundTransparency = if not a1.props.lastButton then
                BackgroundOnPress.Transparency
            else
                1
            v11.BackgroundColor3 = BackgroundOnPress.Color
            local v12 = {
                InitalPadding = Roact.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, a1_2.DropDownPadding)}
                ),
            }
            v12.ListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, a1_2.DropDownPadding),
                }
            )
            v12.Icon = v8
            v12.Text = Roact.createElement(
                "TextLabel",
                {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, -v6, 1, 0),
                    Text = a1.props.text,
                    FontFace = normalizeFontFace(a1_3.Tokens.Typography.TitleLarge.Font),
                    TextSize = a1_2.DropDownButtonTextSize,
                    TextColor3 = a1_3.Theme.TextEmphasis.Color,
                    TextTransparency = a1_3.Theme.TextEmphasis.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                }
            )
            local createElement_10 = Roact.createElement
            local v13 = {
                LayoutOrder = 3,
                BackgroundTransparency = 1,
                Visible = forceShowOptions,
                Size = UDim2.new(0, v7, 1, 0),
            }
            local v14 = {}

            if not animatingAccept then
                v1 = nil
            else
                local createElement_11 = Roact.createElement
                v2 = IconButton
                local v15 = {size = UDim2.fromScale(0.5, 1), position = UDim2.fromScale(0.5, 0)}
                local Green_2 = a1.props.onDecline and Colors.Green or Colors.White
                v15.backgroundColor = Green_2
                v15.icon = Images["icons/actions/accept"]
                v15.showBackground = a1.props.animatingPercentage == nil
                v15.onActivated = a1.props.onActivated
                v1 = createElement_11(v2, v15) or nil
            end

            v14.ConfirmButton = v1

            if not animatingDecline then
                v1 = nil
            else
                v2 = IconButton
                v1 = Roact.createElement(
                    v2,
                    {
                        size = UDim2.fromScale(0.5, 1),
                        position = UDim2.new(0, 0, 0, 0),
                        backgroundColor = Colors.Red,
                        icon = Images["icons/actions/reject"],
                        showBackground = a1.props.animatingPercentage == nil,
                        onActivated = a1.props.onDecline,
                    }
                )
                    or nil
            end

            v14.DeclineButton = v1
            v12.ButtonContainer = createElement_10("Frame", v13, v14)
            v10.HoverBackground = createElement_6("ImageLabel", v11, v12)
            local createElement_13 = Roact.createElement
            v11 = {
                Image = "",
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(a1.props.screenSizeX, a1.props.screenSizeY),
                Position = UDim2.fromOffset(-a1.state.absolutePosX, -a1.state.absolutePosY),
            }
            local contentVisible_2 = false

            if a1.props.onDismiss ~= nil then
                contentVisible_2 = a1.props.contentVisible
            end

            v11.Visible = contentVisible_2
            v11[Roact.Event.Activated] = a1.props.onDismiss
            v10.DismissInputHandler = createElement_13("ImageButton", v11)
            v10.Divider = not a1.props.lastButton
                and Roact.createElement(
                    "Frame",
                    {
                        ZIndex = 3,
                        BorderSizePixel = 0,
                        Visible = a1.props.contentVisible,
                        Size = UDim2.new(1, 0, 0, 1),
                        Position = UDim2.fromScale(0, 1),
                        AnchorPoint = Vector2.new(0, 1),
                        BackgroundTransparency = a1_3.Theme.Divider.Transparency,
                        BackgroundColor3 = a1_3.Theme.Divider.Color,
                    }
                )

            return createElement_4("ImageButton", v9, v10)
        end))
    end)
end

return RoactRodux.connect(
    function(a1) -- Line: 346
        return {screenSizeX = a1.screenSize.X, screenSizeY = a1.screenSize.Y}
    end,
    nil
)(function(a1) -- Line: 338; upvalues: useLayoutValues (val), Roact (val), u75 (val), Cryo (val)
    return Roact.createElement(
        u75,
        Cryo.Dictionary.join(
            a1,
            {layoutValues = useLayoutValues()}
        )
    )
end)