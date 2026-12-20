-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Features.CancelSubscriptionSuccess.useCancelUserSubscriptionSuccessPromptProps
-- Decompile time: 2.03 ms

local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local Parent = CancelSubscriptionApp.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local MarketplaceService = game:GetService("MarketplaceService")
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local selectSubscriptionId = require(CancelSubscriptionApp.Store.Selectors.selectSubscriptionId)
local CancelSubscriptionEnded = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionEnded)

require(CancelSubscriptionApp.Store.Types)
require(script.Parent.CancelUserSubscriptionSuccessPrompt)

return function()
    -- Line: 19
    -- upvalues: useDispatch (val), useSelector (val), selectSubscriptionId (val), React (val), MarketplaceService (val)
    -- upvalues: CancelSubscriptionEnded (val)
    local u1 = useDispatch()
    local u5 = useSelector(selectSubscriptionId) or ""
    local v1 = {u1}

    return {
        onDismissed = React.useCallback(
            function()
                -- Line: 23
                -- upvalues: MarketplaceService (upval), u5 (val), u1 (val), CancelSubscriptionEnded (upval)
                MarketplaceService:SignalUserSubscriptionStatusChanged(u5)
                u1(CancelSubscriptionEnded())
            end,
            v1
        ),
    }
end