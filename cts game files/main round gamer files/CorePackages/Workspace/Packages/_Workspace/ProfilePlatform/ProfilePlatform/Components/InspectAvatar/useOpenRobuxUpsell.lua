-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.useOpenRobuxUpsell
-- Decompile time: 4.26 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Promise = require(Parent.Promise)
local Navigation = require(Parent.Navigation)
local RoactUtils = require(Parent.RoactUtils)
local useNavigation = Navigation.useNavigation
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local FFlagProfileInspectAndBuyKeepUpsellDialogOpen = require(ProfilePlatform.Flags.FFlagProfileInspectAndBuyKeepUpsellDialogOpen)
local FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 = require(ProfilePlatform.Flags.FFlagSocialEnableProfileInspectAndBuyAnalyticsV2)
local FFlagEnableRecentActivityInspectAndBuy = (require(Parent.SharedFlags)).FFlagEnableRecentActivityInspectAndBuy

return function(a1, a2)
    -- Line: 20
    -- upvalues: useDispatch (val), useNavigation (val), useProfileWrapperContext (val), React (val), Parent (val)
    -- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 (val), FFlagEnableRecentActivityInspectAndBuy (val)
    -- upvalues: FFlagProfileInspectAndBuyKeepUpsellDialogOpen (val), Promise (val)
    -- types: a1: number, a2: function?
    local u3 = useDispatch()
    local u5 = useNavigation()
    local u7 = useProfileWrapperContext()
    local useCallback = React.useCallback
    local v1 = {}
    local postPurchase = u7.postPurchase
    v1[1] = u3
    v1[2] = u5
    v1[3] = postPurchase
    v1[4] = a1
    v1[5] = if not FFlagEnableRecentActivityInspectAndBuy then nil else a2

    return useCallback(
        function()
            -- Line: 26
            -- upvalues: Parent (upval), u3 (val), FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 (upval), u7 (val)
            -- upvalues: FFlagEnableRecentActivityInspectAndBuy (upval), a2 (val)
            -- upvalues: FFlagProfileInspectAndBuyKeepUpsellDialogOpen (upval), u5 (val), Promise (upval), a1 (val)
            local PurchasePromptLite = require(Parent.PurchasePromptLite)
            local CloseCentralOverlay = require(Parent.CentralOverlay).Thunks.CloseCentralOverlay

            u3(
                PurchasePromptLite.Thunks.OpenCentralOverlayForUnifiedPurchasePrompt({
                    productPayload = {kind = "RobuxUpsell"},
                    purchaseAnalyticsMetadata = if not FFlagSocialEnableProfileInspectAndBuyAnalyticsV2 then
                        nil
                    else
                        {
                            surface = PurchasePromptLite.Enums.ProductPurchaseSurface.Profile,
                        },
                    purchaseCallbacks = {
                        onFlowComplete = function()
                            -- Line: 38
                            -- upvalues: u3 (upval), CloseCentralOverlay (val), u7 (upval)
                            -- upvalues: FFlagEnableRecentActivityInspectAndBuy (upval), a2 (upval)
                            -- upvalues: FFlagProfileInspectAndBuyKeepUpsellDialogOpen (upval), u5 (upval)
                            u3(CloseCentralOverlay())

                            local refreshRobuxBalance = if not u7.postPurchase then
                                nil
                            else
                                u7.postPurchase.refreshRobuxBalance

                            if refreshRobuxBalance then
                                refreshRobuxBalance()
                            end

                            if FFlagEnableRecentActivityInspectAndBuy and a2 then
                                a2()
                                return
                            end

                            if not FFlagProfileInspectAndBuyKeepUpsellDialogOpen then
                                u5.goBack()
                            end
                        end,
                        fetchProductInfo = function() -- Line: 52; upvalues: Promise (upval), a1 (upval)
                            return Promise.resolve({IsForSale = true, Name = "RobuxUpsell", PriceInRobux = a1})
                        end,
                    },
                })
            )
        end,
        v1
    )
end