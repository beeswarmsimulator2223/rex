-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useCommunitySession
-- Decompile time: 5.64 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local HttpService = game:GetService("HttpService")

require(Parent.Signals)

local createCommunitySessionTracker = require(Groups.Analytics.createCommunitySessionTracker)
local createInputActivityTracker = require(Groups.Analytics.createInputActivityTracker)
local getAppAttentionStore = require(Groups.Analytics.getAppAttentionStore)
local getCommunityEnterFrom = require(Groups.Analytics.getCommunityEnterFrom)
local isValidGroupId = require(Groups.Common.getGroupSduiPageConfig).isValidGroupId
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useGroupsAnalytics = require(script.Parent.useGroupsAnalytics)

local function createGetIsActive(a1, a2) -- Line: 23
    return function(a1_2) -- Line: 27; upvalues: a1 (val), a2 (val)
        local v1 = a1(a1_2)
        local v2 = if not a2 then true else a2(a1_2)

        return not v1 and v2
    end
end

return function(a1)
    -- Line: 38
    -- upvalues: useGroupsAnalytics (val), useGroupsWrapperContext (val), isValidGroupId (val), React (val)
    -- upvalues: HttpService (val), createInputActivityTracker (val), createCommunitySessionTracker (val)
    -- upvalues: getAppAttentionStore (val), getCommunityEnterFrom (val)
    -- types: a1: table
    local fireAnalyticsEvent = useGroupsAnalytics().fireAnalyticsEvent
    local getIsFocused = useGroupsWrapperContext().getIsFocused
    local groupId = a1.groupId
    local source = a1.source
    local locationTab = a1.locationTab
    local u12 = isValidGroupId(groupId)
    local v1 = {fireAnalyticsEvent, getIsFocused, groupId, source, locationTab, u12}
    local u23 = React.useMemo(
        function() -- Line: 49; upvalues: u12 (val), HttpService (upval)
            if u12 then
                return (HttpService:GenerateGUID(false))
            end

            return nil
        end,
        v1
    )
    local v2, u28 = React.useState(nil)
    local v3 = {fireAnalyticsEvent, getIsFocused, groupId, source, locationTab, u23}

    React.useEffect(
        function()
            -- Line: 55
            -- upvalues: u23 (val), createInputActivityTracker (upval), createCommunitySessionTracker (upval)
            -- upvalues: fireAnalyticsEvent (val), getAppAttentionStore (upval), getIsFocused (val), HttpService (upval)
            -- upvalues: u28 (val), groupId (val), locationTab (val), getCommunityEnterFrom (upval), source (val)
            if not u23 then
                return nil
            end

            local u2 = u23
            local u3 = false
            local u7 = createInputActivityTracker({
                clock = function() -- Line: 62
                    return DateTime.now().UnixTimestampMillis
                end,
            })
            local v1 = createCommunitySessionTracker
            local v2 = {fireEvent = fireAnalyticsEvent}
            local getIsAway = getAppAttentionStore().getIsAway
            local u14 = getIsFocused

            function v2.getIsActive(a1) -- Line: 27; upvalues: getIsAway (val), u14 (val)
                local v1 = getIsAway(a1)
                local v2 = if not u14 then true else u14(a1)

                return not v1 and v2
            end

            v2.inputActivity = u7

            function v2.newId() -- Line: 70; upvalues: u3 (ref), u2 (val), HttpService (upval)
                if u3 then
                    return HttpService:GenerateGUID(false)
                end

                u3 = true

                return u2
            end

            function v2.onSessionChange(a1) -- Line: 77; upvalues: u2 (val), u28 (upval)
                if a1 ~= u2 then
                    u28({after = u2, sessionId = a1})
                end
            end

            local u33 = v1(v2).start({
                groupId = tonumber(groupId),
                pageRoute = ("/%*"):format(locationTab),
                locationTab = locationTab,
                enterFrom = getCommunityEnterFrom(source),
            })

            return function() -- Line: 88; upvalues: u33 (val), u7 (val)
                u33()
                u7.dispose()
            end
        end,
        v3
    )

    if v2 and v2.after == u23 then
        return v2.sessionId
    end

    return u23
end