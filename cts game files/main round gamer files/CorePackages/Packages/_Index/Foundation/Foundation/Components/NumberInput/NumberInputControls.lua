-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NumberInput.NumberInputControls
-- Decompile time: 6.62 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local useTokens = require(Foundation.Providers.Style.useTokens)
local Components = Foundation.Components
local Constants = require(Foundation.Constants)
local Icon = require(Components.Icon)

require(Foundation.Components.Types)

local View = require(Components.View)
local blendTransparencies = require(Foundation.Utility.blendTransparencies)
local mapBindable = require(Foundation.Utility.mapBindable)
local useNumberInputVariants = require(Components.NumberInput.useNumberInputVariants)

require(Foundation.Enums.InputSize)
require(Foundation.Enums.IconSize)
require(Foundation.Enums.InputVariant)
require(Foundation.Enums.NumberInputControlsVariant)

local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)

local function IncrementButton(a1)
    -- Line: 62
    -- upvalues: useTokens (val), React (val), View (val), ReactIs (val), mapBindable (val), StateLayerAffordance (val)
    -- upvalues: Icon (val), blendTransparencies (val), Constants (val)
    -- types: a1: table
    local u2 = useTokens()
    return React.createElement(
        View,
        {
            onActivated = a1.onActivated,
            isDisabled = if not ReactIs.isBinding(a1.isDisabled) then a1.isDisabled else false,
            selection = {
                Selectable = mapBindable(
                    a1.isDisabled,
                    function(a1) -- Line: 83
                        return not a1
                    end
                ),
            },
            stateLayer = {
                affordance = mapBindable(
                    a1.isDisabled,
                    function(a1) -- Line: 88; upvalues: StateLayerAffordance (upval)
                        if a1 then
                            return StateLayerAffordance.None
                        end

                        return StateLayerAffordance.Background
                    end
                ),
            },
            cursor = React.useMemo(
                function() -- Line: 75; upvalues: a1 (val), u2 (val)
                    return {
                        radius = UDim.new(0, a1.radius),
                        offset = u2.Size.Size_150,
                        borderWidth = u2.Stroke.Thicker,
                    }
                end,
                {a1.radius, u2.Size.Size_150, u2.Stroke.Thicker}
            ),
            cornerRadius = UDim.new(0, a1.radius),
            Size = UDim2.fromOffset(a1.size, a1.size),
            LayoutOrder = a1.LayoutOrder,
            testId = a1.testId,
        },
        {
            Divider = if not a1.hasDivider then
                nil
            else
                React.createElement(
                    View,
                    {
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.fromScale(0, 0.5),
                        Size = UDim2.new(0, u2.Stroke.Standard, 1, 0),
                        backgroundStyle = u2.Color.Stroke.Default,
                        testId = ("%*--divider"):format(a1.testId),
                    }
                ),
            Icon = React.createElement(
                Icon,
                {
                    name = a1.icon,
                    size = a1.iconSize,
                    style = mapBindable(
                        a1.isDisabled,
                        function(a1) -- Line: 110; upvalues: u2 (val), blendTransparencies (upval), Constants (upval)
                            local v1 = {Color3 = u2.Color.ActionUtility.Foreground.Color3}
                            local Transparency = if not a1 then
                                u2.Color.ActionUtility.Foreground.Transparency
                            else
                                blendTransparencies(u2.Color.ActionUtility.Foreground.Transparency, Constants.DISABLED_TRANSPARENCY)
                            v1.Transparency = Transparency

                            return v1
                        end
                    ),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    testId = ("%*--icon"):format(a1.testId),
                }
            ),
        }
    )
end

local function IncrementControls(a1)
    -- Line: 128
    -- upvalues: useTokens (val), useNumberInputVariants (val), React (val), View (val), IncrementButton (val)
    -- upvalues: BuilderIcons (val)
    -- types: a1: table
    local controls = useNumberInputVariants(useTokens(), a1.size).controls
    return React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = controls.tag,
            Size = UDim2.fromOffset(controls.width, controls.buttonSize),
            testId = ("%*--increment-buttons"):format(a1.testId),
        },
        {
            ControlDecrement = React.createElement(
                IncrementButton,
                {
                    LayoutOrder = 1,
                    icon = BuilderIcons.Icon.MinusSmall,
                    iconSize = controls.iconSize,
                    isDisabled = a1.decrement.isDisabled,
                    onActivated = a1.decrement.onClick,
                    radius = controls.radius,
                    size = controls.buttonSize,
                    testId = ("%*--decrement"):format(a1.testId),
                }
            ),
            ControlIncrement = React.createElement(
                IncrementButton,
                {
                    LayoutOrder = 2,
                    icon = BuilderIcons.Icon.PlusSmall,
                    iconSize = controls.iconSize,
                    hasDivider = a1.hasDivider,
                    isDisabled = a1.increment.isDisabled,
                    onActivated = a1.increment.onClick,
                    radius = controls.radius,
                    size = controls.buttonSize,
                    testId = ("%*--increment"):format(a1.testId),
                }
            ),
        }
    )
end

return function(a1) -- Line: 163; upvalues: React (val), IncrementControls (val); types: a1: table
    return React.createElement(IncrementControls, a1)
end