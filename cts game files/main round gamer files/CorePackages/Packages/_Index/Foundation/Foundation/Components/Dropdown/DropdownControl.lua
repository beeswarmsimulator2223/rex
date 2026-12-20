-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dropdown.DropdownControl
-- Decompile time: 5.38 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Components = Foundation.Components

require(Components.BaseMenu)

local View = require(Components.View)
local Constants = require(Foundation.Constants)
local Icon = require(Components.Icon)
local InputField = require(Components.InputField)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
local Text = require(Components.Text)

require(Foundation.Components.Types)

local blendTransparencies = require(Foundation.Utility.blendTransparencies)
local getInputTextSize = require(Foundation.Utility.getInputTextSize)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local useDropdownVariants = require(script.Parent.useDropdownVariants)
local ControlState = require(Foundation.Enums.ControlState)

require(Foundation.Enums.CursorType)
require(Foundation.Enums.InputSize)

local InputVariant = require(Foundation.Enums.InputVariant)
local BuilderIcons = require(Parent.BuilderIcons)
local ChevronLargeUp = BuilderIcons.Icon.ChevronLargeUp
local ChevronLargeDown = BuilderIcons.Icon.ChevronLargeDown
local u85 = {isMenuOpen = false, placeholder = "", Selectable = true, variant = InputVariant.Standard}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 64
        -- upvalues: withDefaults (val), u85 (val), useTokens (val), React (val), ControlState (val)
        -- upvalues: useDropdownVariants (val), InputField (val), withCommonProps (val), getInputTextSize (val)
        -- upvalues: View (val), StateLayerAffordance (val), blendTransparencies (val), Constants (val), Text (val)
        -- upvalues: Icon (val), ChevronLargeUp (val), ChevronLargeDown (val)
        local u5 = withDefaults(a1, u85)
        local u7 = useTokens()
        local v1, u13 = React.useState(ControlState.Initialize)
        local u43 = useDropdownVariants(u7, u5.size, u5.variant, v1, u5.item == nil, u5.hasError or false, u5.isMenuOpen, v1 == ControlState.Hover)
        local v2 = {u7}
        local u50 = React.useMemo(
            function() -- Line: 80; upvalues: u7 (val)
                return {
                    radius = UDim.new(0, u7.Radius.Small),
                    offset = u7.Size.Size_200,
                    borderWidth = u7.Stroke.Thicker,
                }
            end,
            v2
        )

        return React.createElement(
            InputField,
            withCommonProps(
                u5,
                {
                    size = getInputTextSize(u5.size),
                    hasError = u5.hasError,
                    isDisabled = u5.isDisabled,
                    label = u5.label,
                    hint = u5.hint,
                    ref = a2,
                    width = u5.width,
                    input = function(a1)
                        -- Line: 99
                        -- upvalues: React (upval), View (upval), u13 (val), u5 (val), u50 (val)
                        -- upvalues: StateLayerAffordance (upval), u43 (val), blendTransparencies (upval)
                        -- upvalues: Constants (upval), Text (upval), Icon (upval), ChevronLargeUp (upval)
                        -- upvalues: ChevronLargeDown (upval), u7 (val)
                        local createElement = React.createElement
                        local v1 = View
                        local v2 = {
                            onStateChanged = u13,
                            isDisabled = u5.isDisabled,
                            onActivated = u5.onActivated,
                        }
                        v2.selection = {
                            Selectable = if not u5.isDisabled then u5.Selectable else false,
                            NextSelectionUp = u5.NextSelectionUp,
                            NextSelectionDown = u5.NextSelectionDown,
                            NextSelectionLeft = u5.NextSelectionLeft,
                            NextSelectionRight = u5.NextSelectionRight,
                        }
                        v2.cursor = u50
                        local v3 = {affordance = StateLayerAffordance.None}
                        v2.stateLayer = v3

                        if not u43.container.bgStyle then
                            v3 = nil
                        else
                            v3 = {Color3 = u43.container.bgStyle.Color3}
                            local Transparency = if not u5.isDisabled then
                                u43.container.bgStyle.Transparency
                            else
                                blendTransparencies(u43.container.bgStyle.Transparency, Constants.DISABLED_TRANSPARENCY)
                            v3.Transparency = Transparency
                        end

                        v2.backgroundStyle = v3

                        if not u43.container.strokeStyle then
                            v3 = nil
                        else
                            v3 = {Color = u43.container.strokeStyle.Color3}
                            local Transparency_2 = if not u5.isDisabled then
                                u43.container.strokeStyle.Transparency
                            else
                                blendTransparencies(u43.container.strokeStyle.Transparency, Constants.DISABLED_TRANSPARENCY)
                            v3.Transparency = Transparency_2
                            v3.Thickness = u43.container.strokeThickness
                            v3.BorderStrokePosition = Enum.BorderStrokePosition.Inner
                        end

                        v2.stroke = v3
                        v2.tag = u43.container.tag
                        v2.ref = u5.inputRef
                        v2.testId = ("%*--control"):format(u5.testId)
                        v3 = {}
                        local createElement_2 = React.createElement
                        local v4 = {LayoutOrder = 1}
                        local text = if not u5.item then u5.placeholder else u5.item.text
                        v4.Text = text
                        v4.tag = u43.text.tag
                        v3.Text = createElement_2(Text, v4)
                        local createElement_3 = React.createElement
                        v4 = {
                            LayoutOrder = 2,
                            name = if not u5.isMenuOpen then ChevronLargeDown else ChevronLargeUp,
                            size = u43.arrow.size,
                            style = if not u5.isDisabled then nil else u7.Color.Content.Muted,
                            tag = u43.text.tag,
                            testId = ("%*--arrow"):format(u5.testId),
                        }
                        v3.Arrow = createElement_3(Icon, v4)

                        return createElement(v1, v2, v3)
                    end,
                }
            )
        )
    end)
)