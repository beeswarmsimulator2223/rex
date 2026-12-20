-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.HeaderBar.Actions.HeaderBarActions
-- Decompile time: 2.79 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.BuilderIcons)

local React = require(Parent.React)
local HeaderBarSlot = require(Foundation.Enums.HeaderBarSlot)
local IconButton = require(Foundation.Components.IconButton)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local constants = require(Foundation.Components.HeaderBar.constants)
local useHeaderBarContext = require(Foundation.Components.HeaderBar.useHeaderBarContext)
local useTokens = require(Foundation.Providers.Style.useTokens)

return React.memo(function(a1)
    -- Line: 34
    -- upvalues: useHeaderBarContext (val), useTokens (val), React (val), HeaderBarSlot (val), constants (val)
    -- upvalues: IconButton (val), View (val)
    -- types: a1: table
    local v1
    local u2 = useHeaderBarContext()
    local u4 = useTokens()
    local useMemo = React.useMemo
    local v2 = {u2.slot, u4.Size.Size_200}
    local v3, v4 = useMemo(
        function() -- Line: 38; upvalues: u2 (val), HeaderBarSlot (upval), constants (upval), u4 (val)
            if u2.slot == HeaderBarSlot.Leading then
                return constants.LEADING_ACTIONS_LAYOUT_ORDER,
                    {left = UDim.new(0, -u4.Size.Size_200)}
            end

            if u2.slot == HeaderBarSlot.Trailing then
                return constants.TRAILING_ACTIONS_LAYOUT_ORDER,
                    {right = UDim.new(0, -u4.Size.Size_200)}
            end

            return nil, nil
        end,
        v2
    )
    v2 = {}

    for i, j in a1.actions do
        v1 = tostring(j.id)
        v2[v1] = (React.createElement(
            IconButton,
            {
                icon = j.icon,
                onActivated = j.onActivated,
                LayoutOrder = i,
                testId = ("%*--actions--%*"):format(u2.testId, j.id),
            }
        ))
    end

    return React.createElement(
        View,
        {
            tag = "row align-y-center shrink gap-small auto-xy",
            padding = v4,
            LayoutOrder = v3,
            testId = ("%*--actions"):format(u2.testId),
        },
        v2
    )
end)