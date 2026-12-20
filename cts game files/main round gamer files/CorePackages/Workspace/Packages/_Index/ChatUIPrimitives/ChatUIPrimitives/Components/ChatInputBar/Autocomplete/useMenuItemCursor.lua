-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.Autocomplete.useMenuItemCursor
-- Decompile time: 0.79 ms

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

return function() -- Line: 10; upvalues: Foundation (val), React (val)
    local u3 = Foundation.Hooks.useTokens()
    return React.useMemo(
        function() -- Line: 12; upvalues: u3 (val)
            return {
                radius = UDim.new(0, u3.Radius.Small),
                offset = u3.Size.Size_200,
                borderWidth = u3.Stroke.Thicker,
            }
        end,
        {u3}
    )
end