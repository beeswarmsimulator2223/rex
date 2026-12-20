-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Toggle.Toggle
-- Decompile time: 5.90 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Otter = require(Parent.Otter)
local React = require(Parent.React)
local Constants = require(Foundation.Constants)
local Components = Foundation.Components
local InternalInput = require(Components.InternalInput)
local Knob = require(Components.Knob)
local PresentationContext = require(Foundation.Providers.Style.PresentationContext)

require(Components.Types)

local useUncontrolledState = require(Components.InternalInput.useUncontrolledState)
local BuilderIcons = require(Parent.BuilderIcons)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)

require(Foundation.Enums.ControlState)

local useToggleVariants = require(script.Parent.useToggleVariants)
local InputSize = require(Foundation.Enums.InputSize)

require(Foundation.Enums.InputLabelSize)

local InputPlacement = require(Foundation.Enums.InputPlacement)
local useInputGroupDefaults = require(Components.InternalInputGroup.useInputGroupDefaults)
local u75 = {frequency = 4}
local u76 = {
    Selectable = true,
    testId = "--foundation-toggle",
    size = InputSize.Medium,
    placement = InputPlacement.Start,
}
local u79 = {colorNamespace = ColorNamespace.Color}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 70
        -- upvalues: useInputGroupDefaults (val), u76 (val), useTokens (val), useToggleVariants (val)
        -- upvalues: useUncontrolledState (val), InputSize (val), React (val), Otter (val), u75 (val)
        -- upvalues: InternalInput (val), withCommonProps (val), Constants (val), PresentationContext (val), u79 (val)
        -- upvalues: Knob (val), BuilderIcons (val)
        local v1 = useInputGroupDefaults(a1, u76)
        local u11 = useToggleVariants(useTokens(), v1.size)
        local u15, v2 = useUncontrolledState(v1.isChecked, v1.onActivated)
        local Medium = if v1.size ~= InputSize.Large then v1.size else InputSize.Medium
        local u25 = if not u15 then 0 else 1
        local v3, u31 = React.useBinding(u25)
        local u35 = React.useRef(nil)
        local v4 = v3:map(function(a1) -- Line: 83; upvalues: u11 (val)
            return u11.knob.offPosition:Lerp(u11.knob.onPosition, a1)
        end)

        React.useEffect(
            function() -- Line: 88; upvalues: Otter (upval), u25 (val), u35 (val), u31 (val)
                local u3 = Otter.createSingleMotor(u25)
                u35.current = u3

                u3:start()

                u3:onStep(function(a1) -- Line: 93; upvalues: u31 (upval)
                    u31(a1)
                end)

                return function() -- Line: 97; upvalues: u3 (val)
                    u3:destroy()
                end
            end,
            {}
        )

        local v5 = {u15}
        React.useEffect(
            function() -- Line: 102; upvalues: u15 (val), u35 (val), Otter (upval), u75 (upval)
                local v1 = if not u15 then 0 else 1

                if u35.current then
                    local v2 = u75
                    u35.current:setGoal((Otter.spring(v1, v2)))
                end
            end,
            v5
        )

        return React.createElement(
            InternalInput,
            withCommonProps(
                v1,
                {
                    isChecked = u15,
                    isDisabled = v1.isDisabled,
                    onActivated = v2,
                    label = {
                        text = v1.label,
                        position = Constants.INPUT_PLACEMENT_TO_LABEL_ALIGNMENT[v1.placement],
                        hint = v1.hint,
                    },
                    customVariantProps = u11.input,
                    size = v1.size,
                    Selectable = v1.Selectable,
                    NextSelectionUp = v1.NextSelectionUp,
                    NextSelectionDown = v1.NextSelectionDown,
                    NextSelectionLeft = v1.NextSelectionLeft,
                    NextSelectionRight = v1.NextSelectionRight,
                    ref = a2,
                }
            ),
            React.createElement(
                PresentationContext.Provider,
                {value = u79},
                {
                    Knob = React.createElement(
                        Knob,
                        {
                            hasShadow = false,
                            size = Medium,
                            AnchorPoint = Vector2.new(0, 0.5),
                            Position = v4,
                            icon = if not u15 then
                                nil
                            else
                                {
                                    name = BuilderIcons.Icon.Check,
                                    variant = BuilderIcons.IconVariant.Regular,
                                },
                            testId = ("%*--knob"):format(v1.testId),
                        }
                    ),
                }
            )
        )
    end)
)