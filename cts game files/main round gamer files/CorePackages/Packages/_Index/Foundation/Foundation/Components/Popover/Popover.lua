-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Popover.Popover
-- Decompile time: 2.14 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local withDefaults = require(Foundation.Utility.withDefaults)
local PopoverContext = require(script.Parent.PopoverContext)

require(Foundation.Utility.Plugin.StudioUri)
require(Foundation.Components.Types)

local u27 = {testId = "--foundation-popover"}

return function(a1)
    -- Line: 26
    -- upvalues: withDefaults (val), u27 (val), React (val), PopoverContext (val)
    -- types: a1: table
    local u4 = withDefaults(a1, u27)
    local u8, u9 = React.useState(nil)
    local u13, u14 = React.useState(nil)

    return React.createElement(
        PopoverContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 31; upvalues: u8 (val), u9 (val), u13 (val), u14 (val), u4 (val)
                    return {
                        anchor = u8,
                        setAnchor = u9,
                        anchorUri = u13,
                        setAnchorUri = u14,
                        isOpen = u4.isOpen,
                        testId = u4.testId,
                    }
                end,
                {u8, u13, u4.isOpen, u4.testId}
            ),
        },
        u4.children
    )
end