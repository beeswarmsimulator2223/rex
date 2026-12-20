-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.SlideTransitionContext
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local React = require(Parent.React)
local u14 = React.createContext((React.createBinding(false)))

return {
    Provider = u14.Provider,
    useIsSlideAnimating = function() -- Line: 13; upvalues: React (val), u14 (val)
        return React.useContext(u14)
    end,
}