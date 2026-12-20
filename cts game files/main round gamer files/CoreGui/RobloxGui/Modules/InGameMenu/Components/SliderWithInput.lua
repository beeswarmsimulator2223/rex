-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.SliderWithInput
-- Decompile time: 9.51 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local UIBlox = InGameMenuDependencies.UIBlox
local Cryo = InGameMenuDependencies.Cryo
local t = InGameMenuDependencies.t
local withFoundationOrUIBloxStyle = require(CorePackages.Workspace.Packages.CoreGuiCommon).withFoundationOrUIBloxStyle
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local withCursorMigration = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.withSelectionCursorProvider
else
    Foundation.UNSTABLE.withCursorMigration
local CursorType = if not FFlagCoreUiMigrateUIBloxToFoundation then
    UIBlox.App.SelectionImage.CursorKind
else
    Foundation.Enums.CursorType
local Parent_2 = script.Parent.Parent
local ExternalEventConnection = require(Parent_2.Utility.ExternalEventConnection)
local FocusHandler = require(script.Parent.Connection.FocusHandler)
local Slider = require(script.Parent.Slider)
local AssetImage = require(script.Parent.AssetImage)
local v1 = Roact.PureComponent:extend("SliderWithInput")
v1.defaultProps = {width = UDim.new(1, 0)}
v1.validateProps = t.intersection(
    t.strictInterface({
        min = t.number,
        max = t.number,
        stepInterval = t.numberPositive,
        keyboardInputStepInterval = t.optional(t.numberPositive),
        value = t.number,
        valueChanged = t.callback,
        disabled = t.optional(t.boolean),
        width = t.optional(t.UDim),
        AnchorPoint = t.optional(t.Vector2),
        LayoutOrder = t.optional(t.integer),
        Position = t.optional(t.UDim2),
        canCaptureFocus = t.optional(t.boolean),
        isMenuOpen = t.optional(t.boolean),
        sliderDotRef = t.optional(t.table),
        onSelectionLost = t.callback,
        onSelectionGained = t.callback,
    }),
    function(a1) -- Line: 75
        if a1.max < a1.min then
            return false, "min must be less than or equal to max"
        end

        if not (a1.max < a1.value) and not (a1.value < a1.min) then
            return true
        end

        return false, "value must be within min and max"
    end
)

function v1.init(a1) -- Line: 88; upvalues: Roact (val)
    a1.textBoxRef = Roact.createRef()
    a1.state = {textEntryMode = false}
end

function v1:renderFocusHandler()
    -- Line: 96
    -- upvalues: Roact (val), FocusHandler (val), GuiService (val), ContextActionService (val)
    local createElement = Roact.createElement
    return createElement(
        FocusHandler,
        {
            isFocused = self.props.canCaptureFocus and self.state.textEntryMode or false,
            didFocus = function() -- Line: 100; upvalues: GuiService (upval), self (val), ContextActionService (upval)
                GuiService.CoreGuiNavigationEnabled = false
                local value = self.props.value
                local v1 = ContextActionService
                local ButtonB = Enum.KeyCode.ButtonB

                v1:BindCoreAction(
                    "LeaveTextEntryMode",
                    function(a1, a2) -- Line: 109; upvalues: self (upval), value (val)
                        if a2 ~= Enum.UserInputState.End then
                            return Enum.ContextActionResult.Pass
                        end

                        self:setState({textEntryMode = false})

                        local current = self.textBoxRef.current
                        current.Text = value

                        current:ReleaseFocus()

                        return Enum.ContextActionResult.Sink
                    end,
                    false,
                    ButtonB
                )
            end,
            didBlur = function() -- Line: 121; upvalues: GuiService (upval), ContextActionService (upval)
                GuiService.CoreGuiNavigationEnabled = true
                ContextActionService:UnbindCoreAction("LeaveTextEntryMode")
            end,
        }
    )
        or nil
end

