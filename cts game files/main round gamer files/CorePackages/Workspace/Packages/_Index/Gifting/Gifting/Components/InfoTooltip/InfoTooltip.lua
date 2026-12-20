-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.InfoTooltip.InfoTooltip
-- Decompile time: 2.58 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Coachmark = Foundation.Coachmark
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

return React.memo(function(a1)
    -- Line: 27
    -- upvalues: React (val), View (val), Text (val), IconButton (val), IconName (val), InputSize (val), Coachmark (val)
    -- upvalues: PopoverSide (val), PopoverAlign (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local v2 = React.useRef(nil)

    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-none auto-xy padding-y-xxsmall",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Label = React.createElement(
                Text,
                {
                    tag = "auto-xy text-caption-small text-no-wrap content-default",
                    LayoutOrder = 1,
                    Text = a1.text,
                    testId = ("%*-note"):format(a1.testId),
                }
            ),
            Info = React.createElement(
                IconButton,
                {
                    LayoutOrder = 2,
                    icon = IconName.CircleI,
                    size = InputSize.XSmall,
                    onActivated = React.useCallback(
                        function() -- Line: 35; upvalues: u5 (val)
                            u5(function(a1) -- Line: 36
                                return not a1
                            end)
                        end,
                        {}
                    ),
                    ref = v2,
                    testId = ("%*-info"):format(a1.testId),
                }
            ),
            Tooltip = React.createElement(
                Coachmark,
                {
                    title = a1.tooltipTitle or "",
                    text = a1.tooltipText,
                    isOpen = v1,
                    anchorRef = v2,
                    onPressedOutside = React.useCallback(
                        function() -- Line: 31; upvalues: u5 (val)
                            u5(false)
                        end,
                        {}
                    ),
                    side = PopoverSide.Top,
                    align = PopoverAlign.Center,
                    testId = ("%*-tooltip"):format(a1.testId),
                }
            ),
        }
    )
end)