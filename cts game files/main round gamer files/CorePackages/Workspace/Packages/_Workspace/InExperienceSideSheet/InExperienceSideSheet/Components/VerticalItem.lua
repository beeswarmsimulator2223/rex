-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.VerticalItem
-- Decompile time: 7.73 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent

require(Parent.Chrome)

local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local AnalyticsConstants = require(InExperienceSideSheet.Analytics.AnalyticsConstants)
local SidesheetAnalytics = require(InExperienceSideSheet.Analytics.SidesheetAnalytics)
local Constants = require(InExperienceSideSheet.Common.Constants)
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local closePeoplePageOpenedWithSideSheet = require(InExperienceSideSheet.Utils.closePeoplePageOpenedWithSideSheet)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local sideSheetBesideMenuPolicy = require(InExperienceSideSheet.Utils.sideSheetBesideMenuPolicy)
local toggleSideSheet = require(InExperienceSideSheet.Utils.toggleSideSheet)
local Flags = require(InExperienceSideSheet.Flags)
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu
local FFlagSideSheetOpenPeoplePage = Flags.FFlagSideSheetOpenPeoplePage

local function isIntegrationShownBesideSideSheet(a1)
    -- Line: 41
    -- upvalues: GetSideSheetConfigStore (val), FFlagSideSheetOpenPeoplePage (val), Constants (val)
    -- types: a1: string?
    if a1 == nil then
        return false
    end

    local v1 = GetSideSheetConfigStore(false)

    if v1.getWindowShownBesideSideSheet(false) == a1 then
        return true
    end

    local v2 = FFlagSideSheetOpenPeoplePage

    if v2 then
        v2 = false

        if a1 == Constants.IntegrationIds.People then
            v2 = v1.getIsPeoplePageOpen(false)
        end
    end

    return v2
end

local function activateBesideSideSheet(a1, a2, a3)
    -- Line: 55
    -- upvalues: GetSideSheetConfigStore (val), FFlagSideSheetOpenPeoplePage (val), Constants (val)
    -- upvalues: sideSheetBesideMenuPolicy (val), registerInGameMenuPeoplePageActions (val)
    -- types: a1: string?, a3: function
    local v1, v2

    if a1 ~= nil then
        v2 = GetSideSheetConfigStore(false)

        if v2.getWindowShownBesideSideSheet(false) ~= a1 then
            v1 = FFlagSideSheetOpenPeoplePage

            if v1 then
                v1 = false

                if a1 == Constants.IntegrationIds.People then
                    v1 = v2.getIsPeoplePageOpen(false)
                end
            end
        else
            v1 = true
        end
    else
        v1 = false
    end

    if v1 then
        if sideSheetBesideMenuPolicy.isWindowBesideSideSheet(a2) then
            registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()
            return
        end

        registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()

        return
    end

    v1 = GetSideSheetConfigStore(false)

    if FFlagSideSheetOpenPeoplePage then
        v1.setDidSideSheetOpenWithPeoplePage(false)
    end

    registerInGameMenuPeoplePageActions.closeWindowShownBesideSideSheet()

    v2 = sideSheetBesideMenuPolicy.isWindowBesideSideSheet(a2)

    if v2 then
        v1.setWindowShownBesideSideSheet(a1)
    end

    a3()

    if v2 then
        registerInGameMenuPeoplePageActions.closeMenuShownBesideSideSheet()
    end
end

local function activateAndCloseSideSheet(a1)
    -- Line: 91
    -- upvalues: FFlagSideSheetOpenPeoplePage (val), closePeoplePageOpenedWithSideSheet (val), toggleSideSheet (val)
    -- upvalues: SidesheetAnalytics (val), AnalyticsConstants (val)
    -- types: a1: function
    a1()

    if FFlagSideSheetOpenPeoplePage then
        closePeoplePageOpenedWithSideSheet()
    end

    toggleSideSheet(false)
    SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.ItemSelected)
end

return React.memo(function(a1)
    -- Line: 100
    -- upvalues: React (val), FFlagKeepSideSheetOpenBesideMenu (val), sideSheetBesideMenuPolicy (val)
    -- upvalues: activateBesideSideSheet (val), FFlagSideSheetOpenPeoplePage (val)
    -- upvalues: closePeoplePageOpenedWithSideSheet (val), toggleSideSheet (val), SidesheetAnalytics (val)
    -- upvalues: AnalyticsConstants (val), View (val), Text (val)
    -- types: a1: table
    local v1
    local useCallback = React.useCallback
    local v2 = if not FFlagKeepSideSheetOpenBesideMenu then
        {a1.onActivated}
    else
        {a1.onActivated, a1.sideSheetOpenBehavior}
    local v3 = useCallback(
        function()
            -- Line: 102
            -- upvalues: FFlagKeepSideSheetOpenBesideMenu (upval), sideSheetBesideMenuPolicy (upval), a1 (val)
            -- upvalues: activateBesideSideSheet (upval), FFlagSideSheetOpenPeoplePage (upval)
            -- upvalues: closePeoplePageOpenedWithSideSheet (upval), toggleSideSheet (upval), SidesheetAnalytics (upval)
            -- upvalues: AnalyticsConstants (upval)
            if FFlagKeepSideSheetOpenBesideMenu
                and not sideSheetBesideMenuPolicy.shouldCloseSideSheetOnItemActivated(a1.sideSheetOpenBehavior) then
                activateBesideSideSheet(a1.integrationId, a1.sideSheetOpenBehavior, a1.onActivated)
                return
            end

            a1.onActivated()

            if FFlagSideSheetOpenPeoplePage then
                closePeoplePageOpenedWithSideSheet()
            end

            toggleSideSheet(false)
            SidesheetAnalytics.logSidesheetClosed(AnalyticsConstants.Source.ItemSelected)
        end,
        v2
    )
    local u17 = React.useRef(nil)
    local useCallback_2 = React.useCallback
    local v4 = {a1.firstIntegrationToFocusCallback}
    v2 = useCallback_2(
        function(a1_2) -- Line: 119; upvalues: u17 (val), a1 (val); types: a1_2: userdata?
            u17.current = a1_2

            if a1_2 and a1.firstIntegrationToFocusCallback then
                a1.firstIntegrationToFocusCallback(a1_2)
            end
        end,
        v4
    )
    local createElement = React.createElement
    local v5 = {
        tag = "row align-y-center gap-none size-full-1000 padding-left-xsmall radius-medium",
        LayoutOrder = a1.layoutOrder,
        onActivated = v3,
    }

    if not a1.disableGamepadDirections then
        v1 = nil
    else
        v1 = {
            NextSelectionRight = if not a1.disableGamepadDirections.right then nil else u17,
        }
        v1.NextSelectionLeft = if not a1.disableGamepadDirections.left then nil else u17
    end

    v5.selection = v1
    v5.ref = v2

    return createElement(
        View,
        v5,
        {
            IconContainer = React.createElement(
                View,
                {tag = "align-x-center align-y-center size-1000", LayoutOrder = 1},
                {Icon = a1.icon({visible = true})}
            ),
            Label = React.createElement(
                Text,
                {
                    LayoutOrder = 2,
                    tag = "auto-xy padding-x-small text-label-medium text-align-x-left text-truncate-split content-emphasis",
                    Text = a1.label,
                }
            ),
        }
    )
end)