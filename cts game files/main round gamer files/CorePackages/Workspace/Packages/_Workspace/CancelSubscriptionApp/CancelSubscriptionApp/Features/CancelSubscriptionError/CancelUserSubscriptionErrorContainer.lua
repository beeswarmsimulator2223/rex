-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Features.CancelSubscriptionError.CancelUserSubscriptionErrorContainer
-- Decompile time: 1.15 ms

local Parent = (script:FindFirstAncestor("CancelSubscriptionApp")).Parent
local React = require(Parent.React)
local CancelUserSubscriptionErrorPrompt = require(script.Parent.CancelUserSubscriptionErrorPrompt)
local useCancelUserSubscriptionErrorPromptProps = require(script.Parent.useCancelUserSubscriptionErrorPromptProps)

return function()
    -- Line: 8
    -- upvalues: useCancelUserSubscriptionErrorPromptProps (val), React (val), CancelUserSubscriptionErrorPrompt (val)
    return React.createElement(CancelUserSubscriptionErrorPrompt, (useCancelUserSubscriptionErrorPromptProps()))
end