function v1:renderWithSelectionCursor(a2)
    -- Line: 128
    -- upvalues: Cryo (val), Roact (val), Slider (val), withFoundationOrUIBloxStyle (val), AssetImage (val)
    -- upvalues: normalizeFontFace (val), CursorType (val), ExternalEventConnection (val), UserInputService (val)
    local props = self.props
    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(props.width.Scale, props.width.Offset, 0, 36),
            Position = props.Position,
            LayoutOrder = props.LayoutOrder,
        },
        {
            Slider = Roact.createElement(
                Slider,
                (Cryo.Dictionary.join(
                    props,
                    {
                        width = UDim.new(1, -80),
                        LayoutOrder = Cryo.None,
                        Position = Cryo.None,
                        AnchorPoint = Cryo.None,
                        keyboardInputStepInterval = Cryo.None,
                        NextSelectionRight = self.textBoxRef,
                    }
                ))
            ),
            TextContainer = withFoundationOrUIBloxStyle(
                function(a1) -- Line: 146
                    return {
                        Tokens = a1,
                        Theme = {
                            TextMuted = {
                                Color = a1.Color.Content.Muted.Color3,
                                Transparency = a1.Color.Content.Muted.Transparency,
                            },
                            TextDefault = {
                                Color = a1.Color.Content.Default.Color3,
                                Transparency = a1.Color.Content.Default.Transparency,
                            },
                            BackgroundUIContrast = {
                                Color = a1.Color.OverMedia.OverMedia_0.Color3,
                                Transparency = a1.Color.OverMedia.OverMedia_0.Transparency,
                            },
                        },
                        Font = {
                            BaseSize = 1,
                            Body = {
                                Font = a1.Typography.BodyLarge.Font,
                                RelativeSize = a1.Typography.BodyLarge.FontSize,
                                RelativeMinSize = a1.Typography.BodyLarge.FontSize,
                            },
                        },
                    }
                end,
                function(a1)
                    -- Line: 172
                    -- upvalues: props (val), Roact (upval), AssetImage (upval), self (val), normalizeFontFace (upval)
                    -- upvalues: a2 (val), CursorType (upval)
                    local TextMuted = props.disabled and a1.Theme.TextMuted
                        or a1.Theme.TextDefault
                    local createElement = Roact.createElement
                    local Label = AssetImage.Label
                    local v1 = {
                        BackgroundTransparency = 1,
                        imageKey = "RoundedRect",
                        ImageTransparency = a1.Theme.BackgroundUIContrast.Transparency,
                        ImageColor3 = a1.Theme.BackgroundUIContrast.Color,
                        Size = UDim2.new(0, 64, 0, 36),
                        Position = UDim2.new(1, 0, 0.5, 0),
                        AnchorPoint = Vector2.new(1, 0.5),
                    }
                    local v2 = {FocusHandler = self:renderFocusHandler()}
                    local createElement_2 = Roact.createElement
                    local v3 = {
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                        TextScaled = true,
                        ClearTextOnFocus = false,
                        TextEditable = not props.disabled,
                        TextColor3 = TextMuted.Color,
                        TextTransparency = TextMuted.Transparency,
                    }
                    v3.Text = tostring(props.value)
                    v3.NextSelectionLeft = self.props.sliderDotRef
                    v3.SelectionImageObject = a2(CursorType.InputFields)
                    v3[Roact.Event.SelectionLost] = self.props.onSelectionLost
                    v3[Roact.Event.SelectionGained] = self.props.onSelectionGained
                    v3[Roact.Ref] = self.textBoxRef
                    local Focused = Roact.Event.Focused
                    v3[Focused] = props.disabled
                        and function(a1) -- Line: 202
                            a1:ReleaseFocus(false)
                        end
                        or function() -- Line: 204; upvalues: self (upval)
                            self:setState({textEntryMode = true})
                        end

                    v3[Roact.Event.FocusLost] = function(a1, a2) -- Line: 207; upvalues: self (upval), props (upval)
                        self:setState({textEntryMode = false})

                        local v1 = tonumber(a1.Text)

                        if v1 ~= props.value then
                            if v1 == nil then
                                a1.Text = tostring(props.value)
                                return
                            end

                            local stepInterval = props.stepInterval

                            if props.keyboardInputStepInterval then
                                stepInterval = props.keyboardInputStepInterval
                            end

                            local v2 = math.clamp(math.floor(v1 / stepInterval + 0.5) * stepInterval, props.min, props.max)
                            a1.Text = tostring(v2)

                            if v2 ~= props.value then
                                props.valueChanged(v2)
                            end
                        end
                    end

                    v2.Box = createElement_2(
                        "TextBox",
                        v3,
                        {
                            TextSizeConstraint = Roact.createElement(
                                "UITextSizeConstraint",
                                {
                                    MinTextSize = a1.Font.Body.RelativeMinSize * a1.Font.BaseSize,
                                    MaxTextSize = a1.Font.Body.RelativeSize * a1.Font.BaseSize,
                                }
                            ),
                        }
                    )

                    return createElement(Label, v1, v2)
                end
            ),
            UserInputConnection = not props.disabled
                and Roact.createElement(
                    ExternalEventConnection,
                    {
                        event = UserInputService.InputBegan,
                        callback = function(a1, a2) -- Line: 245; upvalues: UserInputService (upval), self (val), props (val)
                            if a1.UserInputType ~= Enum.UserInputType.Keyboard
                                or (UserInputService:GetFocusedTextBox()) ~= self.textBoxRef.current then
                                return
                            end

                            local v1 = 0

                            if a1.KeyCode == Enum.KeyCode.Up then
                                v1 = 1
                            elseif a1.KeyCode == Enum.KeyCode.Down then
                                v1 = -1
                            end

                            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
                                or UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
                                v1 = v1 * 10
                            end

                            if v1 ~= 0 then
                                local v2 = math.clamp((math.floor((props.value + props.stepInterval * v1) / props.stepInterval + 0.5)) * props.stepInterval, props.min, props.max)

                                if v2 ~= props.value then
                                    props.valueChanged(v2)
                                end
                            end
                        end,
                    }
                ),
        }
    )
end

function v1.render(a1) -- Line: 285; upvalues: withCursorMigration (val)
    return withCursorMigration(function(a1_2) -- Line: 286; upvalues: a1 (val)
        return a1:renderWithSelectionCursor(a1_2)
    end)
end

return v1