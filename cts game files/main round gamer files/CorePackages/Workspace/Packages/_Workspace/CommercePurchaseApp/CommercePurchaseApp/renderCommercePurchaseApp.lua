-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.renderCommercePurchaseApp
-- Decompile time: 9.47 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local CommercePurchaseApp_2 = script:FindFirstAncestor("CommercePurchaseApp")
local Parent = CommercePurchaseApp_2.Parent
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
local CommercePurchaseApp = require(CommercePurchaseApp_2.CommercePurchaseApp)
local CommercePurchaseReducer = require(CommercePurchaseApp_2.Store.Reducers.CommercePurchaseReducer)
local NetworkContext = (require(Parent.EconomyCommonCoreScriptHooks)).NetworkContext
local u76 = {themeName = "dark", fontName = "gotham"}

local function createFocusNavigationService() -- Line: 32; upvalues: ReactFocusNavigation (val)
    return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
end

local function createNetworkImpl() -- Line: 36; upvalues: HttpRequest (val)
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 38; upvalues: HttpRequest (upval)
            return (HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3))
        end,
        maxRetryCount = game:DefineFastInt("CommercePurchaseMaxHttpRequestRetries", 2),
        maxWaitTime = game:DefineFastInt("CommercePurchaseMaxHttpRequestWaitTime", 1),
    })
end

local function createStore() -- Line: 47; upvalues: Rodux (val), CommercePurchaseReducer (val)
    return Rodux.Store.new(
        CommercePurchaseReducer,
        nil,
        {Rodux.makeThunkMiddleware()}
    )
end

return function()
    -- Line: 53
    -- upvalues: CoreGui (val), Rodux (val), CommercePurchaseReducer (val), createNetworkImpl (val)
    -- upvalues: ReactFocusNavigation (val), React (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), AppStyleProvider (val), u76 (val), NetworkContext (val), RoactRodux (val)
    -- upvalues: DesignTokenProvider (val), SelectionCursorProvider (val), CursorProvider (val), Provider (val)
    -- upvalues: CommercePurchaseApp (val), ReactRoblox (val)
    local Folder = Instance.new("Folder")
    Folder.Name = "CommercePurchaseApp"
    Folder.Parent = CoreGui
    local v1 = Rodux.Store.new(
        CommercePurchaseReducer,
        nil,
        {Rodux.makeThunkMiddleware()}
    )
    local v2 = createNetworkImpl()
    local v3 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
    local v4 = React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            React.createElement(
                AppStyleProvider,
                {style = u76},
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
                                                            {CommercePurchaseApp = React.createElement(CommercePurchaseApp)}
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