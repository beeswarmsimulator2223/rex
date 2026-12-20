-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.Collections.SduiRevealRowsButtonWithDivider
-- Decompile time: 1.85 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local getSduiComponentWrapper = (require(Parent.SduiCoreSystem)).getSduiComponentWrapper

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: React (val), getSduiComponentWrapper (val), Foundation (val)
    -- types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center gap-xsmall size-full-0 auto-y",
            LayoutOrder = a1.layoutOrder,
            ZIndex = a1.zIndex,
        },
        {
            LeadingLine = React.createElement(
                Foundation.View,
                {tag = "grow", LayoutOrder = 1},
                {Divider = React.createElement(Foundation.Divider)}
            ),
            ButtonOutline = React.createElement(
                Foundation.View,
                {tag = "auto-xy stroke-default radius-circle", LayoutOrder = 2},
                {
                    Cta = React.createElement(
                        getSduiComponentWrapper(a1.ctaComponent),
                        {
                            debugName = "SduiRevealRowsButtonWithDivider.CtaComponent",
                            componentConfig = a1.ctaComponent,
                            sduiContext = a1.sduiContext,
                            extraLocalProps = {onActivated = a1.onActivated},
                        }
                    ),
                }
            ),
            TrailingLine = React.createElement(
                Foundation.View,
                {tag = "grow", LayoutOrder = 3},
                {Divider = React.createElement(Foundation.Divider)}
            ),
        }
    )
end)