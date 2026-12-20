-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Hooks.useUserProfilesFetch
-- Decompile time: 26.46 ms

local UserProfiles = script:FindFirstAncestor("UserProfiles")
local Parent = UserProfiles.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local setupFireDiag = require(UserProfiles.Analytics.setupFireDiag)
local EventNames = require(UserProfiles.Analytics.EventNames)
local UserProfilesAnalytics = require(UserProfiles.Analytics.UserProfilesAnalytics)
local SocialCommon = require(Parent.SocialCommon)
local getDeepValue = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local useApolloAutoRetry = SocialCommon.Hooks.useApolloAutoRetry
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local useEffectOnMount = RoactUtils.Hooks.useEffectOnMount
local useQuery = (require(Parent.ApolloClient)).useQuery
local u54 = game:DefineFastFlag("UserProfilesEnableRetries", false)
local FFlagUserProfilesLogCancelledRequests = require(UserProfiles.Flags.FFlagUserProfilesLogCancelledRequests)
local FFlagUserProfilesLogErrorCodes = require(UserProfiles.Flags.FFlagUserProfilesLogErrorCodes)
local u68 = game:DefineFastInt("UserProfileDefaultRetryCount", 2)

return function(a1)
    -- Line: 28
    -- upvalues: React (val), Cryo (val), useQuery (val), u54 (val), useApolloAutoRetry (val), u68 (val)
    -- upvalues: FFlagUserProfilesLogCancelledRequests (val), setupFireDiag (val), UserProfilesAnalytics (val)
    -- upvalues: useEffectOnMount (val), EventNames (val), useEffectOnce (val), FFlagUserProfilesLogErrorCodes (val)
    -- upvalues: getDeepValue (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.userIds}
    local v2 = useMemo(
        function() -- Line: 34; upvalues: Cryo (upval), a1 (val)
            return Cryo.List.filter(
                a1.userIds,
                function(a1) -- Line: 35
                    return tonumber(a1) ~= nil
                end
            )
        end,
        v1
    )
    v1 = useQuery(
        a1.query,
        {errorPolicy = "all", skip = #v2 == 0 or a1.skip, variables = {userIds = v2}}
    )
    local u39 = v1

    if u54 then
        u39 = useApolloAutoRetry(
            v1,
            {
                retryCount = if not a1.overrideRetryCount then u68 else a1.overrideRetryCount,
            }
        )
    end

    local u47 = React.useRef(u39.loading or u39.isRetrying)

    if FFlagUserProfilesLogCancelledRequests then
        local loading_2 = u39.loading or u39.isRetrying
        u47.current = loading_2
    end

    local u58 = React.useMemo(
        function() -- Line: 64; upvalues: setupFireDiag (upval), UserProfilesAnalytics (upval)
            return setupFireDiag({analytics = {Diag = UserProfilesAnalytics.Diag}})
        end,
        {}
    )
    local u63 = React.useRef(DateTime.now())

    useEffectOnMount(function() -- Line: 74; upvalues: u63 (val), u58 (val), EventNames (upval)
        u63.current = DateTime.now()
        u58(EventNames.UserProfilesRequestBegin)
    end)

    if u54 then
        local v3
        useEffectOnce(
            function()
                -- Line: 80
                -- upvalues: u63 (val), u58 (val), EventNames (upval), UserProfilesAnalytics (upval)
                -- upvalues: FFlagUserProfilesLogErrorCodes (upval), getDeepValue (upval), u39 (ref)
                if u63.current then
                    local v1 = DateTime.now().UnixTimestampMillis
                        - u63.current.UnixTimestampMillis
                    u58(EventNames.UserProfilesRequestFail)
                    UserProfilesAnalytics.Diag:reportStats(EventNames.UserProfilesRequestFailDuration, v1)

                    if FFlagUserProfilesLogErrorCodes then
                        local v2 = getDeepValue(u39, "error.graphQLErrors")

                        if v2 then
                            local v3 = v2[1] or {}
                            local v4 = getDeepValue(v3, "extensions.status")

                            u58(
                                EventNames.UserProfilesErrorCode,
                                {status = v4}
                            )
                        end
                    end
                end
            end,
            u39.error
        )

        if not FFlagUserProfilesLogCancelledRequests then
            v3 = false

            if u39.loading == false then
                v3 = u39.isRetrying == false
            end
        else
            v3 = not u47.current
        end

        useEffectOnce(
            function()
                -- Line: 101
                -- upvalues: u63 (val), u39 (ref), u58 (val), EventNames (upval), UserProfilesAnalytics (upval)
                -- upvalues: FFlagUserProfilesLogErrorCodes (upval), getDeepValue (upval)
                if u63.current then
                    local v1 = DateTime.now().UnixTimestampMillis
                        - u63.current.UnixTimestampMillis

                    if u39.data and u39.retryCount == 0 then
                        u58(EventNames.UserProfilesRequestSuccess)
                        UserProfilesAnalytics.Diag:reportStats(EventNames.UserProfilesRequestSuccessDuration, v1)

                        return
                    end

                    if u39.data then
                        u58(EventNames.UserProfilesRequestSuccessAfterRetry)
                        UserProfilesAnalytics.Diag:reportStats(EventNames.UserProfilesRequestSuccessAfterRetry, v1)

                        return
                    end

                    u58(EventNames.UserProfilesRequestFailAfterRetry)
                    UserProfilesAnalytics.Diag:reportStats(EventNames.UserProfilesRequestFailAfterRetryDuration, v1)

                    if FFlagUserProfilesLogErrorCodes then
                        local v2 = getDeepValue(u39, "error.graphQLErrors")

                        if v2 then
                            local v3 = v2[1] or {}
                            local v4 = getDeepValue(v3, "extensions.status")

                            u58(
                                EventNames.UserProfilesErrorCode,
                                {status = v4}
                            )
                        end
                    end
                end
            end,
            v3
        )
    end

    if FFlagUserProfilesLogCancelledRequests then
        React.useEffect(
            function() -- Line: 144; upvalues: u47 (val), u58 (val), EventNames (upval)
                return function() -- Line: 145; upvalues: u47 (upval), u58 (upval), EventNames (upval)
                    if u47.current then
                        u58(EventNames.UserProfilesUnmountEarly)
                    end
                end
            end,
            {}
        )
    end

    return u39
end