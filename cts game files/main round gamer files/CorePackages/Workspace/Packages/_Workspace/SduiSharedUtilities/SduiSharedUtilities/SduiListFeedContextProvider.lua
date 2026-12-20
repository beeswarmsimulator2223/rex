-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiListFeedContextProvider
-- Decompile time: 0.96 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local AppPageShell = require(Parent.AppPageShell)
local SduiFeedContext = require(SduiSharedUtilities.SduiFeedContext)

return function(a1) -- Line: 14; upvalues: React (val), AppPageShell (val), SduiFeedContext (val); types: a1: table
    return React.createElement(
        SduiFeedContext.Provider,
        {value = React.useContext(AppPageShell.PageContext)},
        a1.children
    )
end