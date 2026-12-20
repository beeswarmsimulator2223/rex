-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Cursor.withCursor
-- Decompile time: 0.93 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local CursorContext = require(script.Parent.CursorContext)

return function(a1) -- Line: 8; upvalues: React (val), CursorContext (val)
    return React.createElement(
        CursorContext.Consumer,
        {render = a1}
    )
end