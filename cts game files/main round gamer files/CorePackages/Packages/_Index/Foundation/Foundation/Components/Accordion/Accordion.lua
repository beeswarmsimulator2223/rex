-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Accordion.Accordion
-- Decompile time: 2.46 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local AccordionContext = require(script.Parent.AccordionContext)

require(script.Parent.useAccordion)

local u43 = {
    isContained = false,
    testId = "--foundation-accordion",
    chevronPosition = (require(Foundation.Enums.InputPlacement)).End,
    size = (require(Foundation.Enums.InputSize)).Medium,
}
u43.width = UDim.new(1, 0)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 44
        -- upvalues: withDefaults (val), u43 (val), React (val), View (val), withCommonProps (val)
        -- upvalues: AccordionContext (val)
        local u5 = withDefaults(a1, u43)
        return React.createElement(
            View,
            withCommonProps(
                u5,
                {
                    tag = "col flex-y-evenly auto-y",
                    Size = UDim2.new(u5.width, UDim.new(0, 0)),
                    ref = a2,
                }
            ),
            {
                AccordionContext = React.createElement(
                    AccordionContext.Provider,
                    {
                        value = React.useMemo(
                            function() -- Line: 48; upvalues: u5 (val)
                                return {
                                    onAccordionItemActivated = u5.onActivated,
                                    itemSize = u5.size,
                                    isContained = u5.isContained,
                                    chevronPosition = u5.chevronPosition,
                                    testId = u5.testId,
                                }
                            end,
                            {
                                u5.onActivated,
                                u5.size,
                                u5.isContained,
                                u5.chevronPosition,
                                u5.testId,
                            }
                        ),
                    },
                    u5.children
                ),
            }
        )
    end)
)