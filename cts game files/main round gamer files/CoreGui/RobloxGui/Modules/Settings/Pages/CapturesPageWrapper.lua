-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.CapturesPageWrapper
-- Decompile time: 6.84 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Modules = CoreGui:WaitForChild("RobloxGui").Modules
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local SettingsPageFactory = require(Modules.Settings.SettingsPageFactory)
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Utils = require(Modules.Settings.Integrations.Utils)
local GalleryUnavailable = require(Modules.Settings.Components.GalleryUnavailable)
local CloudPlayTelemetry = require(CorePackages.Workspace.Packages.InExperienceCloudPlay).CloudPlayTelemetry
local GetFFlagFixIGMTabTransitions = require(script.Parent.Parent.Flags.GetFFlagFixIGMTabTransitions)
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local u88 = SettingsPageFactory:CreateNewPage()
u88.TabHeader.Name = "CapturesTab"
local v1 = {name = "image", variant = Foundation.Enums.IconVariant.Regular}
u88.TabHeader.TabLabel.Icon.Text = v1.name
u88.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[v1.variant]
u88.TabHeader.TabLabel.Title.AutoLocalize = false
u88.TabHeader.TabLabel.Title.Text = RobloxTranslator:FormatByKey("Feature.Captures.Title.Gallery")
u88.PageListLayout.Parent = nil
u88.ShouldShowBottomBar = not isSideSheetEnabled
u88.ShouldShowHubBar = true
u88.Page.Name = "Captures"
u88.Page.Size = UDim2.fromScale(1, 0)
local UIPadding = u88.Page:FindFirstChildWhichIsA("UIPadding")

if UIPadding then
    UIPadding:Destroy()
end

function u88.ShowUnavailable(a1, a2, a3)
    -- Line: 61
    -- upvalues: u88 (val), ReactRoblox (val), React (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), Foundation (val), Utils (val), GalleryUnavailable (val)
    -- upvalues: CloudPlayTelemetry (val)
    -- types: a1: table, a3: userdata
    u88:SetHub(a2)

    local u10 = a3.AbsoluteSize.Y - 20
    u88.Page.Size = UDim2.new(1, 0, 0, u10)

    ;(a3:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 66
        -- upvalues: u10 (ref), a3 (val), u88 (upval)
        u10 = a3.AbsoluteSize.Y - 20
        u88.Page.Size = UDim2.new(1, 0, 0, u10)
    end)

    ;(ReactRoblox.createRoot(u88.Page)):render(
        (React.createElement(
            LocalizationProvider,
            {localization = Localization.new(LocalizationService.RobloxLocaleId)},
            {
                Foundation = React.createElement(
                    Foundation.FoundationProvider,
                    {
                        colorMode = Foundation.Enums.ColorMode.Dark,
                        device = Utils.getDeviceType(),
                    },
                    {GalleryUnavailable = React.createElement(GalleryUnavailable)}
                ),
            }
        ))
    )

    local Display = u88.Display

    function u88.Display(a1, ...) -- Line: 84; upvalues: CloudPlayTelemetry (upval), Display (val), u88 (upval)
        CloudPlayTelemetry.logUnsupportedFeatureShown("gallery")
        Display(u88, ...)
    end
end

function u88.ConnectHubToApp(a1, a2, a3, a4) -- Line: 90; upvalues: u88 (val), GetFFlagFixIGMTabTransitions (val)
    u88:SetHub(a2)

    local u11 = a3.AbsoluteSize.Y - 20
    u88.Page.Size = UDim2.new(1, 0, 0, u11)

    ;(a3:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
        -- Line: 95
        -- upvalues: u11 (ref), a3 (val), u88 (upval)
        u11 = a3.AbsoluteSize.Y - 20
        u88.Page.Size = UDim2.new(1, 0, 0, u11)
    end)

    local Display = u88.Display

    function u88.Display(a1, ...) -- Line: 101; upvalues: a4 (val), Display (val), u88 (upval)
        a4.openMenu()
        Display(u88, ...)
    end

    u88.Hidden.Event:Connect(function() -- Line: 106; upvalues: GetFFlagFixIGMTabTransitions (upval), a4 (val)
        if not GetFFlagFixIGMTabTransitions() then
            a4.closeMenu()
        end
    end)

    local Hide = u88.Hide

    function u88.Hide(a1, ...)
        -- Line: 115
        -- upvalues: GetFFlagFixIGMTabTransitions (upval), a4 (val), Hide (val), u88 (upval)
        if GetFFlagFixIGMTabTransitions() then
            a4.closeMenu()
        end

        Hide(u88, ...)
    end
end

return u88