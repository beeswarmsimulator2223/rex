-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.BuildInspirationSeeMorePage
-- Decompile time: 3.08 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local CompositionTags = require(Parent.AppComposition).CompositionTags
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local createBuildInspirationPageTimer = require(script.Parent.createBuildInspirationPageTimer)
local fetchBuildInspirationSeeMorePage = require(script.Parent.fetchBuildInspirationSeeMorePage)
local getBuildInspirationSeeMorePageKey = require(script.Parent.getBuildInspirationSeeMorePageKey)
local useBuildInspirationPageScope = require(script.Parent.useBuildInspirationPageScope)
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: getBuildInspirationSeeMorePageKey (val), useBuildInspirationPageScope (val), React (val)
    -- upvalues: createBuildInspirationPageTimer (val), BuildInspirationConstants (val)
    -- upvalues: fetchBuildInspirationSeeMorePage (val), SduiPageEntryPoint (val), AppPage (val), CompositionTags (val)
    -- types: a1: table
    local sort = a1.sort
    local u4 = getBuildInspirationSeeMorePageKey(sort)

    useBuildInspirationPageScope(
        u4,
        {onOpenChat = a1.onOpenChat}
    )

    local v1 = {u4}
    local u15 = React.useMemo(
        function()
            -- Line: 30
            -- upvalues: createBuildInspirationPageTimer (upval), u4 (val), BuildInspirationConstants (upval)
            return createBuildInspirationPageTimer(u4, BuildInspirationConstants.SeeMoreSurfaceLoadTimeEventName, "mount")
        end,
        v1
    )
    local v2 = {sort, u15}

    React.useEffect(
        function() -- Line: 38; upvalues: fetchBuildInspirationSeeMorePage (upval), sort (val), u15 (val)
            fetchBuildInspirationSeeMorePage(sort, u15)
        end,
        v2
    )

    return React.createElement(
        SduiPageEntryPoint,
        {
            includeNavigationHeaderBar = true,
            appPage = AppPage.Build,
            routeName = BuildInspirationConstants.SeeMoreScreen,
            configKey = u4,
            pageTimer = u15,
            refresh = React.useCallback(
                function()
                    -- Line: 42
                    -- upvalues: createBuildInspirationPageTimer (upval), u4 (val), BuildInspirationConstants (upval)
                    -- upvalues: fetchBuildInspirationSeeMorePage (upval), sort (val)
                    local v1 = createBuildInspirationPageTimer(u4, BuildInspirationConstants.SeeMoreSurfaceLoadTimeEventName, "refresh")
                    return (fetchBuildInspirationSeeMorePage(sort, v1, true)):finally(v1.logRefreshComplete)
                end,
                {u4, sort}
            ),
            onCloseActivated = a1.onClose,
            layoutTag = CompositionTags.Layout.Detail,
            contentTag = CompositionTags.ContentRegion.Body,
            scrollPerformanceIntervalName = BuildInspirationConstants.SeeMoreScrollPerformanceIntervalName,
        }
    )
end)