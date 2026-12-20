-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.HeaderBar.HeaderBarContext
-- Decompile time: 1.05 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)

require(Foundation.Enums.HeaderBarSlot)

local u15 = React.createContext({testId = ""})

return {
    Context = u15,
    Provider = function(a1) -- Line: 31; upvalues: React (val), u15 (val); types: a1: table
        return React.createElement(
            u15.Provider,
            {
                value = React.useMemo(
                    function() -- Line: 33; upvalues: a1 (val)
                        return {
                            testId = a1.testId,
                            slot = a1.slot,
                            leadingWidth = a1.leadingWidth,
                            trailingWidth = a1.trailingWidth,
                            onSideWidthChanged = a1.onSideWidthChanged,
                        }
                    end,
                    {
                        a1.testId,
                        a1.slot,
                        a1.leadingWidth,
                        a1.trailingWidth,
                        a1.onSideWidthChanged,
                    }
                ),
            },
            a1.children
        )
    end,
}