-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CancelSubscriptionApp.CancelSubscriptionApp.renderCancelSubscriptionApp
-- Decompile time: 13.64 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local CancelSubscriptionApp_2 = script:FindFirstAncestor("CancelSubscriptionApp")
local Parent = CancelSubscriptionApp_2.Parent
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
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local CursorProvider = UIBlox.App.SelectionCursor.CursorProvider
local CancelSubscriptionReducer = require(CancelSubscriptionApp_2.Store.Reducers.CancelSubscriptionReducer)
local CancelSubscriptionApp = require(CancelSubscriptionApp_2.CancelSubscriptionApp)
local NetworkContext = require(Parent.EconomyCommonCoreScriptHooks).NetworkContext
local FFlagLuaAppDefaultHttpRetry = (require(Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local u83 = {themeName = "dark", fontName = "gotham"}

local function createFocusNavigationService() -- Line: 35; upvalues: ReactFocusNavigation (val)
    return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
end

local function createNetworkImpl() -- Line: 39; upvalues: HttpRequest (val), FFlagLuaAppDefaultHttpRetry (val)
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 41; upvalues: HttpRequest (upval)
            return (HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3))
        end,
        maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then
            nil
        else
            game:DefineFastInt("RenderCancelSubscriptionAppHttpRetryCount", 4),
    })
end

local function createStore() -- Line: 51; upvalues: Rodux (val), CancelSubscriptionReducer (val)
    return Rodux.Store.new(
        CancelSubscriptionReducer,
        nil,
        {Rodux.makeThunkMiddleware()}
    )
end

return function()
    -- Line: 57
    -- upvalues: CoreGui (val), Rodux (val), CancelSubscriptionReducer (val), createNetworkImpl (val)
    -- upvalues: ReactFocusNavigation (val), React (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), AppStyleProvider (val), u83 (val), NetworkContext (val), RoactRodux (val)
    -- upvalues: DesignTokenProvider (val), SelectionCursorProvider (val), CursorProvider (val), Provider (val)
    -- upvalues: CancelSubscriptionApp (val), Foundation (val), ReactRoblox (val)
    local Folder = Instance.new("Folder")
    Folder.Name = "CancelSubscriptionApp"
    Folder.Parent = CoreGui
    local v1 = Rodux.Store.new(
        CancelSubscriptionReducer,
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
                {style = u83},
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
                                                            {CancelSubscriptionApp = React.createElement(CancelSubscriptionApp)}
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
    v4 = React.createElement(
        Foundation.FoundationProvider,
        {colorMode = Foundation.Enums.ColorMode.Dark},
        {LocalizationProvider = v4}
    )
    local v5 = ReactRoblox.createRoot(Folder)

    v5:render(v4)

    return v5
end