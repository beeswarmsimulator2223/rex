-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Modal.EducationalModal
-- Decompile time: 12.01 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local FitFrame = require(Parent_3.FitFrame)
local Foundation = require(Parent_3.Foundation)
local FitFrameVertical = FitFrame.FitFrameVertical
local Label = require(Parent_2.Core.ImageSet.ImageSetComponent).Label
local GenericTextLabel = require(Parent_2.Core.Text.GenericTextLabel.GenericTextLabel)
local withStyle = require(Parent_2.Core.Style.withStyle)
local ButtonType = require(Parent_2.App.Button.Enum.ButtonType)
local getIconSize = require(Parent.ImageSet.getIconSize)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local Checkbox = Foundation.Checkbox
local PartialPageModal = require(Parent_4.PartialPageModal)
local v1 = Roact.PureComponent:extend("EducationalModal")
v1.validateProps = t.strictInterface({
    bodyContents = t.array(
        t.strictInterface({
            icon = t.optional(t.union(t.string, t.table)),
            text = t.string,
            layoutOrder = t.optional(t.integer),
            isSystemMenuIcon = t.optional(t.boolean),
        })
    ),
    hasDoNotShow = t.optional(t.boolean),
    cancelText = t.string,
    confirmText = t.string,
    doNotShowText = t.optional(t.string),
    titleText = t.optional(t.string),
    titleBackgroundImageProps = t.strictInterface({
        image = t.string,
        imageHeight = t.number,
        text = t.optional(t.string),
    }),
    screenSize = t.Vector2,
    onDismiss = t.callback,
    onCancel = t.callback,
    onConfirm = t.callback,
})

local function ContentItem(a1)
    -- Line: 69
    -- upvalues: Roact (val), Label (val), getIconSize (val), IconSize (val), GenericTextLabel (val)
    local v1 = Vector2.new(16, 16)
    local v2 = a1.isSystemMenuIcon or false
    local icon = v2 or a1.icon
    local stylePalette = a1.stylePalette
    local Theme = stylePalette.Theme
    local Font = stylePalette.Font
    local v3 = Font.Body.RelativeSize * Font.BaseSize
    local createElement = Roact.createElement
    local v4 = {BackgroundTransparency = 1}
    local v5 = icon and UDim2.new(0, 253, 0, v1.Y) or UDim2.new(1, 0, 0, v1.Y)
    v4.Size = v5
    v4.AutomaticSize = icon and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
    v4.LayoutOrder = a1.layoutOrder
    v5 = {}
    local createElement_2 = Roact.createElement
    local v6 = {
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Horizontal,
    }
    local v7 = v2 and UDim.new(0, 10) or UDim.new(0, 8)
    v6.Padding = v7
    v6.VerticalAlignment = Enum.VerticalAlignment.Center
    v5.HorizontalLayout = createElement_2("UIListLayout", v6)
    local createElement_3 = Roact.createElement
    v6 = {}
    v7 = v2 and UDim.new(0, 2) or UDim.new(0, 0)
    v6.PaddingLeft = v7
    v5.Padding = createElement_3("UIPadding", v6)
    local v8 = v2
        and Roact.createElement(
            Label,
            {
                BackgroundTransparency = 1,
                Image = "rbxasset://textures/ui/TopBar/iconBase.png",
                LayoutOrder = 1,
                Size = UDim2.fromOffset(32, 32),
            },
            {
                Icon = Roact.createElement(
                    Label,
                    {
                        ZIndex = 1,
                        BackgroundTransparency = 1,
                        Image = "rbxasset://textures/ui/TopBar/coloredlogo.png",
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromOffset(24, 24),
                    }
                ),
            }
        )
        or icon
            and Roact.createElement(
                Label,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Image = a1.icon,
                    Size = UDim2.fromOffset(getIconSize(IconSize.Medium), getIconSize(IconSize.Medium)),
                    ImageColor3 = Theme.IconDefault.Color,
                    ImageTransparency = Theme.IconDefault.Transparency,
                }
            )
            or nil
    v5.Icon = v8
    local text = a1.text

    if text then
        local createElement_7 = Roact.createElement
        v6 = {
            BackgroundTransparency = 1,
            TextWrapped = true,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, v1.Y),
        }
        v6.AutomaticSize = icon and Enum.AutomaticSize.None or Enum.AutomaticSize.Y
        v6.Text = a1.text
        v6.TextSize = v3
        v6.colorStyle = Theme.TextDefault
        v6.TextTransparency = Theme.TextDefault.Transparency
        v6.fontStyle = Font.Body
        v6.TextXAlignment = icon and Enum.TextXAlignment.Left
            or Enum.TextXAlignment.Center
        text = createElement_7(GenericTextLabel, v6)
    end

    v5.Text = text

    return createElement("Frame", v4, v5)
