-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt
-- Decompile time: 14.48 ms

local _script = script
local Parent = _script.Parent
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local PurchasePromptLite = require(Parent.PurchasePromptLite)
local RunService = game:GetService("RunService")
local SharedFlags = require(Parent.SharedFlags)
local Roact = PurchasePromptDeps.Roact
local Rodux = PurchasePromptDeps.Rodux
local CoreGui = game:GetService("CoreGui")
local PurchasePromptApp = require(script.Components.PurchasePromptApp)
local Reducer = require(_script.Reducers.Reducer)
local ABTest = require(_script.Services.ABTest)
local Network = require(_script.Services.Network)
local Analytics = require(_script.Services.Analytics)
local PlatformInterface = require(_script.Services.PlatformInterface)
local ExternalSettings = require(_script.Services.ExternalSettings)
local PublicBindables = require(_script.Services.PublicBindables)
local Thunk = require(_script.Thunk)
local initiateAvatarCreationFeePurchase = require(_script.Thunks.initiateAvatarCreationFeePurchase)
local UnifiedPurchasePrompt = require(_script.Components.UnifiedPurchasePrompt)
local dispatchPurchaseForProductPayload = require(_script.Utils.dispatchPurchaseForProductPayload)
local SetProductPayload = require(_script.Actions.SetProductPayload)
local SetPurchaseAnalyticsMetadata = require(_script.Actions.SetPurchaseAnalyticsMetadata)
local FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow = require(_script.Parent.SharedFlags).FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow
local EngineFeatureEnablePurchasePayload = SharedFlags.EngineFeatureEnablePurchasePayload
local FFlagSkipBuyDelayForExperienceShop = require(_script.Flags.FFlagSkipBuyDelayForExperienceShop)

require(_script.types)

local FFlagPurchasePromptSubtitleForTimedOptions = require(_script.Parent.SharedFlags).FFlagPurchasePromptSubtitleForTimedOptions
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local WindowState = require(_script.Enums.WindowState)
local PromptState = require(_script.Enums.PromptState)
local PublishAssetAnalytics = require(_script.Utils.PublishAssetAnalytics)
local u111 = nil
local u112 = nil
local u113 = nil
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent_2 = Instance.new("BindableEvent")

local function createStore()
    -- Line: 56
    -- upvalues: ABTest (val), Network (val), u113 (ref), Analytics (val), PlatformInterface (val)
    -- upvalues: ExternalSettings (val), PublicBindables (val), BindableEvent (val), u112 (ref), Rodux (val)
    -- upvalues: Reducer (val), Thunk (val), WindowState (val), PromptState (val), BindableEvent_2 (val)
    -- upvalues: PurchasePromptLite (val)
    local v1 = ABTest.new()
    u113 = Network.new()
    local v2 = Analytics.new()
    local v3 = PlatformInterface.new()
    local v4 = ExternalSettings.new()
    local v5 = PublicBindables.new({windowStateChangedBindable = BindableEvent})
    u112 = Rodux.Store.new(
        Reducer,
        {},
        {
            Thunk.middleware({
                [ABTest] = v1,
                [Network] = u113,
                [Analytics] = v2,
                [PlatformInterface] = v3,
                [ExternalSettings] = v4,
                [PublicBindables] = v5,
            }),
        }
    )

    u112.changed:connect(function(a1, a2)
        -- Line: 80
        -- upvalues: BindableEvent (upval), WindowState (upval), PromptState (upval), BindableEvent_2 (upval)
        -- upvalues: PurchasePromptLite (upval)
        if a2.windowState ~= a1.windowState then
            BindableEvent:Fire({
                isShown = a1.windowState == WindowState.Shown,
                hasCompletedPurchase = a1.hasCompletedPurchase,
            })
        end

        if a2.promptState ~= a1.promptState and a1.promptState == PromptState.None then
            BindableEvent_2:Fire()
        end

        if not a2.hasCompletedPurchase and a1.hasCompletedPurchase then
            PurchasePromptLite.Events.firePurchaseCompleted()
        end
    end)
end

