-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.PillWithAlert.PillWithAlert
-- Decompile time: 10.58 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local Roact = dependencies.Roact
local t = dependencies.t
local TextService = dependencies.TextService
local UIBlox = dependencies.UIBlox
local Foundation = dependencies.Foundation
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local getIconSize = UIBlox.App.ImageSet.getIconSize
local withStyle = UIBlox.Core.Style.withStyle
local validateImage = UIBlox.Core.ImageSet.Validator.validateImage
local ControlState = UIBlox.Core.Control.Enum.ControlState
local Interactable = UIBlox.Core.Control.Interactable
local Badge = UIBlox.App.Indicator.Badge
local BadgeStates = UIBlox.App.Indicator.Enum.BadgeStates
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel

local function u50(a1, a2, a3) -- Line: 30; upvalues: ControlState (val)
    local v1 = a1[a2] or a1[ControlState.Default]
    local v2 = {
        Color = a3.Theme[v1].Color,
        Transparency = a3.Theme[v1].Transparency,
    }

    if a2 == ControlState.Disabled or a2 == ControlState.Pressed then
        v2.Transparency = 0.5 * v2.Transparency + 0.5
    end

    return v2
end

local v1 = Roact.PureComponent:extend("Pill")
v1.validateProps = t.strictInterface({
    text = t.optional(t.string),
    isSelected = t.optional(t.boolean),
    isDisabled = t.optional(t.boolean),
    isLoading = t.optional(t.boolean),
    icon = t.union(t.string, validateImage),
    onActivated = t.callback,
})

function v1.init(a1) -- Line: 58; upvalues: ControlState (val)
    a1.state = {controlState = ControlState.Initialize}

    function a1.onStateChanged(a1_2, a2) -- Line: 63; upvalues: a1 (val)
        a1:setState({controlState = a2})
    end
end

function v1.render(a1)
    -- Line: 70
    -- upvalues: withStyle (val), ControlState (val), u50 (val), getIconSize (val), IconSize (val), TextService (val)
    -- upvalues: Roact (val), Interactable (val), ImageSetLabel (val), StyledTextLabel (val), Badge (val)
    -- upvalues: BadgeStates (val), Skeleton (val), Radius (val)
    return withStyle(function(a1_2)
        -- Line: 71
        -- upvalues: a1 (val), ControlState (upval), u50 (upval), getIconSize (upval), IconSize (upval)
        -- upvalues: TextService (upval), Roact (upval), Interactable (upval), ImageSetLabel (upval)
        -- upvalues: StyledTextLabel (upval), Badge (upval), BadgeStates (upval), Skeleton (upval), Radius (upval)
        local Font = a1_2.Font
        local isSelected = a1.props.isSelected
        local isDisabled = a1.props.isDisabled
        local isLoading = a1.props.isLoading
        local icon = a1.props.icon
        local text = a1.props.text
        local onActivated = a1.props.onActivated
        local v1 = {}
        local v2 = if not isSelected then "IconDefault" else "SystemPrimaryContent"
        v1[ControlState.Default] = v2
        v2 = if not isSelected then "IconEmphasis" else "SystemPrimaryContent"
        v1[ControlState.Hover] = v2
        local v3 = {}
        local v4 = if not isSelected then "TextDefault" else "SystemPrimaryContent"
        v3[ControlState.Default] = v4
        v4 = if not isSelected then "TextEmphasis" else "SystemPrimaryContent"
        v3[ControlState.Hover] = v4
        v2 = {}
        local v5 = if not isSelected then "BackgroundUIDefault" else "SystemPrimaryDefault"
        v2[ControlState.Default] = v5
        v5 = if not isSelected then "BackgroundUIDefault" else "SystemPrimaryOnHover"
        v2[ControlState.Hover] = v5
        v4 = u50(v1, a1.state.controlState, a1_2)
        v5 = u50(v3, a1.state.controlState, a1_2)
        local v6 = u50(v2, a1.state.controlState, a1_2)
        local v7 = getIconSize(IconSize.Small)
        local v8 = Font.CaptionHeader.RelativeSize * Font.BaseSize
        local X = TextService:GetTextSize(text, v8, Font.CaptionHeader.Font, (Vector2.new(10000, 10000))).X
        local v9 = X + 24
        local v10 = 240 - (32 + v7 + 12)

        if isLoading then
            return nil
        end

        local createElement = Roact.createElement
        local v11 = {
            Size = UDim2.new(0, v9 + 8 + v7 + 12, 0, 28),
            BackgroundColor3 = v6.Color,
            BackgroundTransparency = v6.Transparency,
            AutoButtonColor = false,
            BorderSizePixel = 0,
            LayoutOrder = 1,
            isDisabled = isDisabled,
        }
        local v12 = not isLoading and onActivated or nil
        v11[Roact.Event.Activated] = v12
        v11.onStateChanged = a1.onStateChanged
        local v13 = {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, 0),
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
        }
        local createElement_3 = Roact.createElement
        local v14 = {
            ClipsDescendants = true,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, X + 8 + v7 + 12, 1, 0),
        }
        local v15 = {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                }
            ),
        }
        local createElement_5 = Roact.createElement
        local v16 = ImageSetLabel
        local v17 = {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.fromOffset(v7, v7),
            Image = icon,
            ImageColor3 = v4.Color,
            ImageTransparency = v4.Transparency,
        }
        v15.Icon = createElement_5(v16, v17)
        local v18 = false

        if 0 < (string.len(text)) then
            local createElement_6 = Roact.createElement
            v17 = {LayoutOrder = 3, BackgroundTransparency = 1, Size = UDim2.fromOffset(X, v8)}
            local v19 = {}
            local createElement_7 = Roact.createElement
            local v20 = StyledTextLabel
            local v21 = {
                text = text,
                fontStyle = Font.CaptionHeader,
                colorStyle = v5,
                textTruncate = Enum.TextTruncate.AtEnd,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Center,
                size = UDim2.fromOffset(v10, v8),
            }
            v21[Roact.Ref] = a1.PillText
            v19.PillText = createElement_7(v20, v21)
            v19[1] = Roact.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(v10, 28)}
            )
            v18 = createElement_6("Frame", v17, v19)
        end

        v15.TextArea = v18
        v15.BadgeFrame = Roact.createElement(
            "Frame",
            {LayoutOrder = 4, BackgroundTransparency = 1, Size = UDim2.fromOffset(12, 12)},
            {
                Badge = Roact.createElement(
                    Badge,
                    {value = BadgeStates.isEmpty}
                ),
            }
        )
        v15.UISizeConstraint = Roact.createElement(
            "UISizeConstraint",
            {MaxSize = Vector2.new(216, 28)}
        )
        v13.Content = createElement_3("Frame", v14, v15)
        v13.UICorner = Roact.createElement(
            "UICorner",
            {CornerRadius = UDim.new(1, 0)}
        )
        v13.UISizeConstraint = Roact.createElement(
            "UISizeConstraint",
            {MaxSize = Vector2.new(240, 28)}
        )

        return createElement(Interactable, v11, v13)
            or Roact.createElement(
                Skeleton,
                {
                    Size = UDim2.new(0, v9 + 4 + v7, 0, 28),
                    radius = Radius.Circle,
                }
            )
    end)
end

return v1