-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Tooltip.TooltipContainer
-- Decompile time: 8.15 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local Otter = require(Parent_3.Otter)
local withStyle = require(Parent_2.Core.Style.withStyle)
local Images = require(Parent.ImageSet.Images)
local Label = require(Parent_2.Core.ImageSet.ImageSetComponent).Label
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local GetTextHeight = require(Parent_2.Core.Text.GetTextHeight)
local divideTransparency = require(Parent_2.Utility.divideTransparency)
local lerp = require(Parent_2.Utility.lerp)
local TooltipOrientation = require(Parent_4.Enum.TooltipOrientation)
local getPositionInfo = require(Parent_4.getPositionInfo)
local u61 = {}
u61[TooltipOrientation.Bottom] = Images["component_assets/triangleUp_16"]
u61[TooltipOrientation.Top] = Images["component_assets/triangleDown_16"]
u61[TooltipOrientation.Right] = Images["component_assets/triangleLeft_16"]
u61[TooltipOrientation.Left] = Images["component_assets/triangleRight_16"]
local u70 = {frequency = 50, dampingRatio = 1}
local v1 = Roact.PureComponent:extend("TooltipContainer")
v1.validateProps = t.strictInterface({
    triggerPosition = t.Vector2,
    triggerSize = t.Vector2,
    bodyText = t.string,
    headerText = t.optional(t.string),
    screenSize = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    orientation = t.optional(TooltipOrientation.isEnumValue),
    isDirectChild = t.optional(t.boolean),
})
v1.defaultProps = {
    isDirectChild = false,
    screenSize = Vector2.new(10000, 10000),
    orientation = TooltipOrientation.Bottom,
}

function v1.init(a1) -- Line: 61; upvalues: Roact (val), Otter (val), u70 (val)
    a1.visible = true
    local v1, v2 = Roact.createBinding(0)
    a1.progress = v1
    a1.progressMotor = Otter.createSingleMotor(0)

    a1.progressMotor:onStep(v2)
    a1.progressMotor:setGoal((Otter.spring(1, u70)))
end

