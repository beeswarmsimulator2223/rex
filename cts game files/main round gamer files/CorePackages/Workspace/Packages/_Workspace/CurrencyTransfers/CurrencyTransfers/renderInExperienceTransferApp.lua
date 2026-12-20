-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.renderInExperienceTransferApp
-- Decompile time: 6.94 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local ReactRoblox = require(Parent.ReactRoblox)
local Rodux = require(Parent.Rodux)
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
local InExperienceTransferApp = require(CurrencyTransfers.Components.InExperienceTransferApp)
local NetworkContext = (require(Parent.EconomyCommonCoreScriptHooks)).NetworkContext
local u72 = {themeName = "dark", fontName = "gotham"}

local function createFocusNavigationService() -- Line: 31; upvalues: ReactFocusNavigation (val)
    return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
end

local function createNetworkImpl() -- Line: 35; upvalues: HttpRequest (val)
    return HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 37; upvalues: HttpRequest (upval)
            return (HttpRequest.requestFunctions.HttpRbxApi(a1, a2, a3))
        end,
        maxRetryCount = game:DefineFastInt("InExperienceTransferMaxHttpRequestRetries", 2),
        maxWaitTime = game:DefineFastInt("InExperienceTransferMaxHttpRequestWaitTime", 1),
    })
end

return function()
    -- Line: 46
    -- upvalues: CoreGui (val), createNetworkImpl (val), ReactFocusNavigation (val), Rodux (val), React (val)
    -- upvalues: LocalizationProvider (val), Localization (val), LocalizationService (val), AppStyleProvider (val)
    -- upvalues: u72 (val), NetworkContext (val), RoactRodux (val), DesignTokenProvider (val)
    -- upvalues: SelectionCursorProvider (val), CursorProvider (val), Provider (val), InExperienceTransferApp (val)
    -- upvalues: ReactRoblox (val)
    local Folder = Instance.new("Folder")
    Folder.Name = "InExperienceTransferApp"
    Folder.Parent = CoreGui
    local v1 = createNetworkImpl()
    local v2 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
    local v3 = Rodux.Store.new(function(a1) -- Line: 55
        return a1 or {}
    end)
    local v4 = React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            StyleProvider = React.createElement(
                AppStyleProvider,
                {style = u72},
                {
                    NetworkProvider = React.createElement(
                        NetworkContext.Provider,
                        {value = v1},
                        {
                            StoreProvider = React.createElement(
                                RoactRodux.StoreProvider,
                                {store = v3},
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
                                                        {value = v2},
                                                        {FocusNavigationRegistryProvider = React.createElement(
                                                            Provider,
                                                            nil,
                                                            {InExperienceTransferApp = React.createElement(InExperienceTransferApp)}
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