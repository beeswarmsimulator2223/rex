-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Features.CancelSubscriptionSuccess.CancelUserSubscriptionSuccessContainer
-- Decompile time: 0.91 ms

local Parent = (script:FindFirstAncestor("CancelSubscriptionApp")).Parent
local React = require(Parent.React)
local CancelUserSubscriptionSuccessPrompt = require(script.Parent.CancelUserSubscriptionSuccessPrompt)
local useCancelUserSubscriptionSuccessPromptProps = require(script.Parent.useCancelUserSubscriptionSuccessPromptProps)

return function()
    -- Line: 8
    -- upvalues: useCancelUserSubscriptionSuccessPromptProps (val), React (val)
    -- upvalues: CancelUserSubscriptionSuccessPrompt (val)
    return React.createElement(CancelUserSubscriptionSuccessPrompt, (useCancelUserSubscriptionSuccessPromptProps()))
end