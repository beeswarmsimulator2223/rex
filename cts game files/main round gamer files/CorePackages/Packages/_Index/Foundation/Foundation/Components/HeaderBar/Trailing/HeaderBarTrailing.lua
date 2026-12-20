-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.HeaderBar.Trailing.HeaderBarTrailing
-- Decompile time: 2.96 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local Flags = require(Foundation.Utility.Flags)
local HeaderBarContext = require(Foundation.Components.HeaderBar.HeaderBarContext)
local HeaderBarSlot = require(Foundation.Enums.HeaderBarSlot)
local View = require(Foundation.Components.View)
local constants = require(Foundation.Components.HeaderBar.constants)
local useHeaderBarContext = require(Foundation.Components.HeaderBar.useHeaderBarContext)

return function(a1)
    -- Line: 18
    -- upvalues: useHeaderBarContext (val), Flags (val), React (val), HeaderBarSlot (val), HeaderBarContext (val)
    -- upvalues: View (val), constants (val)
    -- types: a1: table
    local v1 = useHeaderBarContext()

    if not Flags.FoundationHeaderBarSlotSizing then
        return React.createElement(
            HeaderBarContext.Provider,
            {testId = v1.testId, slot = HeaderBarSlot.Trailing},
            React.createElement(
                View,
                {
                    tag = "row align-x-right align-y-center shrink gap-small size-full",
                    LayoutOrder = constants.TRAILING_LAYOUT_ORDER,
                    testId = ("%*--trailing"):format(v1.testId),
                },
                a1.children
            )
        )
    end

    local onSideWidthChanged = v1.onSideWidthChanged
    local v2 = {onSideWidthChanged}

    React.useLayoutEffect(
        function() -- Line: 24; upvalues: onSideWidthChanged (val), HeaderBarSlot (upval)
            return function() -- Line: 25; upvalues: onSideWidthChanged (upval), HeaderBarSlot (upval)
                if onSideWidthChanged then
                    onSideWidthChanged(HeaderBarSlot.Trailing, 0)
                end
            end
        end,
        v2
    )

    return React.createElement(
        HeaderBarContext.Provider,
        {
            testId = v1.testId,
            slot = HeaderBarSlot.Trailing,
            leadingWidth = v1.leadingWidth,
            trailingWidth = v1.trailingWidth,
            onSideWidthChanged = onSideWidthChanged,
        },
        React.createElement(
            View,
            {
                tag = "row align-x-right align-y-center size-full",
                ZIndex = 2,
                LayoutOrder = constants.TRAILING_LAYOUT_ORDER,
                testId = ("%*--trailing"):format(v1.testId),
            },
            {
                Content = React.createElement(
                    View,
                    {
                        tag = "row align-y-center gap-small size-0-full auto-x",
                        LayoutOrder = 1,
                        onAbsoluteSizeChanged = function(a1)
                            -- Line: 50
                            -- upvalues: onSideWidthChanged (val), HeaderBarSlot (upval)
                            -- types: a1: userdata
                            if onSideWidthChanged then
                                onSideWidthChanged(HeaderBarSlot.Trailing, a1.AbsoluteSize.X)
                            end
                        end,
                        testId = ("%*--trailing--content"):format(v1.testId),
                    },
                    a1.children
                ),
            }
        )
    )
end