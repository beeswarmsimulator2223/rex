-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.SwipeableToast.SwipeableToastContainer
-- Decompile time: 1.80 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local SwipeableToastView = require(script.Parent.SwipeableToastView)
local useSwipeableToastViewModel = require(script.Parent.useSwipeableToastViewModel)

return function(a1) -- Line: 10; upvalues: useSwipeableToastViewModel (val), React (val), SwipeableToastView (val)
    return React.createElement(SwipeableToastView, (useSwipeableToastViewModel(a1)))
end