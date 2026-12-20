-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.starterScript
-- Decompile time: 4.03 ms

local AdService = game:GetService("AdService")
local CoreGui = game:GetService("CoreGui")
local LocalizationService = game:GetService("LocalizationService")
local Parent = script.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local ReactRoblox = require(Parent_2.ReactRoblox)
local InExperienceLocales = require(Parent_2.InExperienceLocales)
local Localization = require(Parent_2.Localization)
local Foundation = require(Parent_2.Foundation)
local Roact = require(Parent_2.Roact)
local DisclosureButtonListenerComponent = require(Parent.DisclosureButtonListenerComponent)
local AdsInteractivityControls = require(Parent.AdsInteractivityControls)
local LocalizationProvider = Localization.LocalizationProvider
local FoundationProvider = Foundation.FoundationProvider

local function initializeImmersiveAds()
    -- Line: 20
    -- upvalues: CoreGui (val), AdService (val), Roact (val), AdsInteractivityControls (val)
    local Folder = Instance.new("Folder")
    Folder.Name = "AdGuiInteractivityControls"
    Folder.Parent = CoreGui
    local u5 = {}

    AdService.adGuiRegisterUI:Connect(function(a1)
        -- Line: 28
        -- upvalues: u5 (val), Roact (upval), AdsInteractivityControls (upval), Folder (val)
        if not a1:IsA("AdGui") or u5[a1] then
            return
        end

        local v1 = Roact.createElement(
            AdsInteractivityControls,
            {adGui = a1}
        )
        v1 = Roact.createElement("Folder", nil, v1)
        u5[a1] = (Roact.mount(v1, Folder, "AdsInteractivityControls"))

        a1.Destroying:Connect(function() -- Line: 41; upvalues: Roact (upval), u5 (upval), a1 (val)
            Roact.unmount(u5[a1])

            u5[a1] = nil
        end)
    end)

    AdService:SetAdGuiInteractivityHandlerInitialized()
end

local function initializeImmersiveBrandedAds()
    -- Line: 50
    -- upvalues: CoreGui (val), ReactRoblox (val), React (val), LocalizationProvider (val), InExperienceLocales (val)
    -- upvalues: LocalizationService (val), FoundationProvider (val), Foundation (val)
    -- upvalues: DisclosureButtonListenerComponent (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "ImmersiveBrandedAds"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.Parent = CoreGui

    ;(ReactRoblox.createRoot(ScreenGui)):render({
        localizationProvider = React.createElement(
            LocalizationProvider,
            {
                localization = InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId),
            },
            {
                foundationProvider = React.createElement(
                    FoundationProvider,
                    {colorMode = Foundation.Enums.ColorMode.Dark},
                    {
                        disclosureButtonListener = React.createElement(DisclosureButtonListenerComponent),
                    }
                ),
            }
        ),
    })
end

return function() -- Line: 70; upvalues: initializeImmersiveAds (val), initializeImmersiveBrandedAds (val)
    initializeImmersiveAds()
    initializeImmersiveBrandedAds()
end