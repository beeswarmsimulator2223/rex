-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet
-- Decompile time: 12.28 ms

local v1
local Parent = script.Parent

require(Parent.Chrome)
require(Parent.Signals)

local createLazyComponent = require(Parent.RoactUtils).Components.createLazyComponent
local toggleSideSheet = require(script.Utils.toggleSideSheet)
local getSideSheetVisibility = require(script.Utils.getSideSheetVisibility)
local registerInGameMenuPeoplePageActions = require(script.Utils.registerInGameMenuPeoplePageActions)
local registerSideSheetIntegrations = require(script.Utils.registerSideSheetIntegrations)
local setIsRespawnEnabled = require(script.Utils.setIsRespawnEnabled)
local Enums = require(script.Common.Enums)
local Constants = require(script.Common.Constants)
local Flags = require(script.Flags)
local scheduleSideSheetCreation = require(script.Utils.scheduleSideSheetCreation)
local SideSheet = if not (Flags.FIntSideSheetLoadBehavior
    == Constants.SideSheetLoadBehavior.Startup) then
    nil
else
    require(script.SideSheet)
local AccountUpsell = if not v1 then
    createLazyComponent(function() -- Line: 22
        return require(script.Components.AccountUpsell)
    end)
else
    require(script.Components.AccountUpsell)

