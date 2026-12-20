-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Features.CancelSubscriptionError.useCancelUserSubscriptionErrorPromptProps
-- Decompile time: 2.37 ms

local MarketplaceService = game:GetService("MarketplaceService")
local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local Parent = CancelSubscriptionApp.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local CancelSubscriptionEnded = require(CancelSubscriptionApp.Store.Actions.CancelSubscriptionEnded)
local selectErrorState = require(CancelSubscriptionApp.Store.Selectors.selectErrorState)
local ErrorStateEnum = require(CancelSubscriptionApp.Enums.ErrorStateEnum)
local selectSubscriptionId = require(CancelSubscriptionApp.Store.Selectors.selectSubscriptionId)

require(script.Parent.CancelUserSubscriptionErrorPrompt)

return function()
    -- Line: 15
    -- upvalues: useSelector (val), selectErrorState (val), useDispatch (val), selectSubscriptionId (val), React (val)
    -- upvalues: ErrorStateEnum (val), MarketplaceService (val), CancelSubscriptionEnded (val)
    local u2 = useSelector(selectErrorState)
    local u4 = useDispatch()
    local u8 = useSelector(selectSubscriptionId) or ""
    local v1 = {u2, u4}

    return {
        onDismiss = React.useCallback(
            function()
                -- Line: 20
                -- upvalues: u2 (val), ErrorStateEnum (upval), MarketplaceService (upval), u8 (val), u4 (val)
                -- upvalues: CancelSubscriptionEnded (upval)
                if u2 == ErrorStateEnum.Expiring then
                    MarketplaceService:SignalUserSubscriptionStatusChanged(u8)
                end

                u4(CancelSubscriptionEnded())
            end,
            v1
        ),
        errorState = u2,
    }
end