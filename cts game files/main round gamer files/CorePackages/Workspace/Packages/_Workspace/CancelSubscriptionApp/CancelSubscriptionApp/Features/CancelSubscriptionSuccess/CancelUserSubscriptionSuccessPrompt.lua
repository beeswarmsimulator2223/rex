-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Features.CancelSubscriptionSuccess.CancelUserSubscriptionSuccessPrompt
-- Decompile time: 3.28 ms

local Parent = script:FindFirstAncestor("CancelSubscriptionApp").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Toast = UIBlox.App.Dialog.Toast
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local u23 = UIBlox.App.ImageSet.Images["icons/logo/block"]
local u24 = {heading = "CoreScripts.CancelUserSubscriptionPrompt.SuccessPrompt.Heading"}

return function(a1)
    -- Line: 17
    -- upvalues: useLocalization (val), u24 (val), React (val), Toast (val), u23 (val)
    -- types: a1: table
    local v1 = useLocalization(u24)
    local createElement = React.createElement
    local v2 = {duration = 3, layoutOrder = 1, show = true}
    local v3 = {
        swipeUpDismiss = true,
        toastTitle = v1.heading,
        iconImage = u23,
        onAppeared = function() -- Line: 23
        end,
    }
    local onDismissed = a1.onDismissed
        or function() -- Line: 24
        end
    v3.onDismissed = onDismissed
    v2.toastContent = v3
    v2.anchorPoint = Vector2.new(0.5, 0)
    v2.position = UDim2.new(0.5, 0, 0, 20)
    v2.size = UDim2.new(0.5, -24, 0, 0)

    return createElement(Toast, v2)
end