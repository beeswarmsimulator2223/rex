-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.MarketplaceServiceEventConnector
-- Decompile time: 20.12 ms

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local Roact = (require(Parent.PurchasePromptDeps)).Roact
local ErrorOccurred = require(PurchasePrompt.Actions.ErrorOccurred)
local PurchaseError = require(PurchasePrompt.Enums.PurchaseError)
local completePurchase = require(PurchasePrompt.Thunks.completePurchase)
local initiatePurchase = require(PurchasePrompt.Thunks.initiatePurchase)
local initiateBundlePurchase = require(PurchasePrompt.Thunks.initiateBundlePurchase)
local initiateSubscriptionPurchase = require(PurchasePrompt.Thunks.initiateSubscriptionPurchase)
local connectToStore = require(PurchasePrompt.connectToStore)
local ExternalEventConnection = require(script.Parent.ExternalEventConnection)
local GetFFlagEnablePromptPurchaseRequestedV2 = require(PurchasePrompt.Flags.GetFFlagEnablePromptPurchaseRequestedV2)
local GetFFlagEnablePromptPurchaseRequestedV2Take2 = require(PurchasePrompt.Flags.GetFFlagEnablePromptPurchaseRequestedV2Take2)
local FFlagEnableUnifiedPurchaseFlowForDevSubs = require(Parent.SharedFlags).FFlagEnableUnifiedPurchaseFlowForDevSubs
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local FFlagEnablePromptRobloxSubscriptionPurchaseBinding = require(PurchasePrompt.Flags.FFlagEnablePromptRobloxSubscriptionPurchaseBinding)
local FFlagLuaAppsEnablePromptVIPServerPurchase = require(PurchasePrompt.Parent.SharedFlags).FFlagLuaAppsEnablePromptVIPServerPurchase
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName

