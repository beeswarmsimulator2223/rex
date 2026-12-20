-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.renderInExperienceDetailsPrompt
-- Decompile time: 5.53 ms

local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local InExperienceDetailsPrompt = script:FindFirstAncestor("InExperienceDetailsPrompt")
local Parent = InExperienceDetailsPrompt.Parent
local Provider = (require(Parent.FocusNavigationUtils)).FocusNavigableSurfaceRegistry.Provider
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local Localization = require(Parent.InExperienceLocales).Localization
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local ReactRoblox = require(Parent.ReactRoblox)
local InExperienceDetailsPromptApp = require(InExperienceDetailsPrompt.InExperienceDetailsPromptApp)
local FFlagLuaAppIedpOverlayAndNavigationFix = require(Parent.SharedFlags).FFlagLuaAppIedpOverlayAndNavigationFix
local u54 = game:DefineFastInt("InExperienceDetailsPromptDisplayOrder", -1)

local function createFocusNavigationService() -- Line: 23; upvalues: ReactFocusNavigation (val)
    return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
end

return function()
    -- Line: 27
    -- upvalues: FFlagLuaAppIedpOverlayAndNavigationFix (val), CoreGui (val), u54 (val), ReactFocusNavigation (val)
    -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: FoundationProvider (val), Foundation (val), Provider (val), InExperienceDetailsPromptApp (val)
    -- upvalues: ReactRoblox (val)
    local Folder = Instance.new("Folder")
    Folder.Name = if not FFlagLuaAppIedpOverlayAndNavigationFix then
        "InExperienceDetailsPrompt"
    else
        "InExperienceDetailsPromptApp"
    Folder.Parent = CoreGui
    local v1 = nil

    if FFlagLuaAppIedpOverlayAndNavigationFix then
        v1 = Instance.new("ScreenGui")
        v1.Parent = Folder
        v1.Name = "InExperienceDetailsPromptOverlay"
        v1.DisplayOrder = u54
        v1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        v1.Enabled = true
        v1.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
        v1.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
        v1.ClipToDeviceSafeArea = false
    end

    local v2 = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
    local v3 = React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            FoundationProvider = React.createElement(
                FoundationProvider,
                {
                    colorMode = Foundation.Enums.ColorMode.Dark,
                    overlayGui = if not FFlagLuaAppIedpOverlayAndNavigationFix then nil else v1,
                },
                {
                    FocusNavigationProvider = React.createElement(
                        ReactFocusNavigation.FocusNavigationContext.Provider,
                        {value = v2},
                        {
                            FocusNavigationRegistryProvider = React.createElement(
                                Provider,
                                nil,
                                {
                                    InExperienceDetailsPromptApp = React.createElement(InExperienceDetailsPromptApp),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
    local v4 = ReactRoblox.createRoot(if not FFlagLuaAppIedpOverlayAndNavigationFix then Folder else v1)

    v4:render(v3)

    return v4
end