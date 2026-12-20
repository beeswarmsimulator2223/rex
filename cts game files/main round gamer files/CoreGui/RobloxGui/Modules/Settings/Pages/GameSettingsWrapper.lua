-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.GameSettingsWrapper
-- Decompile time: 2.72 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Modules = CoreGui:WaitForChild("RobloxGui").Modules
local BuilderIcons = require(CorePackages.Packages.BuilderIcons)
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Flags = require(Modules.Settings.Flags)
local SettingsPageFactory = require(Modules.Settings.SettingsPageFactory)
local FFlagRefactorInExpSettingsInDevelopment = Flags.FFlagRefactorInExpSettingsInDevelopment
local Utils = nil
local Constants = nil

if FFlagRefactorInExpSettingsInDevelopment then
    local v1 = require(Modules.Settings.Integrations)
    Utils = v1.Utils
    Constants = v1.Constants
end

local FoundationProvider = Foundation.FoundationProvider
local Migration = BuilderIcons.Migration

local function createGameSettings()
    -- Line: 27
    -- upvalues: SettingsPageFactory (val), Constants (ref), Migration (val), BuilderIcons (val), React (val)
    -- upvalues: FoundationProvider (val), Foundation (val), Utils (ref), ReactRoblox (val)
    local u3 = SettingsPageFactory:CreateNewPage()
    u3.TabHeader.Name = Constants.GAMESETTINGS.TAB_HEADER.NAME
    local v1 = Migration.uiblox["icons/common/settings"]
    u3.TabHeader.TabLabel.Icon.Text = v1.name
    u3.TabHeader.TabLabel.Icon.FontFace = BuilderIcons.Font[v1.variant]
    u3.TabHeader.TabLabel.Title.Text = Constants.GAMESETTINGS.TAB_HEADER.TEXT

    u3.Page:ClearAllChildren()

    u3.PageOpen = false

    function u3.OpenSettingsPage() -- Line: 41; upvalues: u3 (val)
        u3.PageOpen = true
    end

    function u3.CloseSettingsPage() -- Line: 44; upvalues: u3 (val)
        u3.PageOpen = false
    end

    local v2 = React.createElement(
        FoundationProvider,
        {
            colorMode = Foundation.Enums.ColorMode.Dark,
            device = Utils.getDeviceType(),
        },
        {}
    )

    ReactRoblox.createRoot(u3.Page):render(v2)

    return u3
end

if FFlagRefactorInExpSettingsInDevelopment then
    return (createGameSettings())
end

return (require(Modules.Settings.Pages.GameSettings))