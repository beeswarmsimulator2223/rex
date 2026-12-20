-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.CoreUI.PushUpsellPrompt.PushUpsellPromptContainer
-- Decompile time: 0.93 ms

local Parent = (script:FindFirstAncestor("VirtualEvents")).Parent
local React = require(Parent.React)
local PushUpsellPromptView = require(script.Parent.PushUpsellPromptView)
local usePushUpsellPromptViewModel = require(script.Parent.usePushUpsellPromptViewModel)

return function(a1) -- Line: 10; upvalues: usePushUpsellPromptViewModel (val), React (val), PushUpsellPromptView (val)
    return React.createElement(PushUpsellPromptView, (usePushUpsellPromptViewModel(a1)))
end