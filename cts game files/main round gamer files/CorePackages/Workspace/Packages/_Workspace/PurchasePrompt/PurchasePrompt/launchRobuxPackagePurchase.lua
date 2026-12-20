-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.launchRobuxPackagePurchase
-- Decompile time: 32.60 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local SharedFlags = require(Parent.SharedFlags)
local ContentProvider = game:GetService("ContentProvider")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local WebViewService = game:GetService("WebViewService")
local u39 = nil

pcall(function() -- Line: 54; upvalues: u39 (ref)
    u39 = game:GetService("PlatformService")
end)

local UpsellFlow = require(PurchasePrompt.Enums.UpsellFlow)
local getUpsellFlow = require(PurchasePrompt.NativeUpsell.getUpsellFlow)
local GetFFlagEnablePaymentSessionIdInRobuxPurchase = require(PurchasePrompt.Flags.GetFFlagEnablePaymentSessionIdInRobuxPurchase)
local getEngineFeaturePromptNativePurchaseWithContext = require(PurchasePrompt.Flags.getEngineFeaturePromptNativePurchaseWithContext)
local FFlagEnableBonusJwtInShop = SharedFlags.FFlagEnableBonusJwtInShop

local function getWebBaseUrl() -- Line: 105; upvalues: ContentProvider (val)
    return (string.gsub(ContentProvider.BaseUrl:lower(), "/m%.", "/www."))
end

local function openRobuxPackageWebView(a1, a2)
    -- Line: 127
    -- upvalues: WebViewService (val)
    -- types: a1: string, a2: function?
    local u2 = nil
    u2 = (WebViewService.OnWindowClosed:Connect(function()
        -- Line: 129
        -- upvalues: WebViewService (upval), u2 (ref), a2 (val)
        WebViewService:CloseWindow()

        if u2 then
            u2:Disconnect()

            u2 = nil
        end

        if a2 then
            a2()
        end
    end))

    WebViewService:OpenWindow(a1, "", true)
end

local function tryLaunchNativePurchaseWithContext(a1, a2)
    -- Line: 142
    -- upvalues: MarketplaceService (val)
    -- types: a1: table, a2: string
    local purchaseType = a1.purchaseType
    local isInApp = a1.isInApp

    if purchaseType ~= nil and isInApp ~= nil then
        local u4 = MarketplaceService
        local PromptNativePurchaseWithContext = u4.PromptNativePurchaseWithContext

        if typeof(PromptNativePurchaseWithContext) ~= "function" then
            return false
        end

        local u10 = {}
        u10.paymentSessionId = if a2 == "" then nil else a2
        u10.purchaseType = purchaseType
        u10.isInApp = isInApp
        local u17 = false

        pcall(function()
            -- Line: 165
            -- upvalues: PromptNativePurchaseWithContext (val), u4 (val), a1 (val), u10 (val), u17 (ref)
            PromptNativePurchaseWithContext(u4, a1.mobileProductId, u10)

            u17 = true

            if a1.onNativePurchaseLaunched ~= nil then
                a1.onNativePurchaseLaunched()
            end
        end)

        return u17
    end

    return false
end

