-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.renderBulkPurchaseApp
-- Decompile time: 8.48 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local BulkPurchaseApp_2 = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp_2.Parent
local Rodux = require(Parent.Rodux)
local ReactRoblox = require(Parent.ReactRoblox)
local RoactRodux = require(Parent.RoactRodux)
local React = require(Parent.React)
local HttpRequest = require(Parent.HttpRequest)
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local AppStyleProvider = require(Parent.Style).AppStyleProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.InExperienceLocales).Localization
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Provider = (require(Parent.FocusNavigationUtils)).FocusNavigableSurfaceRegistry.Provider
local UIBlox = require(Parent.UIBlox)
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local CursorProvider = UIBlox.App.SelectionCursor.CursorProvider
local UniversalAppPolicy_2 = require(Parent.UniversalAppPolicy)
local UniversalAppPolicy = UniversalAppPolicy_2.UniversalAppPolicy
local AppFeaturePolicies = UniversalAppPolicy_2.AppFeaturePolicies
local BulkPurchaseApp = require(BulkPurchaseApp_2.BulkPurchaseApp)
local BulkPurchaseReducer = require(BulkPurchaseApp_2.Store.Reducers.BulkPurchaseReducer)
local NetworkContext = require(Parent.EconomyCommonCoreScriptHooks).NetworkContext
local FFlagAXAddPlusUpsellToBulkPurchase = require(BulkPurchaseApp_2.Flags.FFlagAXAddPlusUpsellToBulkPurchase)
local u85 = {themeName = "dark", fontName = "gotham"}

local function createFocusNavigationService() -- Line: 37; upvalues: ReactFocusNavigation (val)
    return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
end

local function createNetworkImpl() -- Line: 41; upvalues: HttpRequest (val)
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 43; upvalues: HttpRequest (upval)
            return (HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3))
        end,
        maxRetryCount = game:DefineFastInt("BulkPurchaseMaxHttpRequestRetries", 2),
        maxWaitTime = game:DefineFastInt("BulkPurchaseMaxHttpRequestWaitTime", 1),
    })
end

local function createStore() -- Line: 52; upvalues: Rodux (val), BulkPurchaseReducer (val)
    return Rodux.Store.new(
        BulkPurchaseReducer,
        nil,
        {Rodux.makeThunkMiddleware()}
    )
end

return function()
    -- Line: 58
    -- upvalues: CoreGui (val), Rodux (val), BulkPurchaseReducer (val), createNetworkImpl (val)
    -- upvalues: ReactFocusNavigation (val), React (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), AppStyleProvider (val), u85 (val), NetworkContext (val), RoactRodux (val)
    -- upvalues: DesignTokenProvider (val), SelectionCursorProvider (val), CursorProvider (val), Provider (val)
    -- upvalues: FFlagAXAddPlusUpsellToBulkPurchase (val), UniversalAppPolicy (val), AppFeaturePolicies (val)
    -- upvalues: BulkPurchaseApp (val), ReactRoblox (val)
    local Folder = Instance.new("Folder")
    Folder.Name = "BulkPurchaseApp"
    Folder.Parent = CoreGui
    local v1 = Rodux.Store.new(
        BulkPurchaseReducer,
        nil,
        {Rodux.makeThunkMiddleware()}
    )
    local v2 = createNetworkImpl()
    local v3 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
    local v4 = React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            StyleProvider = React.createElement(
                AppStyleProvider,
                {style = u85},
                {
                    NetworkProvider = React.createElement(
                        NetworkContext.Provider,
                        {value = v2},
                        {
                            StoreProvider = React.createElement(
                                RoactRodux.StoreProvider,
                                {store = v1},
                                {
                                    DesignTokenProvider = React.createElement(
                                        DesignTokenProvider,
                                        {tokenMappers = {}},
                                        {
                                            CursorProvider = React.createElement(
                                                SelectionCursorProvider,
                                                {},
                                                {NewCursorProvider = React.createElement(
                                                    CursorProvider,
                                                    {},
                                                    {FocusNavigationProvider = React.createElement(
                                                        ReactFocusNavigation.FocusNavigationContext.Provider,
                                                        {value = v3},
                                                        {FocusNavigationRegistryProvider = React.createElement(
                                                            Provider,
                                                            nil,
                                                            if not FFlagAXAddPlusUpsellToBulkPurchase then
                                                                {BulkPurchaseApp = React.createElement(BulkPurchaseApp)}
                                                            else
                                                                {PolicyProvider = React.createElement(
                                                                    UniversalAppPolicy.Provider,
                                                                    {policy = {AppFeaturePolicies}},
                                                                    {BulkPurchaseApp = React.createElement(BulkPurchaseApp)}
                                                                )}
                                                        )}
                                                    )}
                                                )}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
    local v5 = ReactRoblox.createRoot(Folder)

    v5:render(v4)

    return v5
end