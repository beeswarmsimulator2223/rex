-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.InternalSlider.SliderKnob
-- Decompile time: 2.83 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Knob = require(Foundation.Components.Knob)

require(Foundation.Components.Types)

local blendTransparencies = require(Foundation.Utility.blendTransparencies)
local ColorNamespace = require(Foundation.Enums.ColorNamespace)

require(Foundation.Enums.InputSize)

local PresentationContext = require(Foundation.Providers.Style.PresentationContext)
require(script.Parent.useSliderVariants)

local u39 = {colorNamespace = ColorNamespace.Inverse}

return function(a1)
    -- Line: 32
    -- upvalues: React (val), blendTransparencies (val), PresentationContext (val), u39 (val), Knob (val)
    -- types: a1: table
    return React.createElement(
        PresentationContext.Provider,
        {value = u39},
        {
            Knob = React.createElement(
                Knob,
                {
                    size = a1.size,
                    style = React.useMemo(
                        function() -- Line: 33; upvalues: a1 (val)
                            if not a1.isVisible then
                                return {Transparency = 1, Color3 = a1.variant.style.Color3}
                            end

                            if a1.isDragging then
                                return a1.variant.dragStyle
                            end

                            return a1.variant.style
                        end,
                        {
                            a1.variant.style,
                            a1.variant.dragStyle,
                            a1.isVisible,
                            a1.isDragging,
                        }
                    ),
                    stroke = React.useMemo(
                        function() -- Line: 40; upvalues: a1 (val), blendTransparencies (upval)
                            if not a1.variant.stroke then
                                return nil
                            end

                            return {
                                Color = a1.variant.stroke.Color,
                                Thickness = a1.variant.stroke.Thickness,
                                Transparency = blendTransparencies(if typeof(a1.variant.stroke.Transparency) ~= "number" then nil else a1.variant.stroke.Transparency, if not a1.isVisible then 1 else 0),
                            }
                        end,
                        {a1.variant.stroke, a1.isVisible}
                    ),
                    hasShadow = a1.variant.hasShadow,
                    testId = a1.testId,
                }
            ),
        }
    )
end