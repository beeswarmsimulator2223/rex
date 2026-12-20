-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserRelationshipModals.UserRelationshipModals.InExperience.launchUserRelationshipModal
-- Decompile time: 20.04 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local UserRelationshipModals = script:FindFirstAncestor("UserRelationshipModals")
local Parent = UserRelationshipModals.Parent
local Provider = (require(Parent.FocusNavigationUtils)).FocusNavigableSurfaceRegistry.Provider
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.InExperienceLocales).Localization
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local ReactRoblox = require(Parent.ReactRoblox)
local Rodux = require(Parent.Rodux)
local RoactRodux = require(Parent.RoactRodux)
local installReducer = require(UserRelationshipModals.Rodux.installReducer)
local RODUX_KEY = require(UserRelationshipModals.Rodux.RODUX_KEY)

local function createRoduxStore() -- Line: 23; upvalues: Rodux (val), RODUX_KEY (val), installReducer (val)
    local new = Rodux.Store.new
    local combineReducers = Rodux.combineReducers
    local v1 = {}
    v1[RODUX_KEY] = (installReducer())

    return new(
        combineReducers(v1),
        nil,
        {Rodux.thunkMiddleware}
    )
end

return function(a1, a2)
    -- Line: 33
    -- upvalues: CoreGui (val), ReactFocusNavigation (val), React (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), FoundationProvider (val), Foundation (val), Provider (val), RoactRodux (val)
    -- upvalues: createRoduxStore (val), ReactRoblox (val)
    if CoreGui:FindFirstChild("UserRelationshipModal") then
        return
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "UserRelationshipModal"
    Folder.Parent = CoreGui
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Parent = Folder
    ScreenGui.Name = "UserRelationshipModalOverlay"
    ScreenGui.DisplayOrder = -1
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Enabled = true
    ScreenGui.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    ScreenGui.ClipToDeviceSafeArea = false
    local v1 = table.clone(a2)

    function v1.onClose() -- Line: 52; upvalues: Folder (val)
        Folder:Destroy()
    end

    local v2 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
    local v3 = React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            FoundationProvider = React.createElement(
                FoundationProvider,
                {colorMode = Foundation.Enums.ColorMode.Dark, overlayGui = ScreenGui},
                {
                    FocusNavigationProvider = React.createElement(
                        ReactFocusNavigation.FocusNavigationContext.Provider,
                        {value = v2},
                        {
                            FocusNavigationRegistryProvider = React.createElement(
                                Provider,
                                nil,
                                {
                                    StoreProvider = React.createElement(
                                        RoactRodux.StoreProvider,
                                        {store = createRoduxStore()},
                                        {
                                            UserRelationshipModal = React.createElement(
                                                a1,
                                                v1,
                                                {}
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

    ReactRoblox.createRoot(ScreenGui):render(v3)
end