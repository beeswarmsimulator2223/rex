-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Touch.CCLTouchHelpPage.CCLTouchHelpPageContainer
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("HelpPage")).Parent
local React = require(Parent.React)
local CCLTouchHelpPageView = require(script.Parent.CCLTouchHelpPageView)
local useCCLTouchHelpPageViewModel = require(script.Parent.useCCLTouchHelpPageViewModel)

return function() -- Line: 8; upvalues: useCCLTouchHelpPageViewModel (val), React (val), CCLTouchHelpPageView (val)
    return React.createElement(CCLTouchHelpPageView, (useCCLTouchHelpPageViewModel()))
end