-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.TestHelpers.renderTopBarApp
-- Decompile time: 4.09 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local ReactSceneUnderstanding = require(CorePackages.Packages.ReactSceneUnderstanding)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local RobloxAppEnums = require(CorePackages.Workspace.Packages.RobloxAppEnums)
local DesignTokenProvider = require(CorePackages.Workspace.Packages.Style).DesignTokenProvider
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)

require(CorePackages.Workspace.Packages.SharedFlags)

local Parent = script.Parent.Parent
local MenuNavigationPromptTokenMapper = require(Parent.TokenMappers.MenuNavigationPromptTokenMapper)
local Reducer = require(Parent.Reducer)
local RoactAppPolicy = UniversalAppPolicy.RoactAppPolicy
local AppFeaturePolicies = UniversalAppPolicy.AppFeaturePolicies
local u80 = {themeName = "dark", fontName = "gotham", deviceType = RobloxAppEnums.DeviceType.Console}

if not CoreGui.RobloxGui:FindFirstChild("SendNotificationInfo") then
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "SendNotificationInfo"
    BindableEvent.Parent = CoreGui.RobloxGui
end

return function(a1, a2)
    -- Line: 38
    -- upvalues: Rodux (val), Reducer (val), Roact (val), RoactRodux (val), RoactAppPolicy (val)
    -- upvalues: AppFeaturePolicies (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: UIBlox (val), u80 (val), DesignTokenProvider (val), MenuNavigationPromptTokenMapper (val)
    -- upvalues: ReactSceneUnderstanding (val)
    -- types: a2: userdata?
    return Roact.mount(
        Roact.createElement(
            RoactRodux.StoreProvider,
            {
                store = Rodux.Store.new(
                    Reducer,
                    nil,
                    {Rodux.thunkMiddleware}
                ),
            },
            {
                PolicyProvider = Roact.createElement(
                    RoactAppPolicy.Provider,
                    {policy = {AppFeaturePolicies}},
                    {
                        LocalizationProvider = Roact.createElement(
                            LocalizationProvider,
                            {
                                localization = Localization.new(LocalizationService.RobloxLocaleId),
                            },
                            {
                                StyleProvider = Roact.createElement(
                                    UIBlox.App.Style.AppStyleProvider,
                                    {style = u80},
                                    {
                                        DesignTokenProvider = Roact.createElement(
                                            DesignTokenProvider,
                                            {
                                                tokenMappers = {MenuNavigationPrompt = MenuNavigationPromptTokenMapper},
                                            },
                                            {
                                                SceneAnalysisProvider = Roact.createElement(
                                                    ReactSceneUnderstanding.SceneAnalysisProvider,
                                                    {},
                                                    {TopBarApp = Roact.createElement(a1)}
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
        ),
        a2
    )
end