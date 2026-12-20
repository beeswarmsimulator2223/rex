-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.Footer
-- Decompile time: 1.79 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Divider = Foundation.Divider
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local SessionActionButtons = require(InExperienceSideSheet.Components.SessionActionButtons)

return React.memo(function(a1)
    -- Line: 17
    -- upvalues: useTokens (val), React (val), View (val), Divider (val), SessionActionButtons (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        View,
        {
            tag = "col gap-xlarge size-full-0 auto-y padding-x-xlarge padding-bottom-xlarge",
            LayoutOrder = a1.layoutOrder,
        },
        {
            FooterDivider = React.createElement(
                View,
                {
                    testId = "side-sheet-footer-divider",
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, v1.Stroke.Standard),
                },
                {
                    DividerBleed = React.createElement(
                        View,
                        {
                            testId = "side-sheet-footer-divider-bleed",
                            Position = UDim2.fromOffset(-v1.Padding.XLarge, 0),
                            Size = UDim2.new(1, v1.Padding.XLarge * 2, 1, 0),
                        },
                        {Divider = React.createElement(Divider)}
                    ),
                }
            ),
            SessionActionButtons = React.createElement(
                SessionActionButtons,
                {layoutOrder = 2}
            ),
        }
    )
end)