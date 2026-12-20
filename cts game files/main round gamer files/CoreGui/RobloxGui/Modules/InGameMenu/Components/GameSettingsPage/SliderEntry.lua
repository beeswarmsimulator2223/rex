-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.GameSettingsPage.SliderEntry
-- Decompile time: 2.87 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local InGameMenuDependencies = require(CorePackages.Packages.InGameMenuDependencies)
local Roact = InGameMenuDependencies.Roact
local t = InGameMenuDependencies.t
local Parent_3 = script.Parent.Parent.Parent
local InputLabel = require(script.Parent.InputLabel)
local SliderWithInput = require(Parent_3.Components.SliderWithInput)
local v1 = Roact.PureComponent:extend("SliderEntry")
v1.validateProps = t.strictInterface({
    LayoutOrder = t.integer,
    labelKey = t.string,
    min = t.number,
    max = t.number,
    stepInterval = t.number,
    keyboardInputStepInterval = t.optional(t.numberPositive),
    value = t.number,
    disabled = t.optional(t.boolean),
    valueChanged = t.callback,
    canCaptureFocus = t.optional(t.boolean),
    isMenuOpen = t.optional(t.boolean),
    buttonRef = t.optional(t.table),
})

function v1.init(a1) -- Line: 29
    a1.state = {isFrameSelectable = true}
end

function v1.render(a1) -- Line: 35; upvalues: Roact (val), GuiService (val), InputLabel (val), SliderWithInput (val)
    local buttonRef = a1.props.buttonRef

    if not buttonRef then
        buttonRef = Roact.createRef()
    end

    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 92),
        LayoutOrder = a1.props.LayoutOrder,
        Selectable = a1.state.isFrameSelectable,
    }

    v1[Roact.Event.SelectionGained] = function() -- Line: 45; upvalues: GuiService (upval), buttonRef (val), a1 (val)
        GuiService.SelectedCoreObject = buttonRef:getValue()
        a1:setState({isFrameSelectable = false})
    end

    return createElement(
        "Frame",
        v1,
        {
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, 24),
                    PaddingTop = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 30),
                    PaddingBottom = UDim.new(0, 24),
                }
            ),
            Label = Roact.createElement(
                InputLabel,
                {
                    Size = UDim2.new(1, 0, 0, 24),
                    localizationKey = a1.props.labelKey,
                    Position = UDim2.new(0, 0, 0, 0),
                    AnchorPoint = Vector2.new(0, 0),
                }
            ),
            Slider = Roact.createElement(
                SliderWithInput,
                {
                    min = a1.props.min,
                    max = a1.props.max,
                    stepInterval = a1.props.stepInterval,
                    keyboardInputStepInterval = a1.props.keyboardInputStepInterval,
                    value = a1.props.value,
                    Position = UDim2.new(0, 0, 0, 32),
                    disabled = a1.props.disabled,
                    valueChanged = a1.props.valueChanged,
                    canCaptureFocus = a1.props.canCaptureFocus,
                    isMenuOpen = a1.props.isMenuOpen,
                    sliderDotRef = buttonRef,
                    onSelectionLost = function() -- Line: 81; upvalues: a1 (val)
                        a1:setState({isFrameSelectable = true})
                    end,
                    onSelectionGained = function() -- Line: 86; upvalues: a1 (val)
                        a1:setState({isFrameSelectable = false})
                    end,
                }
            ),
        }
    )
end

return v1