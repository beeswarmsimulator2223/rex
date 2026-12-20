-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.PresentationContext
-- Decompile time: 0.98 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local ColorNamespace = require(Foundation.Enums.ColorNamespace)
local React = require(Parent.React)
local u16 = React.createContext({isIconSize = false, colorNamespace = ColorNamespace.Color})

return {
    Provider = u16.Provider,
    usePresentationContext = function() -- Line: 19; upvalues: React (val), u16 (val)
        return React.useContext(u16)
    end,
}