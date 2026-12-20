-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Inspiration.BuildInspirationTab
-- Decompile time: 4.49 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local CompositionTags = require(Parent.AppComposition).CompositionTags
local Foundation = require(Parent.Foundation)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local BuildNavigationParams = require(BuildExperience.utils.BuildNavigationParams)
local BuildInspirationConstants = require(script.Parent.BuildInspirationConstants)
local fetchBuildInspirationPage = require(script.Parent.fetchBuildInspirationPage)
local createBuildInspirationPageTimer = require(script.Parent.createBuildInspirationPageTimer)
local useBuildInspirationPageScope = require(script.Parent.useBuildInspirationPageScope)
local SduiPageEntryPoint = SduiSharedUtilities.SduiPageEntryPoint
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: BuildInspirationConstants (val), useTokens (val), React (val), useBuildInspirationPageScope (val)
    -- upvalues: createBuildInspirationPageTimer (val), fetchBuildInspirationPage (val), SduiPageEntryPoint (val)
    -- upvalues: AppPage (val), BuildNavigationParams (val), CompositionTags (val)
    -- types: a1: table
    local ConfigKey = BuildInspirationConstants.ConfigKey
    local v1 = useTokens()
    local u8, u9 = React.useState(a1.isActive)

    useBuildInspirationPageScope(
        ConfigKey,
        {onOpenChat = a1.onOpenChat, onOpenSeeMore = a1.onOpenSeeMore}
    )

    local useEffect = React.useEffect
    local v2 = {a1.isActive, u8}

    useEffect(
        function() -- Line: 42; upvalues: a1 (val), u8 (val), u9 (val)
            if a1.isActive and not u8 then
                u9(true)
            end
        end,
        v2
    )

    v2 = {ConfigKey, u8}
    local u29 = React.useMemo(
        function()
            -- Line: 50
            -- upvalues: u8 (val), createBuildInspirationPageTimer (upval), ConfigKey (val)
            -- upvalues: BuildInspirationConstants (upval)
            if not u8 then
                return nil
            end

            return createBuildInspirationPageTimer(ConfigKey, BuildInspirationConstants.SurfaceLoadTimeEventName, "mount")
        end,
        v2
    )
    local v3 = {u29}

    React.useEffect(
        function() -- Line: 57; upvalues: u29 (val), fetchBuildInspirationPage (upval)
            if u29 then
                fetchBuildInspirationPage(u29)
            end
        end,
        v3
    )

    v3 = {ConfigKey}
    local v4 = React.useCallback(
        function()
            -- Line: 63
            -- upvalues: createBuildInspirationPageTimer (upval), ConfigKey (val), BuildInspirationConstants (upval)
            -- upvalues: fetchBuildInspirationPage (upval)
            local v1 = createBuildInspirationPageTimer(ConfigKey, BuildInspirationConstants.SurfaceLoadTimeEventName, "refresh")
            return (fetchBuildInspirationPage(v1, true)):finally(v1.logRefreshComplete)
        end,
        v3
    )

    if u29 == nil then
        return nil
    end

    return React.createElement(
        SduiPageEntryPoint,
        {
            includeNavigationHeaderBar = false,
            appPage = AppPage.Build,
            routeName = BuildNavigationParams.BUILD_HOME_SCREEN,
            configKey = ConfigKey,
            pageTimer = u29,
            refresh = v4,
            feedTopMargin = v1.Gap.XLarge,
            layoutTag = CompositionTags.Layout.Detail,
            contentTag = CompositionTags.ContentRegion.Body,
            scrollPerformanceIntervalName = BuildInspirationConstants.ScrollPerformanceIntervalName,
        }
    )
end)