local function startPurchase(a1, a2)
    -- Line: 175
    -- upvalues: UserInputService (val), getUpsellFlow (val), UpsellFlow (val)
    -- upvalues: getEngineFeaturePromptNativePurchaseWithContext (val), tryLaunchNativePurchaseWithContext (val)
    -- upvalues: Players (val), MarketplaceService (val), u39 (ref), ContentProvider (val), WebViewService (val)
    -- types: a1: table, a2: string
    local mobileProductId = a1.mobileProductId
    local productId = a1.productId
    local v1 = getUpsellFlow((UserInputService:GetPlatform()))

    if v1 == UpsellFlow.Mobile then
        if getEngineFeaturePromptNativePurchaseWithContext() and tryLaunchNativePurchaseWithContext(a1, a2) then
            return
        end

        local LocalPlayer = Players.LocalPlayer
        local EngineFeature = game:GetEngineFeature("NativePurchaseWithLocalPlayer")
        local EngineFeature_2 = game:GetEngineFeature("PromptNativePurchaseWithPaymentSessionId")

        pcall(function()
            -- Line: 209
            -- upvalues: MarketplaceService (upval), EngineFeature (val), EngineFeature_2 (val), mobileProductId (val)
            -- upvalues: a2 (val), LocalPlayer (val), a1 (val)
            local v1 = MarketplaceService
            local PromptNativePurchaseWithLocalPlayerWithPaymentSessionId = v1.PromptNativePurchaseWithLocalPlayerWithPaymentSessionId
            local PromptNativePurchaseWithLocalPlayer = v1.PromptNativePurchaseWithLocalPlayer
            local PromptNativePurchaseWithPaymentSessionId = v1.PromptNativePurchaseWithPaymentSessionId
            local PromptNativePurchase = v1.PromptNativePurchase

            if not EngineFeature or not EngineFeature_2 then
                if not EngineFeature then
                    if not EngineFeature_2 then
                        if typeof(PromptNativePurchase) ~= "function" then
                            error("MarketplaceService has no PromptNativePurchase APIs bound")
                        else
                            PromptNativePurchase(v1, LocalPlayer, mobileProductId)
                        end
                    elseif typeof(PromptNativePurchaseWithPaymentSessionId) == "function" then
                        PromptNativePurchaseWithPaymentSessionId(v1, LocalPlayer, mobileProductId, a2)
                    elseif typeof(PromptNativePurchase) ~= "function" then
                        error("MarketplaceService has no PromptNativePurchase APIs bound")
                    else
                        PromptNativePurchase(v1, LocalPlayer, mobileProductId)
                    end
                elseif typeof(PromptNativePurchaseWithLocalPlayer) == "function" then
                    PromptNativePurchaseWithLocalPlayer(v1, mobileProductId)
                elseif not EngineFeature_2 then
                    if typeof(PromptNativePurchase) ~= "function" then
                        error("MarketplaceService has no PromptNativePurchase APIs bound")
                    else
                        PromptNativePurchase(v1, LocalPlayer, mobileProductId)
                    end
                elseif typeof(PromptNativePurchaseWithPaymentSessionId) == "function" then
                    PromptNativePurchaseWithPaymentSessionId(v1, LocalPlayer, mobileProductId, a2)
                elseif typeof(PromptNativePurchase) ~= "function" then
                    error("MarketplaceService has no PromptNativePurchase APIs bound")
                else
                    PromptNativePurchase(v1, LocalPlayer, mobileProductId)
                end
            elseif typeof(PromptNativePurchaseWithLocalPlayerWithPaymentSessionId) == "function" then
                PromptNativePurchaseWithLocalPlayerWithPaymentSessionId(v1, mobileProductId, a2)
            elseif not EngineFeature then
                if not EngineFeature_2 then
                    if typeof(PromptNativePurchase) ~= "function" then
                        error("MarketplaceService has no PromptNativePurchase APIs bound")
                    else
                        PromptNativePurchase(v1, LocalPlayer, mobileProductId)
                    end
                elseif typeof(PromptNativePurchaseWithPaymentSessionId) == "function" then
                    PromptNativePurchaseWithPaymentSessionId(v1, LocalPlayer, mobileProductId, a2)
                elseif typeof(PromptNativePurchase) ~= "function" then
                    error("MarketplaceService has no PromptNativePurchase APIs bound")
                else
                    PromptNativePurchase(v1, LocalPlayer, mobileProductId)
                end
            elseif typeof(PromptNativePurchaseWithLocalPlayer) == "function" then
                PromptNativePurchaseWithLocalPlayer(v1, mobileProductId)
            elseif not EngineFeature_2 then
                if typeof(PromptNativePurchase) ~= "function" then
                    error("MarketplaceService has no PromptNativePurchase APIs bound")
                else
                    PromptNativePurchase(v1, LocalPlayer, mobileProductId)
                end
            elseif typeof(PromptNativePurchaseWithPaymentSessionId) == "function" then
                PromptNativePurchaseWithPaymentSessionId(v1, LocalPlayer, mobileProductId, a2)
            elseif typeof(PromptNativePurchase) ~= "function" then
                error("MarketplaceService has no PromptNativePurchase APIs bound")
            else
                PromptNativePurchase(v1, LocalPlayer, mobileProductId)
            end

            if a1.onNativePurchaseLaunched ~= nil then
                a1.onNativePurchaseLaunched()
            end
        end)

        return
    end

    if v1 == UpsellFlow.Xbox then
        if u39 == nil then
            return
        end

        pcall(function() -- Line: 252; upvalues: u39 (upval), mobileProductId (val)
            u39:BeginPlatformStorePurchase(mobileProductId)
        end)

        return
    end

    if v1 == UpsellFlow.Web then
        if productId == nil then
            return
        end

        local u69 = ("%supgrades/paymentmethods?ap=%s"):format(string.gsub(ContentProvider.BaseUrl:lower(), "/m%.", "/www."), (tostring(productId)))

        if a2 ~= "" then
            u69 = ("%s&paymentSessionId=%s"):format(u69, a2)
        end

        pcall(function() -- Line: 266; upvalues: u69 (ref), a1 (val), WebViewService (upval)
            local v1 = u69
            local onWebViewClosed = a1.onWebViewClosed
            local u3 = nil
            u3 = (WebViewService.OnWindowClosed:Connect(function()
                -- Line: 129
                -- upvalues: WebViewService (upval), u3 (ref), onWebViewClosed (val)
                WebViewService:CloseWindow()

                if u3 then
                    u3:Disconnect()

                    u3 = nil
                end

                if onWebViewClosed then
                    onWebViewClosed()
                end
            end))

            WebViewService:OpenWindow(v1, "", true)
        end)
    end
end

return function(a1)
    -- Line: 285
    -- upvalues: GetFFlagEnablePaymentSessionIdInRobuxPurchase (val), RunService (val), FFlagEnableBonusJwtInShop (val)
    -- upvalues: getUpsellFlow (val), UserInputService (val), UpsellFlow (val), startPurchase (val)
    -- types: a1: table
    local v1 = GetFFlagEnablePaymentSessionIdInRobuxPurchase() and a1.paymentSessionId or ""

    if RunService:IsStudio() then
        return nil
    end

    if FFlagEnableBonusJwtInShop then
        local v2 = getUpsellFlow(UserInputService:GetPlatform())
        local v3 = false

        if v2 ~= UpsellFlow.Mobile then
            v3 = v2 ~= UpsellFlow.Web
        end

        local bonusJwt = a1.bonusJwt
        local redeemBonusToken = a1.redeemBonusToken

        if not v3 and typeof(bonusJwt) == "string" and bonusJwt ~= "" and redeemBonusToken ~= nil then
            local success, err = pcall(function() -- Line: 306; upvalues: redeemBonusToken (val), bonusJwt (val)
                return redeemBonusToken(bonusJwt, game.GameId)
            end)

            if not success then
                return nil
            end

            if typeof(err) == "table" and typeof(err.andThen) == "function" then
                return err:andThen(function(a1_2) -- Line: 316; upvalues: startPurchase (upval), a1 (val)
                    local v1 = if typeof(a1_2) ~= "string" then "" else a1_2
                    startPurchase(a1, v1)
                end)
            end

            return nil
        end
    end

    startPurchase(a1, v1)

    return nil
end