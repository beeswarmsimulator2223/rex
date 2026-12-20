-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.HelpWrapper
-- Decompile time: 6.43 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local LocalizationService = game:GetService("LocalizationService")
local Modules = RobloxGui.Modules
local HelpPage = require(CorePackages.Workspace.Packages.HelpPage)
local HelpReactView = HelpPage.HelpReactView
local SettingsPageFactory = require(Modules.Settings.SettingsPageFactory)
local u38 = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization.new(LocalizationService.RobloxLocaleId)
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local uiblox = BuilderIcons.Migration.uiblox
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local FFlagRefactorHelpPage = HelpPage.Flags.FFlagRefactorHelpPage
local FFlagHelpPageGamepadScroll = HelpPage.Flags.FFlagHelpPageGamepadScroll
local FFlagRenameHelpToControls = require(CorePackages.Workspace.Packages.SharedFlags).FFlagRenameHelpToControls
local Constants = nil
local Utils = nil

if FFlagRefactorHelpPage then
    Utils = require(Modules.Settings.Integrations).Utils
    Constants = HelpPage.Constants
end

local u96 = nil
local u100, u101 = Signals.createSignal(false)

local function u102(a1)
    -- Line: 48
    -- upvalues: SignalsReact (val), u100 (val), React (val), FoundationProvider (val), Foundation (val), Utils (ref)
    -- upvalues: LocalizationProvider (val), u38 (val), HelpReactView (val), FFlagHelpPageGamepadScroll (val)
    -- types: a1: table
    if not SignalsReact.useSignalState(u100) then
        return nil
    end

    return (React.createElement(
        FoundationProvider,
        {
            colorMode = Foundation.Enums.ColorMode.Dark,
            device = Utils.getDeviceType(),
        },
        {
            Child = React.createElement(
                LocalizationProvider,
                {localization = u38},
                {
                    Root = React.createElement(
                        HelpReactView,
                        if not FFlagHelpPageGamepadScroll then nil else {scrollingFrame = a1.scrollingFrame}
                    ),
                }
            ),
        }
    ))
end

local function createReactTree(a1, a2)
    -- Line: 67
    -- upvalues: u96 (ref), ReactRoblox (val), React (val), u102 (val)
    -- types: a1: userdata, a2: userdata?
    if u96 then
        return
    end

    u96 = ReactRoblox.createRoot(a1)

    if u96 then
        u96:render(
            (React.createElement(
                u102,
                {scrollingFrame = a2}
            ))
        )
    end
end

local function createHelpPage()
    -- Line: 78
    -- upvalues: SettingsPageFactory (val), Constants (ref), FFlagRenameHelpToControls (val), IconName (val)
    -- upvalues: BuilderIcons (val), IconVariant (val), uiblox (val), u38 (val), FFlagHelpPageGamepadScroll (val)
    -- upvalues: u96 (ref), ReactRoblox (val), React (val), u102 (val), u101 (val)
    local u3 = SettingsPageFactory:CreateNewPage()
    u3.TabHeader.Name = Constants.HELP_PAGE.TAB_HEADER.NAME
    u3.Page.Name = "Help"

    if not FFlagRenameHelpToControls then
        local v1 = uiblox[Constants.HELP_PAGE.TAB_HEADER.ICON]
        u3.TabHeader.TabLabel.Icon.Text = v1.name
        u3.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[v1.variant]
    else
        u3.TabHeader.TabLabel.Icon.Text = IconName.Controller
        u3.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[IconVariant.Regular]
    end

    u3.TabHeader.TabLabel.Title.Text = u38:Format(Constants.HELP_PAGE.TAB_HEADER.TEXT)
    u3.Page:ClearAllChildren()

    u3.Displayed.Event:Connect(function()
        -- Line: 98
        -- upvalues: u3 (val), FFlagHelpPageGamepadScroll (upval), u96 (upval), ReactRoblox (upval), React (upval)
        -- upvalues: u102 (upval), u101 (upval)
        local Page = u3.Page
        local v1 = if not FFlagHelpPageGamepadScroll then
            nil
        else
            u3.Page:FindFirstAncestorWhichIsA("ScrollingFrame")

        if not u96 then
            u96 = ReactRoblox.createRoot(Page)

            if u96 then
                u96:render(
                    (React.createElement(
                        u102,
                        {scrollingFrame = v1}
                    ))
                )
            end
        end

        u101(true)

        if u3.HubRef.VersionContainer then
            u3.HubRef.VersionContainer.Visible = true
        end
    end)

    u3.Hidden.Event:Connect(function() -- Line: 109; upvalues: u101 (upval), u3 (val)
        u101(false)

        if u3.HubRef.VersionContainer then
            u3.HubRef.VersionContainer.Visible = false
        end
    end)

    u3.Page.Size = UDim2.fromScale(1, 0)
    u3.Page.AutomaticSize = Enum.AutomaticSize.Y

    return u3
end

if FFlagRefactorHelpPage then
    return (createHelpPage())
end

return (require(Modules.Settings.Pages.Help))