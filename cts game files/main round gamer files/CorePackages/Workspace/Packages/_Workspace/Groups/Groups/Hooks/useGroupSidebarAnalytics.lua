-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Hooks.useGroupSidebarAnalytics
-- Decompile time: 5.24 ms

local HttpService = game:GetService("HttpService")
local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local GroupSidebarContext = require(Groups.Contexts.GroupSidebarContext)
local EventNames = require(Groups.Analytics.EventNames)
local useGroupsAnalytics = require(Groups.Hooks.useGroupsAnalytics)

require(Groups.Stores.createGroupSidebarState)

local function createSidebarAnalytics(a1, a2) -- Line: 14; upvalues: EventNames (val), HttpService (val)
    local function entrypoint(a1_2, a2) -- Line: 15; upvalues: a1 (val); types: a1_2: string, a2: string
        return {
            groupId = tonumber(a1_2),
            entrypointImpressionId = a2,
            sessionId = a1.sessionId(),
        }
    end

    local function click(a1_2, a2_2, a3) -- Line: 18; upvalues: a2 (val), a1 (val); types: a2_2: string, a3: string
        a2(
            a1_2,
            {groupId = tonumber(a2_2), clickTargetId = a3, sessionId = a1.sessionId()}
        )
    end

    return {
        pageShown = function() -- Line: 23; upvalues: a1 (val), a2 (val), EventNames (upval)
            if a1.exposePage() then
                a2(
                    EventNames.CommunitySidebarPageExposure,
                    {sessionId = a1.sessionId()}
                )
            end
        end,
        sessionStarted = function() -- Line: 29; upvalues: a1 (val), a2 (val), EventNames (upval)
            local v1 = a1.startSession()

            if v1 then
                a2(EventNames.CommunitySidebarSessionStart, v1)
            end
        end,
        sessionEnded = function() -- Line: 35; upvalues: a1 (val), a2 (val), EventNames (upval)
            local v1 = a1.endSession()

            if v1 then
                a2(EventNames.CommunitySidebarSessionEnd, v1)
            end
        end,
        exploreClicked = function() -- Line: 42; upvalues: a2 (val), EventNames (upval), a1 (val)
            a2(
                EventNames.CommunitySidebarExploreClicked,
                {sessionId = a1.sessionId()}
            )
        end,
        searchClicked = function() -- Line: 46; upvalues: a2 (val), EventNames (upval), a1 (val)
            a2(
                EventNames.CommunitySidebarSearchClicked,
                {sessionId = a1.sessionId()}
            )
        end,
        createClicked = function() -- Line: 50; upvalues: a2 (val), EventNames (upval), a1 (val)
            a2(
                EventNames.CommunitySidebarCreateClicked,
                {sessionId = a1.sessionId()}
            )
        end,
        communityShown = function(a1_2, a2_2)
            -- Line: 54
            -- upvalues: a2 (val), EventNames (upval), a1 (val)
            -- types: a1_2: string, a2_2: string
            a2(
                EventNames.CommunitySidebarEntrypointExposure,
                {
                    groupId = tonumber(a1_2),
                    entrypointImpressionId = a2_2,
                    sessionId = a1.sessionId(),
                }
            )
        end,
        communityClicked = function(a1_2)
            -- Line: 59
            -- upvalues: a1 (val), HttpService (upval), a2 (val), EventNames (upval)
            -- types: a1_2: string
            local v1 = a1.rowImpressionId(a1_2) or HttpService:GenerateGUID(false)
            a2(
                EventNames.CommunitySidebarEntrypointClick,
                {
                    groupId = tonumber(a1_2),
                    entrypointImpressionId = v1,
                    sessionId = a1.sessionId(),
                }
            )
        end,
        sectionClicked = function(a1_2, a2_2)
            -- Line: 64
            -- upvalues: EventNames (upval), a2 (val), a1 (val)
            -- types: a1_2: string, a2_2: string
            a2(
                EventNames.CommunitySidebarSectionClicked,
                {
                    groupId = tonumber(a1_2),
                    clickTargetId = a2_2,
                    sessionId = a1.sessionId(),
                }
            )
        end,
        categoryClicked = function(a1_2, a2_2)
            -- Line: 67
            -- upvalues: EventNames (upval), a2 (val), a1 (val)
            -- types: a1_2: string, a2_2: string
            a2(
                EventNames.CommunitySidebarCategoryClicked,
                {
                    groupId = tonumber(a1_2),
                    clickTargetId = a2_2,
                    sessionId = a1.sessionId(),
                }
            )
        end,
        sectionToggled = function(a1_2, a2_2, a3)
            -- Line: 70
            -- upvalues: a2 (val), EventNames (upval), a1 (val)
            -- types: a1_2: string, a2_2: string, a3: boolean
            a2(
                EventNames.CommunitySidebarSectionToggled,
                {
                    groupId = tonumber(a1_2),
                    section = a2_2,
                    expanded = if not a3 then 0 else 1,
                    sessionId = a1.sessionId(),
                }
            )
        end,
    }
end

return function()
    -- Line: 88
    -- upvalues: React (val), GroupSidebarContext (val), useGroupsAnalytics (val), createSidebarAnalytics (val)
    local u3 = React.useContext(GroupSidebarContext)
    assert(u3, "Community sidebar analytics requires its page provider")

    local fireAnalyticsEvent = useGroupsAnalytics().fireAnalyticsEvent

    return React.useMemo(
        function() -- Line: 93; upvalues: createSidebarAnalytics (upval), u3 (val), fireAnalyticsEvent (val)
            return (createSidebarAnalytics(u3, fireAnalyticsEvent))
        end,
        {u3, fireAnalyticsEvent}
    )
end