-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.SignalsNavigationContainer
-- Decompile time: 1.64 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Context = (require(Parent.RoactNavigation)).Context
local useSignalState = (require(Parent.SignalsReact)).useSignalState

require(script.Parent.createSignalsNavigationObject)

return function(a1) -- Line: 15; upvalues: useSignalState (val), React (val), Context (val); types: a1: table
    local v1 = useSignalState(a1.navigation.getNavigation)
    React.useEffect(function() -- Line: 19; upvalues: a1 (val)
        a1.navigation.notifyEvents()
    end)

    return React.createElement(
        Context.Provider,
        {value = v1},
        a1.children
    )
end