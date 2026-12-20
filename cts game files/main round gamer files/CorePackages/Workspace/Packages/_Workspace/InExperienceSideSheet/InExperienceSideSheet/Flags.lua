-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Flags
-- Decompile time: 0.87 ms

local Parent = (script:FindFirstAncestor("InExperienceSideSheet")).Parent
local SharedFlags = require(Parent.SharedFlags)

return {
    FIntSideSheetLoadBehavior = require(script.FIntSideSheetLoadBehavior),
    FFlagClosePeoplePageWhenNoRoomBesideSideSheet = require(script.FFlagClosePeoplePageWhenNoRoomBesideSideSheet),
    FFlagDeferPeoplePageContentsBesideSideSheet = SharedFlags.FFlagDeferPeoplePageContentsBesideSideSheet,
    FFlagSideSheetEmphasizeLeave = require(script.FFlagSideSheetEmphasizeLeave),
    FFlagSideSheetFullWidthScrollView = require(script.FFlagSideSheetFullWidthScrollView),
    FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu,
    FFlagMoveTraversalButtonToSideSheet = SharedFlags.FFlagMoveTraversalButtonToSideSheet,
    FFlagSideSheetOpenPeoplePage = SharedFlags.FFlagSideSheetOpenPeoplePage,
    FFlagSideSheetOpenPeoplePageRestoreChat = game:DefineFastFlag("SideSheetOpenPeoplePageRestoreChat2", false),
    FFlagPioneerLogoutButtonLabel = game:DefineFastFlag("PioneerLogoutButtonLabel", false),
    FFlagPioneerSwitchServerNextToRespawn = game:DefineFastFlag("PioneerSwitchServerNextToRespawn", false),
}