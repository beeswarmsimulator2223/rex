-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Components.SetAliasModal.SetAliasModalContainer
-- Decompile time: 5.35 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local FFlagUserProfilePlatformProfile = (require(Parent.SharedFlags)).FFlagUserProfilePlatformProfile
local SocialStopwatch = require(Parent.SocialStopwatch)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local RoactUtils = require(Parent.RoactUtils)
local dependencies = require(Parent_2.dependencies)
local SetAliasModal = require(script.Parent.SetAliasModal)
local Constants = require(Parent_2.Common.Constants)
local Analytics = require(Parent_2.Analytics)
local EventNames = Analytics.EventNames
local useAnalytics = Analytics.useAnalytics
local LoadingStages = SocialLuaAnalytics.Analytics.Enums.LoadingStages
local React = dependencies.React
local NetworkingAliases = dependencies.NetworkingAliases
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local useSelector = dependencies.Hooks.useSelector
local useDispatch = dependencies.Hooks.useDispatch
local useEffectOnMount = dependencies.Hooks.useEffectOnMount
local useUserProfilesFetch = dependencies.UserProfiles.Hooks.useUserProfilesFetch
local userProfilesBasicNamesByUserIds = if not FFlagUserProfilePlatformProfile then
    dependencies.UserProfiles.Queries.userProfilesAllNamesByUserIds
else
    dependencies.UserProfiles.Queries.userProfilesBasicNamesByUserIds
local writeNamesQuery = dependencies.UserProfiles.Mutations.writeNamesQuery
local useEffectOnce = RoactUtils.Hooks.useEffectOnce

return function(a1)
    -- Line: 50
    -- upvalues: useDispatch (val), Constants (val), React (val), useUserProfilesFetch (val)
    -- upvalues: userProfilesBasicNamesByUserIds (val), useAnalytics (val), useSelector (val), getDeepValue (val)
    -- upvalues: useEffectOnMount (val), EventNames (val), SocialStopwatch (val), LoadingStages (val)
    -- upvalues: useEffectOnce (val), NetworkingAliases (val), writeNamesQuery (val), SetAliasModal (val)
    local u2 = useDispatch()
    local u7 = a1.navigation.getParam(Constants.PROFILE_USER_ID)
    local u11, u12 = React.useState(false)
    local u18 = useUserProfilesFetch({userIds = {u7}, query = userProfilesBasicNamesByUserIds})
    local u20 = useAnalytics()
    local v1 = useSelector(function(a1) -- Line: 60; types: a1: table
        return a1.ScreenSize
    end)
    local v2 = getDeepValue(u18, "data.userProfiles") or {}
    local u31 = v2[1]

    if not u31 then
        u31 = {}
    end

    local v3 = getDeepValue(u31, "names.alias")
    local v4 = getDeepValue(u31, "names.displayName")

    useEffectOnMount(function() -- Line: 70; upvalues: u20 (val), EventNames (upval)
        if u20 then
            u20.fireAnalyticsEvent(EventNames.CustomizeNameModalOpened)
        end
    end)

    React.useEffect(
        function()
            -- Line: 76
            -- upvalues: SocialStopwatch (upval), u20 (val), EventNames (upval), LoadingStages (upval)
            local v1 = SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.CustomizeNameOpened)
            u20.fireAnalyticsEvent(
                EventNames.CustomizeNameLoadingStage,
                {status = LoadingStages.Fetching, statValue = v1 and v1.timeElapsed}
            )

            return function() -- Line: 83; upvalues: SocialStopwatch (upval)
                SocialStopwatch.Stopwatch.stop(SocialStopwatch.Events.CustomizeNameOpened)
            end
        end,
        {}
    )

    local data = u18.data or u18.error
    useEffectOnce(
        function()
            -- Line: 88
            -- upvalues: SocialStopwatch (upval), u20 (val), EventNames (upval), u18 (val), LoadingStages (upval)
            local v1 = SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.CustomizeNameOpened)
            local fireAnalyticsEvent = u20.fireAnalyticsEvent
            local CustomizeNameLoadingStage = EventNames.CustomizeNameLoadingStage
            local v2 = {}
            local Done = if not u18.data then LoadingStages.Failed else LoadingStages.Done
            v2.status = Done
            v2.statValue = v1 and v1.timeElapsed

            fireAnalyticsEvent(CustomizeNameLoadingStage, v2)
        end,
        data
    )

    return React.createElement(
        SetAliasModal,
        {
            screenSize = v1,
            alias = v3,
            displayName = v4,
            cancelOnActivated = function() -- Line: 96; upvalues: a1 (val)
                a1.navigation.pop()
            end,
            saveOnActivated = function(a1_2)
                -- Line: 100
                -- upvalues: u2 (val), NetworkingAliases (upval), u7 (val), getDeepValue (upval), u12 (val), u20 (val)
                -- upvalues: EventNames (upval), writeNamesQuery (upval), u18 (val)
                -- upvalues: userProfilesBasicNamesByUserIds (upval), u31 (val), a1 (val)
                -- types: a1_2: string
                local v1 = u7
                return (u2((NetworkingAliases.SetUserTag.API(v1, a1_2)))):andThen(function(a1_3)
                    -- Line: 101
                    -- upvalues: getDeepValue (upval), u12 (upval), u20 (upval), EventNames (upval), a1_2 (val)
                    -- upvalues: writeNamesQuery (upval), u18 (upval), userProfilesBasicNamesByUserIds (upval)
                    -- upvalues: u7 (upval), u31 (upval), a1 (upval)
                    if getDeepValue(a1_3, "responseBody.status") == "Moderated" then
                        u12(true)

                        if u20 then
                            u20.fireAnalyticsEvent(
                                EventNames.CustomizeNameSaveAttemptInvalidInput,
                                {alias = a1_2}
                            )
                        end

                        return
                    end

                    if u20 then
                        u20.fireAnalyticsEvent(
                            EventNames.CustomizeNameSaved,
                            {alias = a1_2}
                        )
                    end

                    writeNamesQuery({
                        client = u18.client,
                        query = userProfilesBasicNamesByUserIds,
                        userId = u7,
                        names = {
                            alias = a1_2,
                            contactName = getDeepValue(u31, "names.contactName"),
                            displayName = getDeepValue(u31, "names.displayName"),
                            username = getDeepValue(u31, "names.username"),
                        },
                    })

                    a1.navigation.pop()
                end)
            end,
            hasSaveAliasError = u11,
            onTextChanged = function() -- Line: 133; upvalues: u11 (val), u12 (val)
                if u11 then
                    u12(false)
                end
            end,
            isLoading = u18.loading,
        }
    )
end