return {
    Enums = Enums,
    Constants = Constants,
    Analytics = require(script.Analytics.AnalyticsConstants),
    Flags = Flags,
    SideSheet = SideSheet,
    SideSheetTraversalButton = if not Flags.FFlagMoveTraversalButtonToSideSheet then
        nil
    else
        require(script.Components.SideSheetTraversalButton),
    AccountUpsell = AccountUpsell,
    RobuxWidget = createLazyComponent(function() -- Line: 252
        return require(script.RobuxWidget)
    end),
    createSideSheet = function(a1, a2, a3) -- Line: 92
        return require(script.SideSheet).createSideSheet(a1, a2, a3)
    end,
    scheduleSideSheetCreation = scheduleSideSheetCreation,
    toggleSideSheet = toggleSideSheet,
    getDidSideSheetOpenWithPeoplePage = function(a1) -- Line: 100
        return require(script.Utils.getDidSideSheetOpenWithPeoplePage)(a1)
    end,
    setDidSideSheetOpenWithPeoplePage = function(a1) -- Line: 104; types: a1: boolean
        require(script.Stores.GetSideSheetConfigStore)(false).setDidSideSheetOpenWithPeoplePage(a1)
    end,
    getHasRoomForPeoplePage = function(a1, a2) -- Line: 108; upvalues: Flags (val); types: a2: number?
        if Flags.FFlagKeepSideSheetOpenBesideMenu then
            return require(script.Utils.getHasRoomForPeoplePage)(a1, a2)
        end

        return require(script.Utils.getHasRoomForPeoplePage)()
    end,
    getIsPeoplePageOpen = function(a1) -- Line: 116
        return require(script.Utils.getIsPeoplePageOpen)(a1)
    end,
    getSideSheetAnimationDuration = function() -- Line: 120
        return require(script.Utils.getSideSheetAnimationDuration)()
    end,
    useDeferUntilSideSheetSettled = function(a1, a2) -- Line: 124; types: a1: boolean, a2: boolean
        return require(script.Hooks.useDeferUntilSideSheetSettled)(a1, a2)
    end,
    getSideSheetDrawerWidth = function(a1) -- Line: 128
        return require(script.Utils.getSideSheetDrawerWidth)(a1)
    end,
    getSideSheetMenuPageHeight = function(a1, a2) -- Line: 132; types: a1: number, a2: number
        return require(script.Utils.getSideSheetMenuPageHeight)(a1, a2)
    end,
    getSideSheetMenuPageWidth = function(a1, a2, a3) -- Line: 136; types: a1: number, a2: number, a3: number
        return require(script.Utils.getSideSheetMenuPageWidth)(a1, a2, a3)
    end,
    getSideSheetVisibility = getSideSheetVisibility,
    registerInGameMenuPeoplePageActions = registerInGameMenuPeoplePageActions,
    registerSideSheetIntegrations = registerSideSheetIntegrations,
    setupInGameMenuPeoplePageActions = function(a1) -- Line: 140; types: a1: table
        require(script.Utils.setupInGameMenuPeoplePageActions)(a1)
    end,
    setupPeoplePageOpenTracking = function(a1) -- Line: 144; types: a1: table
        require(script.Utils.setupPeoplePageOpenTracking)(a1)
    end,
    closePeoplePageWhenNoRoomBesideSideSheet = function(a1) -- Line: 148; types: a1: number
        return require(script.Utils.closePeoplePageWhenNoRoomBesideSideSheet)(a1)
    end,
    doesMenuPageCloseSideSheet = function(a1) -- Line: 152; types: a1: string?
        return require(script.Utils.doesMenuPageCloseSideSheet)(a1)
    end,
    doesMenuStayOpenAloneOnSideSheetRelease = function(a1, a2, a3) -- Line: 156; types: a1: boolean, a2: string?, a3: number?
        return require(script.Utils.sideSheetBesideMenuPolicy).doesMenuStayOpenAloneOnSideSheetRelease(a1, a2, a3)
    end,
    getAreaBesideSideSheet = function(a1, a2, a3) -- Line: 168; upvalues: Flags (val); types: a1: number, a2: number
        if Flags.FFlagKeepSideSheetOpenBesideMenu then
            return require(script.Utils.sideSheetBesideMenuPolicy).getAreaBesideSideSheet(a1, a2, a3)
        end

        return require(script.Utils.sideSheetBesideMenuPolicy).getAreaBesideSideSheet(a1, a2)
    end,
    getBesideSideSheetWindowArea = function(a1) -- Line: 176; upvalues: Flags (val)
        if Flags.FFlagKeepSideSheetOpenBesideMenu then
            return require(script.Utils.sideSheetBesideMenuPolicy).getBesideSideSheetWindowArea(a1)
        end

        return require(script.Utils.sideSheetBesideMenuPolicy).getBesideSideSheetWindowArea()
    end,
    getClaimedWindowAreaBesideSideSheet = function(a1, a2) -- Line: 184; upvalues: Parent (val); types: a1: string
        return require(Parent.InExperienceSideSheetStore.getClaimedWindowAreaBesideSideSheet)(a1, a2)
    end,
    getWindowPositionBesideSideSheet = function(a1, a2, a3, a4) -- Line: 188; types: a2: Vector2, a3: userdata, a4: userdata
        return require(script.Utils.sideSheetBesideMenuPolicy).getWindowPositionBesideSideSheet(a1, a2, a3, a4)
    end,
    getWindowShownBesideSideSheet = function(a1) -- Line: 214; upvalues: Parent (val)
        return require(Parent.InExperienceSideSheetStore.windowShownBesideSideSheet).getWindowShownBesideSideSheet(a1)
    end,
    isWindowBesideSideSheet = function(a1) -- Line: 202
        return require(script.Utils.sideSheetBesideMenuPolicy).isWindowBesideSideSheet(a1)
    end,
    getIsMenuShownBesideSideSheet = function(a1) -- Line: 206
        return require(script.Stores.GetSideSheetConfigStore)(a1).getIsMenuShownBesideSideSheet(a1)
    end,
    setIsMenuShownBesideSideSheet = function(a1) -- Line: 210; types: a1: boolean
        require(script.Stores.GetSideSheetConfigStore)(false).setIsMenuShownBesideSideSheet(a1)
    end,
    setWindowShownBesideSideSheet = function(a1) -- Line: 218; upvalues: Parent (val); types: a1: string?
        require(Parent.InExperienceSideSheetStore.windowShownBesideSideSheet).setWindowShownBesideSideSheet(a1)
    end,
    setupMenuBesideSideSheet = function(a1) -- Line: 222; types: a1: table
        require(script.Utils.setupMenuBesideSideSheet)(a1)
    end,
    setIsRespawnEnabled = setIsRespawnEnabled,
    logSidesheetClosed = function(a1) -- Line: 226; types: a1: string
        require(script.Analytics.SidesheetAnalytics).logSidesheetClosed(a1)
    end,
    shouldDismissPairedSideSheetAfterInvite = function(a1, a2, a3) -- Line: 230; types: a1: boolean, a2: boolean, a3: boolean
        return require(script.Utils.shouldDismissPairedSideSheetAfterInvite)(a1, a2, a3)
    end,
    ["jest.config"] = script["jest.config"],
}