return (connectToStore(
    nil,
    function(a1)
        -- Line: 145
        -- upvalues: Players (val), initiatePurchase (val), ErrorOccurred (val), PurchaseError (val)
        -- upvalues: completePurchase (val), initiateBundlePurchase (val), RobloxSubscriptionPurchaseApp (val)
        -- upvalues: SurfaceName (val), SurfaceContext (val), FFlagEnableUnifiedPurchaseFlowForDevSubs (val)
        -- upvalues: ProductTypeEnum (val), initiateSubscriptionPurchase (val)
        -- upvalues: FFlagEnablePromptRobloxSubscriptionPurchaseBinding (val)
        return {
            onPurchaseRequest = function(a1_2, a2, a3, a4) -- Line: 146; upvalues: Players (upval), a1 (val), initiatePurchase (upval)
                if a1_2 == Players.LocalPlayer then
                    a1(initiatePurchase(a2, Enum.InfoType.Asset, a3, false, "", ""))
                end
            end,
            onPurchaseRequestV2 = function(a1_2, a2, a3, a4, a5, a6)
                -- Line: 152
                -- upvalues: Players (upval), a1 (val), initiatePurchase (upval)
                if a1_2 == Players.LocalPlayer then
                    a1(initiatePurchase(a2, Enum.InfoType.Asset, a3, false, a5, a6))
                end
            end,
            onRobloxPurchaseRequest = function(a1_2, a2) -- Line: 174; upvalues: a1 (val), initiatePurchase (upval)
                a1(initiatePurchase(a1_2, Enum.InfoType.Asset, a2, true))
            end,
            onProductPurchaseRequest = function(a1_2, a2, a3, a4) -- Line: 178; upvalues: Players (upval), a1 (val), initiatePurchase (upval)
                if a1_2 == Players.LocalPlayer then
                    a1(initiatePurchase(a2, Enum.InfoType.Product, a3))
                end
            end,
            onPurchaseGamePassRequest = function(a1_2, a2) -- Line: 184; upvalues: Players (upval), a1 (val), initiatePurchase (upval)
                if a1_2 == Players.LocalPlayer then
                    a1(initiatePurchase(a2, Enum.InfoType.GamePass, false))
                end
            end,
            onServerPurchaseVerification = function(a1_2)
                -- Line: 219
                -- upvalues: a1 (val), ErrorOccurred (upval), PurchaseError (upval), Players (upval)
                -- upvalues: completePurchase (upval)
                if not a1_2 then
                    a1(ErrorOccurred(PurchaseError.UnknownFailure))
                    return
                end

                local playerId = a1_2.playerId

                if playerId ~= nil then
                    playerId = tonumber(a1_2.playerId)
                end

                if playerId == Players.LocalPlayer.UserId then
                    a1(completePurchase())
                end
            end,
            onBundlePurchaseRequest = function(a1_2, a2) -- Line: 233; upvalues: Players (upval), a1 (val), initiateBundlePurchase (upval)
                if a1_2 == Players.LocalPlayer then
                    a1(initiateBundlePurchase(a2))
                end
            end,
            onPremiumPurchaseRequest = function(a1)
                -- Line: 264
                -- upvalues: Players (upval), RobloxSubscriptionPurchaseApp (upval), SurfaceName (upval)
                -- upvalues: SurfaceContext (upval)
                if a1 == Players.LocalPlayer then
                    RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
                        {},
                        nil,
                        nil,
                        SurfaceName.PromptSubscriptionPurchase,
                        SurfaceContext.InGame,
                        {skipWaitingForPurchaseResult = true}
                    )
                end
            end,
            onPromptCollectiblesPurchaseRequest = function(a1_2, a2, a3, a4, a5, a6, a7, a8)
                -- Line: 190
                -- upvalues: Players (upval), a1 (val), initiatePurchase (upval)
                if a1_2 == Players.LocalPlayer then
                    a1(initiatePurchase(a2, Enum.InfoType.Asset, false, true, a7, a8, a3, a4, a5, a6))
                end
            end,
            onSubscriptionPurchaseRequest = function(a1_2)
                -- Line: 279
                -- upvalues: FFlagEnableUnifiedPurchaseFlowForDevSubs (upval), a1 (val), initiatePurchase (upval)
                -- upvalues: ProductTypeEnum (upval), initiateSubscriptionPurchase (upval)
                if FFlagEnableUnifiedPurchaseFlowForDevSubs then
                    a1(initiatePurchase(a1_2, ProductTypeEnum.DeveloperSubscription))
                    return
                end

                a1(initiateSubscriptionPurchase(a1_2))
            end,
            onCollectibleBundlePurchaseRequest = function(a1_2, a2, a3, a4, a5, a6, a7, a8)
                -- Line: 239
                -- upvalues: Players (upval), a1 (val), initiateBundlePurchase (upval)
                if a1_2 == Players.LocalPlayer then
                    a1(initiateBundlePurchase(a2, a7, a8, a3, a4, a5, a6))
                end
            end,
            onRobloxSubscriptionPurchaseRequest = function()
                -- Line: 287
                -- upvalues: FFlagEnablePromptRobloxSubscriptionPurchaseBinding (upval)
                -- upvalues: RobloxSubscriptionPurchaseApp (upval), SurfaceName (upval), SurfaceContext (upval)
                if FFlagEnablePromptRobloxSubscriptionPurchaseBinding then
                    RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
                        {},
                        nil,
                        nil,
                        SurfaceName.PromptSubscriptionPurchase,
                        SurfaceContext.InGame,
                        {skipWaitingForPurchaseResult = true}
                    )
                end
            end,
            onVIPServerPurchaseRequest = function(a1_2) -- Line: 302; upvalues: a1 (val), initiatePurchase (upval), ProductTypeEnum (upval)
                a1(initiatePurchase(game.GameId, ProductTypeEnum.VIPServer))
            end,
        }
    end
)(function(a1)
    -- Line: 37
    -- upvalues: MarketplaceService (val), GetFFlagEnablePromptPurchaseRequestedV2 (val)
    -- upvalues: GetFFlagEnablePromptPurchaseRequestedV2Take2 (val), Roact (val), ExternalEventConnection (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    -- upvalues: FFlagEnablePromptRobloxSubscriptionPurchaseBinding (val)
    local onPurchaseRequest = a1.onPurchaseRequest
    local onPurchaseRequestV2 = a1.onPurchaseRequestV2
    local onProductPurchaseRequest = a1.onProductPurchaseRequest
    local onPurchaseGamePassRequest = a1.onPurchaseGamePassRequest
    local onServerPurchaseVerification = a1.onServerPurchaseVerification
    local onBundlePurchaseRequest = a1.onBundlePurchaseRequest
    local onPremiumPurchaseRequest = a1.onPremiumPurchaseRequest
    local onRobloxPurchaseRequest = a1.onRobloxPurchaseRequest
    local onPromptCollectiblesPurchaseRequest = a1.onPromptCollectiblesPurchaseRequest
    local onSubscriptionPurchaseRequest = a1.onSubscriptionPurchaseRequest
    local onCollectibleBundlePurchaseRequest = a1.onCollectibleBundlePurchaseRequest
    local onRobloxSubscriptionPurchaseRequest = a1.onRobloxSubscriptionPurchaseRequest
    local onVIPServerPurchaseRequest = a1.onVIPServerPurchaseRequest
    local v1 = if GetFFlagEnablePromptPurchaseRequestedV2() then
        Roact.createElement(
            ExternalEventConnection,
            {
                event = MarketplaceService.PromptPurchaseRequestedV2,
                callback = onPurchaseRequestV2,
            }
        )
    else
        if not GetFFlagEnablePromptPurchaseRequestedV2Take2()
            or not pcall(function() -- Line: 52; upvalues: MarketplaceService (upval)
                return MarketplaceService.PromptPurchaseRequestedV2
            end) then
            Roact.createElement(
                ExternalEventConnection,
                {
                    event = MarketplaceService.PromptPurchaseRequested,
                    callback = onPurchaseRequest,
                }
            )
        else
            Roact.createElement(
                ExternalEventConnection,
                {
                    event = MarketplaceService.PromptPurchaseRequestedV2,
                    callback = onPurchaseRequestV2,
                }
            )
    local v2 = nil

    if pcall(function() -- Line: 72; upvalues: MarketplaceService (upval)
        return MarketplaceService.PromptCollectiblesPurchaseRequested
    end) then
        v2 = Roact.createElement(
            ExternalEventConnection,
            {
                event = MarketplaceService.PromptCollectiblesPurchaseRequested,
                callback = onPromptCollectiblesPurchaseRequest,
            }
        )
    end

    local v3 = nil

    if pcall(function() -- Line: 83; upvalues: MarketplaceService (upval)
        return MarketplaceService.PromptCollectibleBundlePurchaseRequested
    end) then
        v3 = Roact.createElement(
            ExternalEventConnection,
            {
                event = MarketplaceService.PromptCollectibleBundlePurchaseRequested,
                callback = onCollectibleBundlePurchaseRequest,
            }
        )
    end

    local v4 = nil

    if FFlagLuaAppsEnablePromptVIPServerPurchase then
        v4 = Roact.createElement(
            ExternalEventConnection,
            {
                event = MarketplaceService.PromptVIPServerPurchaseRequested,
                callback = onVIPServerPurchaseRequest,
            }
        )
    end

    local createFragment = Roact.createFragment
    local v5 = {
        v1,
        v2,
        v3,
        v4,
        RobloxPurchase = Roact.createElement(
            ExternalEventConnection,
            {
                event = MarketplaceService.PromptRobloxPurchaseRequested,
                callback = onRobloxPurchaseRequest,
            }
        ),
    }
    local v6 = Roact.createElement(
        ExternalEventConnection,
        {
            event = MarketplaceService.PromptProductPurchaseRequested,
            callback = onProductPurchaseRequest,
        }
    )
    local v7 = Roact.createElement(
        ExternalEventConnection,
        {
            event = MarketplaceService.PromptGamePassPurchaseRequested,
            callback = onPurchaseGamePassRequest,
        }
    )
    local v8 = Roact.createElement(
        ExternalEventConnection,
        {
            event = MarketplaceService.ServerPurchaseVerification,
            callback = onServerPurchaseVerification,
        }
    )
    local v9 = Roact.createElement(
        ExternalEventConnection,
        {
            event = MarketplaceService.PromptBundlePurchaseRequested,
            callback = onBundlePurchaseRequest,
        }
    )
    local v10 = Roact.createElement(
        ExternalEventConnection,
        {
            event = MarketplaceService.PromptPremiumPurchaseRequested,
            callback = onPremiumPurchaseRequest,
        }
    )
    local v11 = Roact.createElement(
        ExternalEventConnection,
        {
            event = MarketplaceService.PromptSubscriptionPurchaseRequested,
            callback = onSubscriptionPurchaseRequest,
        }
    )
    local v12 = if not FFlagEnablePromptRobloxSubscriptionPurchaseBinding then
        nil
    else
        Roact.createElement(
            ExternalEventConnection,
            {
                event = MarketplaceService.PromptRobloxSubscriptionPurchaseRequested,
                callback = onRobloxSubscriptionPurchaseRequest,
            }
        )
    v5[5] = v6
    v5[6] = v7
    v5[7] = v8
    v5[8] = v9
    v5[9] = v10
    v5[10] = v11
    v5[11] = v12

    return createFragment(v5)
end))