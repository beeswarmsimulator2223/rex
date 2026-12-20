-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Features.CancelSubscriptionRequest.CancelUserSubscriptionRequestContainer
-- Decompile time: 0.93 ms

local Parent = (script:FindFirstAncestor("CancelSubscriptionApp")).Parent
local React = require(Parent.React)
local CancelUserSubscriptionRequestPrompt = require(script.Parent.CancelUserSubscriptionRequestPrompt)
local useCancelUserSubscriptionRequestPromptProps = require(script.Parent.useCancelUserSubscriptionRequestPromptProps)

return function()
    -- Line: 8
    -- upvalues: useCancelUserSubscriptionRequestPromptProps (val), React (val)
    -- upvalues: CancelUserSubscriptionRequestPrompt (val)
    return React.createElement(CancelUserSubscriptionRequestPrompt, (useCancelUserSubscriptionRequestPromptProps()))
end