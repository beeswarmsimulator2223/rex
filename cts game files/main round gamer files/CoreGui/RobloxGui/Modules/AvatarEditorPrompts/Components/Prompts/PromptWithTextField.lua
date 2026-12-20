-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Components.Prompts.PromptWithTextField
-- Decompile time: 6.81 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local withStyle = UIBlox.Style.withStyle
local Images = UIBlox.App.ImageSet.Images

CoreGui:WaitForChild("RobloxGui")

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local u66 = Images["component_assets/circle_17_stroke_1"]
local u72 = Rect.new(8, 8, 8, 8)
local v1 = Roact.PureComponent:extend("PromptWithTextField")
v1.validateProps = t.strictInterface({
    fieldText = t.string,
    onFieldTextUpdated = t.callback,
    title = t.string,
    bodyText = t.optional(t.string),
    buttonStackInfo = t.table,
    screenSize = t.Vector2,
})

function v1.init(a1) -- Line: 50; upvalues: Roact (val), UserInputService (val)
    a1:setState({alertPosition = UDim2.fromScale(0.5, 0.5)})

    a1.textBoxRef = Roact.createRef()

    function a1.textUpdated(a1_2) -- Line: 57; upvalues: a1 (val)
        a1.props.onFieldTextUpdated(a1_2.Text)
    end

    a1.lastAlertHeight = 100

    function a1.calculateAlertPosition() -- Line: 63; upvalues: UserInputService (upval), a1 (val)
        local v1 = UDim2.fromScale(0.5, 0.5)

        if UserInputService.OnScreenKeyboardVisible then
            local v2 = (a1.props.screenSize.Y - UserInputService.OnScreenKeyboardSize.Y)
                / 2
            local v3 = v2 - a1.lastAlertHeight / 2

            if v3 < 20 then
                v2 = v2 + (20 - v3)
            end

            v1 = UDim2.new(0.5, 0, 0, v2)
        end

        if a1.state.alertPosition ~= v1 then
            a1:setState({alertPosition = v1})
        end
    end

    function a1.alertSizeChanged(a1_2) -- Line: 86; upvalues: a1 (val)
        a1.lastAlertHeight = a1_2.AbsoluteSize.Y
        a1.calculateAlertPosition()
    end

    function a1.alertMounted() -- Line: 92; upvalues: a1 (val)
        local v1 = a1.textBoxRef:getValue()

        if v1 then
            v1:CaptureFocus()
        end
    end
end

function v1.renderAlertMiddleContent(a1)
    -- Line: 100
    -- upvalues: withStyle (val), Roact (val), ImageSetLabel (val), u66 (val), u72 (val), RoactGamepad (val)
    -- upvalues: RobloxTranslator (val)
    return withStyle(function(a1_2)
        -- Line: 101
        -- upvalues: Roact (upval), ImageSetLabel (upval), u66 (upval), u72 (upval), RoactGamepad (upval)
        -- upvalues: RobloxTranslator (upval), a1 (val)
        local Font = a1_2.Font
        local Theme = a1_2.Theme
        local createElement = Roact.createElement
        local v1 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 35),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
        }
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = ImageSetLabel
        local v4 = {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Image = u66,
            ImageColor3 = Theme.UIDefault.Color,
            ImageTransparency = Theme.UIDefault.Transparency,
            ScaleType = Enum.ScaleType.Slice,
            Size = UDim2.new(1, 0, 1, -5),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            SliceCenter = u72,
        }
        local v5 = {}
        local createElement_3 = Roact.createElement
        local TextBox = RoactGamepad.Focusable.TextBox
        local v6 = {
            BackgroundTransparency = 1,
            ClearTextOnFocus = false,
            Font = Font.Header2.Font,
            TextSize = Font.BaseSize * Font.CaptionBody.RelativeSize,
            PlaceholderColor3 = Theme.TextDefault.Color,
            PlaceholderText = RobloxTranslator:FormatByKey("CoreScripts.AvatarEditorPrompts.OutfitNamePlaceholder"),
            Position = UDim2.new(0, 6, 0, 0),
            Size = UDim2.new(1, -12, 1, 0),
            TextColor3 = Theme.TextEmphasis.Color,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Text = a1.props.fieldText,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            OverlayNativeInput = true,
        }
        v6[Roact.Change.Text] = a1.textUpdated
        v6[Roact.Ref] = a1.textBoxRef
        v5.Textbox = createElement_3(TextBox, v6)
        v2.TextboxBorder = createElement_2(v3, v4, v5)

        return createElement("Frame", v1, v2)
    end)
end

function v1.render(a1)
    -- Line: 149
    -- upvalues: Roact (val), InteractiveAlert (val), ExternalEventConnection (val), UserInputService (val)
    return Roact.createFragment({
        InteractiveAlert = Roact.createElement(
            InteractiveAlert,
            {
                isMiddleContentFocusable = true,
                title = a1.props.title,
                bodyText = a1.props.bodyText,
                buttonStackInfo = a1.props.buttonStackInfo,
                position = a1.state.alertPosition,
                screenSize = a1.props.screenSize,
                middleContent = function() -- Line: 159; upvalues: a1 (val)
                    return a1:renderAlertMiddleContent()
                end,
                onAbsoluteSizeChanged = a1.alertSizeChanged,
                onMounted = a1.alertMounted,
            }
        ),
        OnScreenKeyboardVisibleConnection = Roact.createElement(
            ExternalEventConnection,
            {
                event = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible"),
                callback = a1.calculateAlertPosition,
            }
        ),
        OnScreenKeyboardSizeConnection = Roact.createElement(
            ExternalEventConnection,
            {
                event = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize"),
                callback = a1.calculateAlertPosition,
            }
        ),
    })
end

function v1.didMount(a1) -- Line: 179
    a1.calculateAlertPosition()
end

return RoactRodux.connect(
    function(a1) -- Line: 183
        return {screenSize = a1.screenSize}
    end,
    nil
)(v1)