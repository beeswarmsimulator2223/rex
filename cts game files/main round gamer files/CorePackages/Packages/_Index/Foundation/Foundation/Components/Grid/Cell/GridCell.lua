-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Grid.Cell.GridCell
-- Decompile time: 1.45 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local getGridSizeTag = require(Foundation.Utility.getGridSizeTag)
local withDefaults = require(Foundation.Utility.withDefaults)
local u28 = {size = 1, testId = "--foundation-grid--cell"}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 27
        -- upvalues: withDefaults (val), u28 (val), Dash (val), React (val), getGridSizeTag (val), View (val)
        local u5 = withDefaults(a1, u28)
        return React.createElement(
            View,
            Dash.assign(
                Dash.omit(
                    u5,
                    {"size"}
                ),
                {
                    tag = table.concat(
                        {
                            React.useMemo(
                                function() -- Line: 31; upvalues: getGridSizeTag (upval), u5 (val)
                                    return getGridSizeTag(u5.size)
                                end,
                                {u5.size}
                            ),
                            u5.tag,
                        },
                        " "
                    ),
                    ref = a2,
                }
            ),
            u5.children
        )
    end)
)