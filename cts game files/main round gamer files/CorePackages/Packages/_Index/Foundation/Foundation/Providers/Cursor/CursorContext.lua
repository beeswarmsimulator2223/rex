-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Cursor.CursorContext
-- Decompile time: 0.69 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Logger = require(Foundation.Utility.Logger)
local React = require(Parent.React)

require(Foundation.Enums.CursorType)
require(Foundation.Components.Types)

return (React.createContext({
    refCache = {},
    setMountedCursors = function(a1) -- Line: 12; upvalues: Logger (val); types: a1: function
        Logger:warning("No Cursor Provider found")
    end,
    getCursor = function(a1) -- Line: 15; upvalues: Logger (val)
        Logger:warning("No Cursor Provider found")
    end,
}))