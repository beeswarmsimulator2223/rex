-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Features.CancelSubscriptionRequest.useCancelUserSubscriptionRequestPromptProps
-- Decompile time: 3.93 ms

local MarketplaceService = game:GetService("MarketplaceService")
local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local Parent = CancelSubscriptionApp.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local CancelSubscriptionEnded = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionEnded)
local CancelSubscriptionSucceeded = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionSucceeded)
local CancelSubscriptionFailed = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionFailed)
local CancelSubscriptionRequested = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionRequested)
local ErrorStateEnum = require(CancelSubscriptionApp.Enums.ErrorStateEnum)

require(CancelSubscriptionApp.Store.Types)

local selectExpirationDate = require(CancelSubscriptionApp.Store.Selectors.selectExpirationDate)
local selectSubscriptionId = require(CancelSubscriptionApp.Store.Selectors.selectSubscriptionId)

require(script.Parent.CancelUserSubscriptionRequestPrompt)

return function()
    -- Line: 23
    -- upvalues: useSelector (val), selectExpirationDate (val), selectSubscriptionId (val), useDispatch (val)
    -- upvalues: React (val), CancelSubscriptionEnded (val), CancelSubscriptionRequested (val), MarketplaceService (val)
    -- upvalues: CancelSubscriptionSucceeded (val), CancelSubscriptionFailed (val), ErrorStateEnum (val)
    local v1 = useSelector(selectExpirationDate) or ""
    local u7 = useSelector(selectSubscriptionId) or ""
    local u9 = useDispatch()
    local v2 = {u9}
    local v3 = {u9}

    return {
        onCancel = React.useCallback(
            function() -- Line: 28; upvalues: u9 (val), CancelSubscriptionEnded (upval)
                u9(CancelSubscriptionEnded())
            end,
            v2
        ),
        onConfirm = React.useCallback(
            function()
                -- Line: 32
                -- upvalues: u9 (val), CancelSubscriptionRequested (upval), MarketplaceService (upval), u7 (val)
                -- upvalues: CancelSubscriptionSucceeded (upval), CancelSubscriptionFailed (upval)
                -- upvalues: ErrorStateEnum (upval)
                u9(CancelSubscriptionRequested())

                if (pcall(function() -- Line: 34; upvalues: MarketplaceService (upval), u7 (upval)
                    return MarketplaceService:PerformCancelSubscription(u7)
                end)) then
                    u9(CancelSubscriptionSucceeded(u7))
                    return
                end

                u9(CancelSubscriptionFailed(ErrorStateEnum.ErrorCancelling, u7))
            end,
            v3
        ),
        expirationDate = v1,
        subscriptionId = u7,
    }
end