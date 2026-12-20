-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.PurchasePromptApp
-- Decompile time: 21.23 ms

game:GetService("CoreGui")

local LocalizationService = game:GetService("LocalizationService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local LoggingProtocol = require(Parent.LoggingProtocol)
local Roact = PurchasePromptDeps.Roact
local Rodux = PurchasePromptDeps.Rodux
local RoactRodux = PurchasePromptDeps.RoactRodux
local Provider_2 = PurchasePromptDeps.UIBlox.Style.Provider
local LocaleProvider = require(Parent.IAPExperience).Locale.LocaleProvider
local Toast = require(Parent.ToastLite).Components.Toast

require(PurchasePrompt.Reducers.Reducer)
require(PurchasePrompt.Services.ABTest)
require(PurchasePrompt.Services.Network)
require(PurchasePrompt.Services.Analytics)
require(PurchasePrompt.Services.PlatformInterface)

local ExternalSettings = require(PurchasePrompt.Services.ExternalSettings)
require(PurchasePrompt.Thunk)

local EventConnections = require(script.Parent.Connection.EventConnections)
local LayoutValuesProvider = require(script.Parent.Connection.LayoutValuesProvider)
local provideRobloxLocale = require(script.Parent.Connection.provideRobloxLocale)
local PurchasePromptPolicy = require(PurchasePrompt.Components.Connection.PurchasePromptPolicy)
local ProductPurchaseContainer = require(script.Parent.ProductPurchase.ProductPurchaseContainer)
local RobuxUpsellContainer = require(script.Parent.RobuxUpsell.RobuxUpsellContainer)
local SubscriptionPurchaseContainer = require(script.Parent.SubscriptionPurchase.SubscriptionPurchaseContainer)
local renderWithCoreScriptsStyleProvider = require(script.Parent.Connection.renderWithCoreScriptsStyleProvider)
local FocusNavigationOptimizationTelemetry = require(PurchasePrompt.Events.FocusNavigationOptimizationTelemetry)
local SelectionCursorProvider = require(Parent.UIBlox).App.SelectionImage.SelectionCursorProvider
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local u129 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Provider = FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local GetFFlagEnableToastLiteRender = require(PurchasePrompt.Flags.GetFFlagEnableToastLiteRender)
local SharedFlags = require(Parent.SharedFlags)
local FFlagAddCursorProviderToPurchasePromptApp = SharedFlags.FFlagAddCursorProviderToPurchasePromptApp
local FFlagPurchasePromptSubtitleForTimedOptions = SharedFlags.FFlagPurchasePromptSubtitleForTimedOptions
local RequestType = require(PurchasePrompt.Enums.RequestType)
local PromptState = require(PurchasePrompt.Enums.PromptState)
local u159 = game:DefineFastFlag("PurchasePromptAppConditionalFocusNavigation", false)
local u165 = game:DefineFastFlag("PurchasePromptAppTrackRenderPerformance", false)
local v1 = Roact.Component:extend("PurchasePromptApp")

function v1.init(a1) -- Line: 61; upvalues: ExternalSettings (val)
    a1.state = {isTenFootInterface = ExternalSettings.new().isTenFootInterface()}
    a1.renderCount = 0
    a1.lastRenderTime = 0
end

function v1:hasAnyActivePrompt() -- Line: 73; upvalues: u159 (val), PromptState (val), RequestType (val)
    if not u159 then
        return true
    end

    if not self.props.store then
        return false
    end

    local v1 = self.props.store:getState()
    local v2 = false

    if v1.promptState == PromptState.None then
        v2 = v1.promptRequest.requestType == RequestType.None
    end

    return not v2
end

function v1:trackRenderPerformance()
    -- Line: 92
    -- upvalues: u165 (val), LoggingProtocol (val), FocusNavigationOptimizationTelemetry (val), u159 (val)
    if not u165 then
        return
    end

    self.renderCount = self.renderCount + 1
    local v1 = tick()
    local v2 = v1 - self.lastRenderTime

    if 1 < self.renderCount then
        LoggingProtocol.default:logRobloxTelemetryStat(
            FocusNavigationOptimizationTelemetry.RerenderTimingStat,
            v2 * 1000,
            {optimizationEnabled = tostring(u159)}
        )
    end

    self.lastRenderTime = v1
end

function v1.renderWithStyle(a1, a2) -- Line: 116; upvalues: renderWithCoreScriptsStyleProvider (val)
    return renderWithCoreScriptsStyleProvider(a2)
end

function v1.render(a1)
    -- Line: 120
    -- upvalues: provideRobloxLocale (val), Roact (val), LocaleProvider (val), LocalizationService (val)
    -- upvalues: ProductPurchaseContainer (val), FFlagPurchasePromptSubtitleForTimedOptions (val)
    -- upvalues: RobuxUpsellContainer (val), SubscriptionPurchaseContainer (val), EventConnections (val)
    -- upvalues: GetFFlagEnableToastLiteRender (val), Toast (val), FFlagAddCursorProviderToPurchasePromptApp (val)
    -- upvalues: SelectionCursorProvider (val), ReactFocusNavigation (val), u129 (val), Provider (val), FocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), RoactRodux (val), LayoutValuesProvider (val)
    -- upvalues: PurchasePromptPolicy (val)
    return provideRobloxLocale(function()
        -- Line: 121
        -- upvalues: Roact (upval), LocaleProvider (upval), LocalizationService (upval)
        -- upvalues: ProductPurchaseContainer (upval), FFlagPurchasePromptSubtitleForTimedOptions (upval), a1 (val)
        -- upvalues: RobuxUpsellContainer (upval), SubscriptionPurchaseContainer (upval), EventConnections (upval)
        -- upvalues: GetFFlagEnableToastLiteRender (upval), Toast (upval)
        -- upvalues: FFlagAddCursorProviderToPurchasePromptApp (upval), SelectionCursorProvider (upval)
        -- upvalues: ReactFocusNavigation (upval), u129 (upval), Provider (upval), FocusRoot (upval)
        -- upvalues: FocusNavigableSurfaceIdentifierEnum (upval), RoactRodux (upval), LayoutValuesProvider (upval)
        -- upvalues: PurchasePromptPolicy (upval)
        local v1 = {}
        local createElement = Roact.createElement
        local v2 = {locale = LocalizationService.RobloxLocaleId}
        local v3 = {}
        local createElement_2 = Roact.createElement
        local v4 = {
            subtitleView = if not FFlagPurchasePromptSubtitleForTimedOptions then nil else a1.props.subtitleView,
            network = a1.props.network,
        }
        v3.ProductPurchaseContainer = createElement_2(ProductPurchaseContainer, v4)
        v3.RobuxUpsellContainer = Roact.createElement(
            RobuxUpsellContainer,
            {network = a1.props.network}
        )
        v3.SubscriptionPurchaseContainer = Roact.createElement(SubscriptionPurchaseContainer)
        v1.LocaleProvider = createElement(LocaleProvider, v2, v3)
        v1.EventConnections = Roact.createElement(EventConnections)
        v1.Toast = if not GetFFlagEnableToastLiteRender() then nil else Roact.createElement(Toast)
        local v5 = FFlagAddCursorProviderToPurchasePromptApp and a1:hasAnyActivePrompt()
        v1 = Roact.createElement("Folder", nil, v1)

        if v5 then
            a1:trackRenderPerformance()

            local v6 = {}
            local createElement_4 = Roact.createElement
            v3 = SelectionCursorProvider
            local v7 = {}
            local createElement_5 = Roact.createElement
            local Provider_2 = ReactFocusNavigation.FocusNavigationContext.Provider
            local v8 = {
                FocusNavigationRegistryProvider = Roact.createElement(
                    Provider,
                    nil,
                    {
                        FocusNavigationCoreScriptsWrapper = Roact.createElement(
                            FocusRoot,
                            {
                                isIsolated = true,
                                isAutoFocusRoot = true,
                                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                            },
                            v1
                        ),
                    }
                ),
            }
            v7.FocusNavigationProvider = createElement_5(
                Provider_2,
                {value = u129},
                v8
            )
            v6.CursorProvider = createElement_4(
                v3,
                {},
                v7
            )
            v1 = v6
        end

        return Roact.createElement(
            RoactRodux.StoreProvider,
            {store = a1.props.store},
            {
                StyleProvider = a1:renderWithStyle({
                    LayoutValuesProvider = Roact.createElement(
                        LayoutValuesProvider,
                        {isTenFootInterface = a1.state.isTenFootInterface},
                        {
                            PolicyProvider = Roact.createElement(
                                PurchasePromptPolicy.Provider,
                                {policy = {PurchasePromptPolicy.Mapper}},
                                v1
                            ),
                        }
                    ),
                }),
            }
        )
    end)
end

return v1