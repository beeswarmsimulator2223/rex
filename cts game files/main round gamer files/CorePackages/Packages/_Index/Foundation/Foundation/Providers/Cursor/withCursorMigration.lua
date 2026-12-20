-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Cursor.withCursorMigration
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local CursorContext = require(script.Parent.CursorContext)

return function(a1) -- Line: 8; upvalues: React (val), CursorContext (val)
    return React.createElement(
        CursorContext.Consumer,
        {
            render = function(a1_2) -- Line: 10; upvalues: a1 (val)
                return a1(a1_2.getCursor)
            end,
        }
    )
end