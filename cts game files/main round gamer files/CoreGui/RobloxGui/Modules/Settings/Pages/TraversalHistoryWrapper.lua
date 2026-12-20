-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.TraversalHistoryWrapper
-- Decompile time: 2.24 ms

local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local Settings = script:FindFirstAncestor("Settings")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local Constants = require(Settings.Integrations.Constants)
local TraversalHistoryPage = require(Settings.Components.Traversal.TraversalHistoryPage)
local SettingsPageFactory = require(Settings.SettingsPageFactory)
local Utils = require(Settings.Integrations.Utils)
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)

return function()
    -- Line: 23
    -- upvalues: Localization (val), LocalizationService (val), SettingsPageFactory (val), Constants (val)
    -- upvalues: isSideSheetEnabled (val), ReactRoblox (val), React (val), FoundationProvider (val), Foundation (val)
    -- upvalues: Utils (val), LocalizationProvider (val), TraversalHistoryPage (val)
    local v1 = Localization.new(LocalizationService.RobloxLocaleId)
    local v2 = SettingsPageFactory:CreateNewPage()

    v2.Page:ClearAllChildren()

    v2.Page.Name = "TraversalHistoryPage"
    v2.TabHeader.Name = Constants.TRAVERSAL_HISTORY.TAB_HEADER.NAME
    v2.TabHeader.TabLabel.Title.AutoLocalize = false
    v2.TabHeader.TabLabel.Title.Text = v1:Format(Constants.TRAVERSAL_HISTORY.TAB_HEADER.TEXT_KEY)
    v2.PageListLayout.Parent = nil
    v2.ShouldShowBottomBar = not isSideSheetEnabled
    v2.ShouldShowHubBar = true
    v2.Page.Size = UDim2.fromScale(1, 0)

    ;(ReactRoblox.createRoot(v2.Page)):render(
        (React.createElement(
            FoundationProvider,
            {
                colorMode = Foundation.Enums.ColorMode.Dark,
                device = Utils.getDeviceType(),
            },
            {
                Localization = React.createElement(
                    LocalizationProvider,
                    {localization = v1},
                    {Page = React.createElement(TraversalHistoryPage)}
                ),
            }
        ))
    )

    return v2
end