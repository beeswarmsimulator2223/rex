-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Badges.Badges.BadgesSeeAllPage.BadgesSeeAllPage
-- Decompile time: 2.34 ms

local Badges = script:FindFirstAncestor("Badges")
local Parent = Badges.Parent

require(Parent.Navigation)

local React = require(Parent.React)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local CompositionTags = require(Parent.AppComposition).CompositionTags
local FFlagSplitPaneBadgesSeeAllSupportRegion = require(Parent.SharedFlags).FFlagSplitPaneBadgesSeeAllSupportRegion
local PaneHostContext = if not FFlagSplitPaneBadgesSeeAllSupportRegion then
    nil
else
    require(Parent.SplitPane).PaneHostContext
local fetchBadgesSeeAllPageIfNeeded = require(Badges.BadgesSeeAllPage.fetchBadgesSeeAllPageIfNeeded)
local getBadgesSeeAllPageKey = require(Badges.BadgesSeeAllPage.getBadgesSeeAllPageKey)

local function getFromPropsOrNavigationParams(a1, a2) -- Line: 36; types: a1: table, a2: string
    return a1[a2] or a1.navigation and a1.navigation.getParam(a2)
end

return React.memo(function(a1)
    -- Line: 40
    -- upvalues: getBadgesSeeAllPageKey (val), useLocalization (val), FFlagSplitPaneBadgesSeeAllSupportRegion (val)
    -- upvalues: React (val), PaneHostContext (val), SduiLoadTimer (val), fetchBadgesSeeAllPageIfNeeded (val)
    -- upvalues: SduiPageEntryPoint (val), CompositionTags (val)
    -- types: a1: table
    local universeId = a1.universeId

    if not universeId then
        universeId = a1.navigation

        if universeId then
            universeId = a1.navigation.getParam("universeId")
        end
    end

    local v1 = getBadgesSeeAllPageKey(universeId)
    local v2 = useLocalization({pageTitle = "CommonUI.Features.Label.Badges"})
    local v3 = if not FFlagSplitPaneBadgesSeeAllSupportRegion then
        nil
    else
        React.useContext(PaneHostContext)
    local v4 = {v1}
    local u28 = React.useMemo(
        function() -- Line: 48; upvalues: a1 (val), SduiLoadTimer (upval)
            return a1.pageTimer or a1.navigation and a1.navigation.getParam("pageTimer")
                or SduiLoadTimer.createLoadTimer("BadgesSeeAll")
        end,
        v4
    )
    local v5 = {universeId, u28}

    React.useEffect(
        function() -- Line: 53; upvalues: universeId (val), fetchBadgesSeeAllPageIfNeeded (upval), u28 (val)
            if universeId then
                fetchBadgesSeeAllPageIfNeeded(universeId, u28)
            end
        end,
        v5
    )

    v5 = {universeId}
    local v6 = React.useCallback(
        function()
            -- Line: 59
            -- upvalues: universeId (val), SduiLoadTimer (upval), fetchBadgesSeeAllPageIfNeeded (upval)
            if universeId then
                local BadgesSeeAll = SduiLoadTimer.createLoadTimer("BadgesSeeAll")
                BadgesSeeAll.start("refresh")
                fetchBadgesSeeAllPageIfNeeded(universeId, BadgesSeeAll, true)
            end
        end,
        v5
    )

    if universeId == nil then
        return nil
    end

    local createElement = React.createElement
    local v7 = {appPage = "BadgesSeeAll", includeNavigationHeaderBar = true, configKey = v1, pageTimer = u28}
    v7.navButtonType = if not FFlagSplitPaneBadgesSeeAllSupportRegion then
        nil
    else
        if v3 == nil then nil else if not v3.isHostCloseVisible then nil else "none"
    v7.pageTitle = v2.pageTitle
    v7.refresh = v6
    v7.contentTag = CompositionTags.ContentRegion.Body

    return createElement(SduiPageEntryPoint, v7)
end)