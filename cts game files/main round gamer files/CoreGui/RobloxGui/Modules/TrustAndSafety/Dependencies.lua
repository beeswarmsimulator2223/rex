-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Dependencies
-- Decompile time: 1.00 ms

local CorePackages = game:GetService("CorePackages")
local InGameMenu = script.Parent.Parent.InGameMenu
local v1 = game:DefineFastFlag("SwitchTnSTranslationsPackage", false)
local v2 = {
    BarOnTopScrollingFrame = InGameMenu.Components.BarOnTopScrollingFrame,
    Divider = InGameMenu.Components.Divider,
    FocusHandler = InGameMenu.Components.Connection.FocusHandler,
    ThemedTextLabel = InGameMenu.Components.ThemedTextLabel,
    PlayerCell = InGameMenu.Components.PlayerCell,
    GameIcon = InGameMenu.Components.GameIcon,
    PlayerSearchPredicate = InGameMenu.Utility.PlayerSearchPredicate,
    SearchBar = InGameMenu.Components.SearchBar,
}
local Localization = if not v1 then
    require(InGameMenu.Localization.Localization)
else
    require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
v2.Localization = Localization
v2.LocalizationProvider = InGameMenu.Localization.LocalizationProvider
v2.withLocalization = InGameMenu.Localization.withLocalization
v2.playerInterface = script.Parent.Parent.Interfaces.playerInterface

return v2