end

function v1.init(a1) -- Line: 134; upvalues: Roact (val)
    a1.state = {shouldNotShowAgain = false}
    local v1, v2 = Roact.createBinding(Vector2.new(0, 0))
    a1.contentSize = v1
    a1.changeContentSize = v2

    function a1.toggleDoNotShow() -- Line: 140; upvalues: a1 (val)
        a1:setState(function(a1) -- Line: 141
            return {shouldNotShowAgain = not a1.shouldNotShowAgain}
        end)
    end

    function a1.onDismiss() -- Line: 148; upvalues: a1 (val)
        a1.props.onDismiss(a1.state.shouldNotShowAgain)
    end

    function a1.onCancel() -- Line: 151; upvalues: a1 (val)
        a1.props.onCancel(a1.state.shouldNotShowAgain)
    end

    function a1.onConfirm() -- Line: 154; upvalues: a1 (val)
        a1.props.onConfirm(a1.state.shouldNotShowAgain)
    end
end

function v1.render(a1)
    -- Line: 159
    -- upvalues: withStyle (val), Roact (val), ContentItem (val), Checkbox (val), PartialPageModal (val)
    -- upvalues: ButtonType (val), FitFrameVertical (val)
    local props = a1.props
    local hasDoNotShow = props.hasDoNotShow

    return withStyle(function(a1_2)
        -- Line: 163
        -- upvalues: props (val), Roact (upval), ContentItem (upval), hasDoNotShow (val), Checkbox (upval), a1 (val)
        -- upvalues: PartialPageModal (upval), ButtonType (upval), FitFrameVertical (upval)
        local v1 = 0
        local v2 = {}

        for i, v in ipairs(props.bodyContents) do
            table.insert(
                v2,
                (Roact.createElement(
                    ContentItem,
                    {
                        key = tostring(i),
                        icon = v.icon,
                        text = v.text,
                        layoutOrder = i,
                        isSystemMenuIcon = v.isSystemMenuIcon,
                        stylePalette = a1_2,
                    }
                ))
            )

            v1 = v1 + 1
        end

        local Theme = a1_2.Theme

        if hasDoNotShow then
            table.insert(
                v2,
                (Roact.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 50),
                        LayoutOrder = v1 + 1,
                    },
                    {
                        UIListLayout = Roact.createElement(
                            "UIListLayout",
                            {
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                FillDirection = Enum.FillDirection.Vertical,
                                Padding = UDim.new(0, 21),
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            }
                        ),
                        Divider = Roact.createElement(
                            "Frame",
                            {
                                LayoutOrder = 1,
                                BorderSizePixel = 0,
                                BackgroundColor3 = Theme.Divider.Color,
                                BackgroundTransparency = Theme.Divider.Transparency,
                                Size = UDim2.new(1, 0, 0, 1),
                            }
                        ),
                        DoNotShowCheckbox = Roact.createElement(
                            Checkbox,
                            {
                                LayoutOrder = 2,
                                label = props.doNotShowText,
                                onActivated = a1.toggleDoNotShow,
                                isChecked = a1.state.shouldNotShowAgain,
                            }
                        ),
                    }
                ))
            )
        end

        local createElement_5 = Roact.createElement
        local v3 = PartialPageModal
        local v4 = {
            bottomPadding = 50,
            title = props.titleText,
            titleBackgroundImageProps = props.titleBackgroundImageProps,
            screenSize = props.screenSize,
        }
        local v5 = {}
        local v6 = {}
        local v7 = {}
        local v8 = {isDisabled = false}
        local onCancel = if not hasDoNotShow then props.onCancel else a1.onCancel
        v8.onActivated = onCancel
        v8.text = props.cancelText
        v7.props = v8
        v8 = {buttonType = ButtonType.PrimarySystem}
        local v9 = {isDisabled = false}
        local onConfirm = if not hasDoNotShow then props.onConfirm else a1.onConfirm
        v9.onActivated = onConfirm
        v9.text = props.confirmText
        v8.props = v9
        v6[1] = v7
        v6[2] = v8
        v5.buttons = v6
        v4.buttonStackProps = v5
        local onDismiss = if not hasDoNotShow then props.onDismiss else a1.onDismiss
        v4.onCloseClicked = onDismiss
        v5 = {}
        local createElement_6 = Roact.createElement
        v7 = FitFrameVertical
        v8 = {
            BackgroundTransparency = 1,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            width = UDim.new(1, 0),
            contentPadding = UDim.new(0, 28),
            margin = {top = 36, bottom = 36},
        }

        v8[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 245; upvalues: a1 (upval)
            a1.changeContentSize(a1_2.AbsoluteSize)
        end

        v5.BodyContents = createElement_6(v7, v8, v2)

        return createElement_5(v3, v4, v5)
    end)
end

return v1