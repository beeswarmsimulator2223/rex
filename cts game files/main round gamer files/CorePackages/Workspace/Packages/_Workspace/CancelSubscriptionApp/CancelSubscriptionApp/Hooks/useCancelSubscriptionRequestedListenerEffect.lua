-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.Hooks.useCancelSubscriptionRequestedListenerEffect
-- Decompile time: 2.89 ms

local MarketplaceService = game:GetService("MarketplaceService")
local CancelSubscriptionApp = script:FindFirstAncestor("CancelSubscriptionApp")
local Parent = CancelSubscriptionApp.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local InitiateCancelUserSubscriptionFlow = require(CancelSubscriptionApp.Store.Thunks.InitiateCancelUserSubscriptionFlow)
local useNetwork = require(Parent.EconomyCommonCoreScriptHooks).useNetwork
local CancelUserSubscriptionAsyncPromptStateEnum = require(CancelSubscriptionApp.Enums.CancelUserSubscriptionAsyncPromptStateEnum)

return function(a1)
    -- Line: 11
    -- upvalues: useDispatch (val), useNetwork (val), React (val), MarketplaceService (val)
    -- upvalues: CancelUserSubscriptionAsyncPromptStateEnum (val), InitiateCancelUserSubscriptionFlow (val)
    local u2 = useDispatch()
    local u4 = useNetwork()
    local v1 = {u2, u4, a1}

    React.useEffect(
        function()
            -- Line: 14
            -- upvalues: u2 (val), u4 (val), MarketplaceService (upval), a1 (val)
            -- upvalues: CancelUserSubscriptionAsyncPromptStateEnum (upval), InitiateCancelUserSubscriptionFlow (upval)
            local u9 = nil

            if u2 and u4 then
                u9 = MarketplaceService.PromptCancelSubscriptionRequested:Connect(function(a1_2)
                    -- Line: 18
                    -- upvalues: a1 (upval), CancelUserSubscriptionAsyncPromptStateEnum (upval), u2 (upval)
                    -- upvalues: InitiateCancelUserSubscriptionFlow (upval), u4 (upval)
                    -- types: a1_2: string
                    if a1 == CancelUserSubscriptionAsyncPromptStateEnum.None then
                        u2(InitiateCancelUserSubscriptionFlow(u4, a1_2))
                    end
                end)
            end

            return function() -- Line: 25; upvalues: u9 (ref)
                if u9 then
                    u9:Disconnect()

                    u9 = nil
                end
            end
        end,
        v1
    )
end