return {
    mountPurchasePrompt = function()
        -- Line: 108
        -- upvalues: RunService (val), u111 (ref), createStore (val), FFlagKeepSideSheetOpenBesideMenu (val)
        -- upvalues: Parent (val), Roact (val), PurchasePromptApp (val), u112 (ref), u113 (ref), CoreGui (val)
        if RunService:IsStudio() and RunService:IsEdit() then
            return nil
        end

        if u111 then
            return nil
        end

        createStore()

        local v1 = {AutoLocalize = false, IgnoreGuiInset = true, DisplayOrder = 10}

        if FFlagKeepSideSheetOpenBesideMenu then
            v1.DisplayOrder = require(Parent.InExperienceSideSheetStore.Constants).PurchasePromptDisplayOrder
        end

        u111 = Roact.mount(
            Roact.createElement(
                "ScreenGui",
                v1,
                {
                    Roact.createElement(
                        PurchasePromptApp,
                        {store = u112, network = u113}
                    ),
                }
            ),
            CoreGui,
            "PurchasePromptApp"
        )

        return u111
    end,
    initiateAvatarCreationFeePurchase = function(a1, a2, a3, a4) -- Line: 144; upvalues: u112 (ref), initiateAvatarCreationFeePurchase (val)
        if not u112 then
            error("initiateAvatarCreationFeePurchase cannot be called when the PurchasePrompt has not been mounted")
        end

        u112:dispatch((initiateAvatarCreationFeePurchase(a1, a2, a3, a4)))
    end,
    initiatePurchaseForProductPayload = function(a1, a2)
        -- Line: 171
        -- upvalues: u112 (ref), EngineFeatureEnablePurchasePayload (val), FFlagSkipBuyDelayForExperienceShop (val)
        -- upvalues: SetProductPayload (val), SetPurchaseAnalyticsMetadata (val)
        -- upvalues: dispatchPurchaseForProductPayload (val)
        if not u112 then
            warn("initiatePurchaseForProductPayload called before mountPurchasePrompt; ignoring.")
            return
        end

        if EngineFeatureEnablePurchasePayload or FFlagSkipBuyDelayForExperienceShop then
            u112:dispatch((SetProductPayload(a1)))
        end

        if a2 then
            u112:dispatch(
                (SetPurchaseAnalyticsMetadata({surface = a2.surface, productUniverseId = a2.productUniverseId}))
            )
        end

        dispatchPurchaseForProductPayload(
            function(a1) -- Line: 197; upvalues: u112 (upval)
                u112:dispatch(a1)
            end,
            a1,
            nil,
            false
        )
    end,
    windowStateChangedEvent = BindableEvent.Event,
    promptStateSetToNoneEvent = BindableEvent_2.Event,
    Utils = if not FFlagAXMISWithBlackbird then
        {}
    else
        {
            getBlackbirdUpsellBannerProductInfo = require(_script.Utils.getBlackbirdUpsellBannerProductInfo),
        },
    PublishAssetAnalytics = PublishAssetAnalytics,
    UnifiedPurchasePromptContainer = function(a1)
        -- Line: 216
        -- upvalues: createStore (val), Roact (val), UnifiedPurchasePrompt (val), u112 (ref), u113 (ref)
        -- upvalues: FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow (val)
        -- upvalues: FFlagPurchasePromptSubtitleForTimedOptions (val)
        -- types: a1: table
        createStore()
        return Roact.createElement(
            UnifiedPurchasePrompt,
            {
                store = u112,
                network = u113,
                productPayload = a1.productPayload,
                purchaseCallbacks = a1.purchaseCallbacks,
                postPurchaseActions = a1.postPurchaseActions,
                purchaseAnalyticsMetadata = a1.purchaseAnalyticsMetadata,
                purchaseOptions = if not FFlagAXSupportRentalPurchaseInUnifiedProductPurchaseFlow then
                    nil
                else
                    a1.purchaseOptions,
                subtitleView = if not FFlagPurchasePromptSubtitleForTimedOptions then nil else a1.subtitleView,
            }
        )
    end,
    launchRobuxPackagePurchase = require(_script.launchRobuxPackagePurchase),
    ["jest.config"] = script["jest.config"],
    ["jest.main.config"] = script["jest.main.config"],
    ["jest.mockDataModel.config"] = script["jest.mockDataModel.config"],
}