-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Localization.Localization.LocalizationProvider
-- Decompile time: 1.09 ms

local Parent = (script:FindFirstAncestor("Localization")).Parent
local React = require(Parent.React)
local LocalizationRoactContext = require(script.Parent.LocalizationRoactContext)

return function(a1) -- Line: 7; upvalues: React (val), LocalizationRoactContext (val)
    return React.createElement(
        LocalizationRoactContext.Provider,
        {value = a1.localization},
        a1.children
    )
end