-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.HeaderBar.HeaderBar
-- Decompile time: 3.16 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.Breakpoint)

local Flags = require(Foundation.Utility.Flags)
local HeaderBarContext = require(Foundation.Components.HeaderBar.HeaderBarContext)
local HeaderBarSlot = require(Foundation.Enums.HeaderBarSlot)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local constants = require(Foundation.Components.HeaderBar.constants)
local useViewportBreakpoint = require(Foundation.Providers.Responsive.Hooks.useViewportBreakpoint)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)
local u53 = {hasBackground = true, testId = "--foundation-header-bar"}

return React.memo(function(a1)
    -- Line: 36
    -- upvalues: withDefaults (val), u53 (val), useViewportBreakpoint (val), Flags (val), React (val)
    -- upvalues: HeaderBarSlot (val), View (val), withCommonProps (val), constants (val), HeaderBarContext (val)
    local v1 = withDefaults(a1, u53)
    local v2 = useViewportBreakpoint()

    if not Flags.FoundationHeaderBarSlotSizing then
        return React.createElement(
            View,
            withCommonProps(
                v1,
                {
                    tag = {
                        ["row flex-between gap-small padding-medium"] = true,
                        ["bg-surface-0"] = v1.hasBackground,
                        [(("size-full-%*"):format(constants.SIZE_BY_BREAKPOINT[v2]))] = true,
                    },
                }
            ),
            React.createElement(
                HeaderBarContext.Provider,
                {testId = v1.testId},
                v1.children
            )
        )
    end

    local v3, u13 = React.useState({leading = 0, trailing = 0})

    return React.createElement(
        View,
        withCommonProps(
            v1,
            {
                tag = {
                    ["padding-x-medium"] = true,
                    ["bg-surface-0"] = v1.hasBackground,
                    [(("size-full-%*"):format(constants.SIZE_BY_BREAKPOINT[v2]))] = true,
                },
            }
        ),
        React.createElement(
            HeaderBarContext.Provider,
            {
                testId = v1.testId,
                leadingWidth = v3.leading,
                trailingWidth = v3.trailing,
                onSideWidthChanged = React.useCallback(
                    function(a1, a2) -- Line: 47; upvalues: u13 (val), HeaderBarSlot (upval); types: a2: number
                        u13(function(a1_2)
                            -- Line: 48
                            -- upvalues: a1 (val), HeaderBarSlot (upval), a2 (val)
                            -- types: a1_2: table
                            local leading = if a1 ~= HeaderBarSlot.Leading then
                                a1_2.leading
                            else
                                a2
                            local trailing = if a1 ~= HeaderBarSlot.Trailing then
                                a1_2.trailing
                            else
                                a2

                            if leading == a1_2.leading and trailing == a1_2.trailing then
                                return a1_2
                            end

                            return {leading = leading, trailing = trailing}
                        end)
                    end,
                    {}
                ),
            },
            v1.children
        )
    )
end)