-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Components.Pages
-- Decompile time: 3.00 ms

local CorePackages = game:GetService("CorePackages")
local Parent_2 = script.Parent.Parent
local Images = require(CorePackages.Packages.InGameMenuDependencies).UIBlox.App.ImageSet.Images
local FFlagCoreUiMigrateUIBloxToFoundation = require(CorePackages.Workspace.Packages.SharedFlags).FFlagCoreUiMigrateUIBloxToFoundation
local Constants = require(Parent_2.Resources.Constants)
local v1 = {
    {navigationDepth = 1, key = Constants.InitalPageKey, component = script.InitalPage},
    {
        navigationDepth = 1,
        key = Constants.MainPagePageKey,
        component = script.Parent.MainPage,
    },
    {
        key = "Players",
        title = "CoreScripts.InGameMenu.PageTitle.Players",
        navigationDepth = 2,
        icon = if not FFlagCoreUiMigrateUIBloxToFoundation then
            Images["icons/controls/players"]
        else
            "icons/controls/players",
        component = script.PlayersPage,
        parentPage = Constants.MainPagePageKey,
    },
    {
        key = "InviteFriends",
        title = "CoreScripts.InGameMenu.PageTitle.InviteFriends",
        navigationDepth = 2,
        icon = if not FFlagCoreUiMigrateUIBloxToFoundation then
            Images["icons/actions/friends/friendInvite"]
        else
            "icons/actions/friends/friendInvite",
        component = script.Parent.InviteFriendsPage,
        parentPage = Constants.MainPagePageKey,
    },
    {
        key = "GameSettings",
        title = "CoreScripts.InGameMenu.PageTitle.GameSettings",
        navigationDepth = 2,
        icon = if not FFlagCoreUiMigrateUIBloxToFoundation then
            Images["icons/common/settings"]
        else
            "icons/common/settings",
        component = script.Parent.GameSettingsPage.BasicPage,
        parentPage = Constants.MainPagePageKey,
    },
    {
        key = "Report",
        title = "CoreScripts.InGameMenu.PageTitle.Report",
        navigationDepth = 2,
        icon = if not FFlagCoreUiMigrateUIBloxToFoundation then
            Images["icons/actions/feedback"]
        else
            "icons/actions/feedback",
        component = script.Parent.ReportPage,
        parentPage = Constants.MainPagePageKey,
    },
    {
        key = "Controls",
        title = "CoreScripts.InGameMenu.PageTitle.Controls",
        isModal = true,
        navigationDepth = 2,
        icon = if not FFlagCoreUiMigrateUIBloxToFoundation then
            Images["icons/controls/controls"]
        else
            "icons/controls/controls",
        component = script.Parent.ControlsPage,
        parentPage = Constants.MainPagePageKey,
    },
    {
        key = "AdvancedGameSettings",
        title = "CoreScripts.InGameMenu.PageTitle.GameSettings",
        isSecondaryPage = true,
        navigationDepth = 3,
        parentPage = "GameSettings",
        icon = Images["icons/menu/settings_large"],
        component = script.Parent.GameSettingsPage.AdvancedPage,
    },
    {
        key = "VRGameSettings",
        title = "CoreScripts.InGameMenu.PageTitle.VRComfortSettings",
        isSecondaryPage = true,
        navigationDepth = 3,
        parentPage = "GameSettings",
        icon = Images["icons/menu/settings_large"],
        component = script.Parent.GameSettingsPage.VRComfortSettingsPage,
    },
    {
        navigationDepth = 1,
        key = Constants.LeaveToAppPromptPageKey,
        component = script.Dialog.LeaveToAppPrompt,
    },
    {
        navigationDepth = 1,
        key = Constants.LeaveGamePromptPageKey,
        component = script.Dialog.LeaveGamePrompt,
    },
}
local v2 = {}

for i, v in ipairs(v1) do
    v.index = i
    assert(v2[v.key] == nil, (("page key %s is duplicated"):format(v.key)))

    v2[v.key] = v
end

return {pagesByIndex = v1, pagesByKey = v2}