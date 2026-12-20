-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.StyleSheetContext
-- Decompile time: 1.13 ms

local Parent = script:FindFirstAncestor("Foundation").Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local None = Dash.None
local u15 = React.createContext(None)

return {
    Provider = u15.Provider,
    useStyleSheet = function() -- Line: 11; upvalues: React (val), u15 (val), None (val)
        local v1 = React.useContext(u15)

        if v1 == None then
            return nil
        end

        return v1
    end,
}