function v1.render(a1)
    -- Line: 72
    -- upvalues: withStyle (val), GetTextSize (val), GetTextHeight (val), getPositionInfo (val), lerp (val)
    -- upvalues: divideTransparency (val), Roact (val), Label (val), u61 (val), GenericTextLabel (val)
    return withStyle(function(a1_2)
        -- Line: 73
        -- upvalues: GetTextSize (upval), a1 (val), GetTextHeight (upval), getPositionInfo (upval), lerp (upval)
        -- upvalues: divideTransparency (upval), Roact (upval), Label (upval), u61 (upval), GenericTextLabel (upval)
        local Font = a1_2.Font
        local Theme = a1_2.Theme
        local CaptionHeader = Font.CaptionHeader
        local CaptionBody = Font.CaptionBody
        local v1 = Font.BaseSize * Font.CaptionBody.RelativeSize
        local X = GetTextSize(a1.props.bodyText, v1, CaptionBody.Font, Vector2.new()).X

        if a1.props.headerText then
            X = math.max(X, (GetTextSize(a1.props.headerText, Font.BaseSize * CaptionHeader.RelativeSize, CaptionHeader.Font, (Vector2.new()))).X)
        end

        local v2 = math.min(X, 216)
        local v3 = v2 + 24
        local v4 = GetTextHeight(a1.props.bodyText, CaptionBody.Font, v1, v2)
        local v5 = a1.props.headerText
            and GetTextHeight(a1.props.headerText, CaptionHeader.Font, v1, v2)
            or 0
        local v6 = a1.props.headerText and v5 + v4 + 24 + 4 or v4 + 24
        local u102 = getPositionInfo(v3, v6, a1.props.orientation, a1.props.triggerPosition, a1.props.triggerSize, a1.props.screenSize, a1.props.position)
        local v7 = a1.progress:map(function(a1_2) -- Line: 113; upvalues: a1 (upval), u102 (val)
            local position = if not a1.props.position then
                a1.props.isDirectChild and u102.position or u102.absolutePosition
            else
                a1.props.position
            return position:lerp(position + u102.animatedDistance, a1_2)
        end)
        local v8 = a1.progress:map(function(a1)
            -- Line: 124
            -- upvalues: Theme (val), lerp (upval), divideTransparency (upval)
            return lerp(1, divideTransparency(Theme.BackgroundMuted.Transparency, 1), a1)
        end)
        local v9 = a1.progress:map(function(a1)
            -- Line: 130
            -- upvalues: Theme (val), lerp (upval), divideTransparency (upval)
            return lerp(1, divideTransparency(Theme.TextEmphasis.Transparency, 2), a1)
        end)
        local createElement = Roact.createElement
        local v10 = {BackgroundTransparency = 1, BorderSizePixel = 0, Visible = a1.visible, Position = v7}
        local v11 = not (u102.fillDirection ~= Enum.FillDirection.Vertical)
            and UDim2.fromOffset(v3, v6 + 8)
            or UDim2.fromOffset(v3 + 8, v6)
        v10.Size = v11
        v11 = {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = u102.fillDirection,
                }
            ),
        }
        local createElement_3 = Roact.createElement
        local v12 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = u102.caretFrameSize,
            LayoutOrder = u102.caretLayoutOrder,
        }
        local v13 = {}
        local createElement_4 = Roact.createElement
        local v14 = Label
        local v15 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = u102.caretPosition,
            AnchorPoint = u102.caretAnchorPoint,
            Size = u102.caretImageSize,
            Image = u61[u102.updatedOrientation],
            ImageColor3 = Theme.BackgroundMuted.Color,
            ImageTransparency = v8,
        }
        v15[Roact.Ref] = a1.caretRef
        v13.Caret = createElement_4(v14, v15)
        v11.CaretFrame = createElement_3("Frame", v12, v13)
        local createElement_5 = Roact.createElement
        v12 = {
            AutoButtonColor = false,
            Text = "",
            Selectable = false,
            BorderSizePixel = 0,
            Size = UDim2.fromOffset(v3, v6),
            BackgroundColor3 = Theme.BackgroundMuted.Color,
            BackgroundTransparency = v8,
            LayoutOrder = u102.contentLayoutOrder,
        }
        v13 = {
            VerticalLayout = Roact.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, 4),
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, 12),
                    PaddingBottom = UDim.new(0, 12),
                    PaddingLeft = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 12),
                }
            ),
        }
        local headerText_2 = a1.props.headerText
            and Roact.createElement(
                GenericTextLabel,
                {
                    LayoutOrder = 1,
                    colorStyle = Theme.TextEmphasis,
                    fontStyle = CaptionHeader,
                    Text = a1.props.headerText,
                    TextTransparency = v9,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, 0, 0, v5),
                }
            )
        v13.Header = headerText_2
        v13.Body = Roact.createElement(
            GenericTextLabel,
            {
                LayoutOrder = 2,
                colorStyle = Theme.TextDefault,
                fontStyle = CaptionBody,
                Text = a1.props.bodyText,
                TextTransparency = v9,
                TextXAlignment = Enum.TextXAlignment.Left,
                Size = UDim2.new(1, 0, 0, v4),
            }
        )
        v11.Content = createElement_5("TextButton", v12, v13)

        return createElement("Frame", v10, v11)
    end)
end

function v1.didMount(a1) -- Line: 212
    a1.progressMotor:start()
end

function v1.didUpdate(a1, a2, a3) -- Line: 216
    if a2.triggerPosition == a1.props.triggerPosition then
        return
    end

    if not (a1.props.triggerPosition.Y < 0)
        and not (a1.props.screenSize.Y
            < a1.props.triggerPosition.Y + a1.props.triggerSize.Y) then
        a1.visible = true
        return
    end

    a1.visible = false
end

function v1.willUnmount(a1) -- Line: 229
    a1.progressMotor:destroy()

    a1.progressMotor = nil
end

return v1