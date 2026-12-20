-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.RobuxWidget
-- Decompile time: 6.30 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local React = require(Parent.React)

require(Parent.Chrome)

local View = (require(Parent.Foundation)).View
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local RobuxPill = require(Parent.RobuxPill).RobuxPill
local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local useRobuxBalance = require(InExperienceSideSheet.Hooks.useRobuxBalance)
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local sideSheetBesideMenuPolicy = require(InExperienceSideSheet.Utils.sideSheetBesideMenuPolicy)
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)
local FFlagKeepSideSheetOpenBesideMenu = require(InExperienceSideSheet.Flags).FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = (require(InExperienceSideSheet.Flags)).FFlagSideSheetOpenPeoplePage

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: useRobuxBalance (val), useLocalization (val), FFlagKeepSideSheetOpenBesideMenu (val), React (val)
    -- upvalues: sideSheetBesideMenuPolicy (val), GetSideSheetConfigStore (val)
    -- upvalues: registerInGameMenuPeoplePageActions (val), FFlagSideSheetOpenPeoplePage (val), toggleSideSheet (val)
    -- upvalues: SidesheetAnalytics (val), AnalyticsConstants (val), View (val), RobuxPill (val)
    return React.createElement(
        View,
        {tag = "size-full-0 auto-y padding-bottom-medium", LayoutOrder = a1.layoutOrder or 1},
        {
            RobuxPill = React.createElement(
                RobuxPill,
                {
                    layoutOrder = 1,
                    isCompact = true,
                    robuxBalance = useRobuxBalance(),
                    buyButtonText = (useLocalization({buyRobux = "IAPExperience.RobuxUpsell.Action.BuyRobux"})).buyRobux,
                    onBuyActivated = React.useCallback(
                        function()
                            -- Line: 42
                            -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), sideSheetBesideMenuPolicy (upval)
                            -- upvalues: a1 (val), GetSideSheetConfigStore (upval)
                            -- upvalues: registerInGameMenuPeoplePageActions (upval)
                            -- upvalues: FFlagSideSheetOpenPeoplePage (upval), toggleSideSheet (upval)
                            -- upvalues: SidesheetAnalytics (upval), AnalyticsConstants (upval)
                            if not FFlagKeepSideSheetOpenBesideMenu
                                or sideSheetBesideMenuPolicy.shouldCloseSideSheetOnItemActivated(a1.sideSheetOpenBehavior) then
                                a1.onBuyActivated()
                                toggleSideSheet(false)
                                SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.RobuxWidget)

                                return
                            end

                            local v1 = GetSideSheetConfigStore(false)

                            if v1.getWindowShownBesideSideSheet(false) == "in_experience_shop" then
                                registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
                                return
                            end

                            if a1.onBuyActivated() == false then
                                return
                            end

                            if v1.getWindowShownBesideSideSheet(false) ~= "in_experience_shop" then
                                registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
                                v1.setWindowShownBesideSideSheet("in_experience_shop")
                            end

                            if FFlagSideSheetOpenPeoplePage then
                                v1.setDidSideSheetOpenWithPeoplePage(false)
                            end

                            registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
                        end,
                        if not FFlagKeepSideSheetOpenBesideMenu then
                            {a1.onBuyActivated}
                        else
                            {a1.onBuyActivated, a1.sideSheetOpenBehavior}
                    ),
                    ref = React.useCallback(
                        function(a1_2) -- Line: 73; upvalues: a1 (val); types: a1_2: userdata?
                            if a1_2 and a1.firstIntegrationToFocusCallback then
                                a1.firstIntegrationToFocusCallback(a1_2)
                            end
                        end,
                        {a1.firstIntegrationToFocusCallback}
                    ),
                }
            ),
        }
    )
end)