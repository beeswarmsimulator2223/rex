-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.Components.MediaPreloadProvider
-- Decompile time: 0.63 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)

require(MomentsCommon.Media.MediaTypes)

local u15 = React.createContext(nil)

return {
    Provider = function(a1) -- Line: 34; upvalues: React (val), u15 (val); types: a1: table
        return React.createElement(
            u15.Provider,
            {value = a1.controllerProvider},
            a1.children
        )
    end,
    Context = u15,
    useMediaControllerProvider = function() -- Line: 40; upvalues: React (val), u15 (val)
        return React.useContext(u15)
    end,
}