-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.NativePurchaseFinishedConnector
-- Decompile time: 9.87 ms

local MarketplaceService = game:GetService("MarketplaceService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Roact = (require(Parent.PurchasePromptDeps)).Roact
local retryAfterUpsell = require(PurchasePrompt.Thunks.retryAfterUpsell)
local connectToStore = require(PurchasePrompt.connectToStore)
local handleNativePurchaseFailureOrCancel = require(PurchasePrompt.Thunks.handleNativePurchaseFailureOrCancel)
local ExternalEventConnection = require(script.Parent.ExternalEventConnection)
local FFlagLuaAppEnableNativePurchaseFinishedV2Signals = (require(PurchasePrompt.Parent.SharedFlags)).FFlagLuaAppEnableNativePurchaseFinishedV2Signals

return (connectToStore(
    nil,
    function(a1) -- Line: 72; upvalues: retryAfterUpsell (val), handleNativePurchaseFailureOrCancel (val)
        return {
            nativePurchaseFinished = function(a1_2, a2, a3, a4)
                -- Line: 74
                -- upvalues: a1 (val), retryAfterUpsell (upval), handleNativePurchaseFailureOrCancel (upval)
                if a3 then
                    a1(retryAfterUpsell())
                    return
                end

                a1(handleNativePurchaseFailureOrCancel())
            end,
            nativePurchaseFinishedWithLocalPlayer = function(a1_2, a2, a3)
                -- Line: 81
                -- upvalues: a1 (val), retryAfterUpsell (upval), handleNativePurchaseFailureOrCancel (upval)
                if a2 then
                    a1(retryAfterUpsell())
                    return
                end

                a1(handleNativePurchaseFailureOrCancel())
            end,
        }
    end
)(function(a1)
    -- Line: 24
    -- upvalues: Roact (val), ExternalEventConnection (val), MarketplaceService (val)
    -- upvalues: FFlagLuaAppEnableNativePurchaseFinishedV2Signals (val)
    local nativePurchaseFinished = a1.nativePurchaseFinished
    local nativePurchaseFinishedWithLocalPlayer = a1.nativePurchaseFinishedWithLocalPlayer

    if not game:GetEngineFeature("NativePurchaseWithLocalPlayer") then
        if FFlagLuaAppEnableNativePurchaseFinishedV2Signals then
            return Roact.createFragment({
                NativePurchase = Roact.createElement(
                    ExternalEventConnection,
                    {
                        event = MarketplaceService.NativePurchaseFinished,
                        callback = nativePurchaseFinished,
                    }
                ),
                NativePurchaseV2 = Roact.createElement(
                    ExternalEventConnection,
                    {
                        event = MarketplaceService.NativePurchaseFinishedV2,
                        callback = nativePurchaseFinished,
                    }
                ),
            })
        end

        return Roact.createElement(
            ExternalEventConnection,
            {
                event = MarketplaceService.NativePurchaseFinished,
                callback = nativePurchaseFinished,
            }
        )
    end

    return Roact.createFragment({
        NativePurchase = Roact.createElement(
            ExternalEventConnection,
            {
                event = MarketplaceService.NativePurchaseFinished,
                callback = nativePurchaseFinished,
            }
        ),
        NativePurchaseWithLocalPlayer = Roact.createElement(
            ExternalEventConnection,
            {
                event = MarketplaceService.NativePurchaseFinishedWithLocalPlayer,
                callback = nativePurchaseFinishedWithLocalPlayer,
            }
        ),
        NativePurchaseV2 = if not FFlagLuaAppEnableNativePurchaseFinishedV2Signals then
            nil
        else
            Roact.createElement(
                ExternalEventConnection,
                {
                    event = MarketplaceService.NativePurchaseFinishedV2,
                    callback = nativePurchaseFinished,
                }
            ),
        NativePurchaseWithLocalPlayerV2 = if not FFlagLuaAppEnableNativePurchaseFinishedV2Signals then
            nil
        else
            Roact.createElement(
                ExternalEventConnection,
                {
                    event = MarketplaceService.NativePurchaseFinishedWithLocalPlayerV2,
                    callback = nativePurchaseFinishedWithLocalPlayer,
                }
            ),
    })
end))