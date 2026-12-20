-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Analytics.EventStreamActionList
-- Decompile time: 10.03 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local Dash = require(Parent.Dash)

require(Parent.SocialLuaAnalytics)

local FFlagEnableGroupMembersSduiPage = require(Parent.SharedFlags).FFlagEnableGroupMembersSduiPage
local GroupsRoutes = require(Groups.Navigation.GroupsRoutes)
local EventNames = require(script.Parent.EventNames)
local u33 = table.freeze({
    groupId = Dash.identity,
    sessionId = Dash.identity,
    locationTab = Dash.identity,
    pageRoute = Dash.identity,
    enterFrom = Dash.identity,
    clickTargetId = Dash.identity,
})

local function groupHomepageClick(a1) -- Line: 24; upvalues: u33 (val); types: a1: string
    return {
        context = "groupHomepage",
        eventType = "groupPageClickEvent",
        additionalInfo = {clickTargetType = a1},
        formatRulesForAdditionalInfo = u33,
    }
end

local u35 = {pageRoute = true, groupId = true, locationTab = true, sessionId = true}

local function sessionFields(a1) -- Line: 43; upvalues: u35 (val); types: a1: table
    local v1 = table.clone(u35)

    for i, j in a1 do
        v1[j] = true
    end

    return v1
end

local v1 = {
    [EventNames.GroupsListCreateGroupClicked] = {
        context = "myGroups",
        eventType = "groupPageClickEvent",
        additionalInfo = {clickTargetType = "createGroup"},
    },
    [EventNames.GroupsListPageExposure] = {
        context = "myGroups",
        eventType = "groupPageExposureEvent",
        additionalInfo = {exposureType = "myGroups"},
    },
    [EventNames.GroupHeaderJoinClicked] = {
        context = "groupHomepage",
        eventType = "groupPageClickEvent",
        additionalInfo = {clickTargetType = "joinGroup"},
        formatRulesForAdditionalInfo = u33,
    },
    [EventNames.GroupHeaderDetailsExpanded] = {
        context = "groupHomepage",
        eventType = "groupPageClickEvent",
        additionalInfo = {clickTargetType = "expandDetails"},
        formatRulesForAdditionalInfo = u33,
    },
    [EventNames.GroupHeaderOverflowMenuOpened] = {
        context = "groupHomepage",
        eventType = "groupPageClickEvent",
        additionalInfo = {clickTargetType = "overflowMenu"},
        formatRulesForAdditionalInfo = u33,
    },
    [EventNames.GroupHeaderOverflowMenuItemClicked] = {
        context = "groupHomepage",
        eventType = "groupPageClickEvent",
        additionalInfo = {clickTargetType = "overflowMenuItem"},
        formatRulesForAdditionalInfo = u33,
    },
}
local CommunitySessionStart = EventNames.CommunitySessionStart
local v2 = {eventType = "cmntySessionStart", context = GroupsRoutes.GroupOverviewPane}
local v3 = table.clone(u35)

for i, j in {"enterFrom"} do
    v3[j] = true
end

v2.formatRulesForAdditionalInfo = v3
v1[CommunitySessionStart] = v2
local CommunitySessionEnd = EventNames.CommunitySessionEnd
v2 = {eventType = "cmntySessionEnd", context = GroupsRoutes.GroupOverviewPane}
v3 = table.clone(u35)

for k, n in {"sessionDuration"} do
    v3[n] = true
end

v2.formatRulesForAdditionalInfo = v3
v1[CommunitySessionEnd] = v2
local CommunityActivityTimeSlice = EventNames.CommunityActivityTimeSlice
v2 = {eventType = "cmntyActivityTimeSlice", context = GroupsRoutes.GroupOverviewPane}
v3 = table.clone(u35)

for m, i5 in {"sequenceNumber", "timeSinceLastAction"} do
    v3[i5] = true
end

v2.formatRulesForAdditionalInfo = v3
v1[CommunityActivityTimeSlice] = v2
v1[EventNames.CommunitySidebarPageExposure] = {
    context = "communitySidebar",
    eventType = "groupPageExposureEvent",
    additionalInfo = {exposureType = "communitySidebar", groupId = 0, locationTab = "sidebar", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {sessionId = Dash.identity},
}
v1[EventNames.CommunitySidebarSessionStart] = {
    context = "communitySidebar",
    eventType = "cmntySessionStart",
    additionalInfo = {groupId = 0, locationTab = "sidebar", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {sessionId = Dash.identity, enterFrom = Dash.identity},
}
v1[EventNames.CommunitySidebarSessionEnd] = {
    context = "communitySidebar",
    eventType = "cmntySessionEnd",
    additionalInfo = {groupId = 0, locationTab = "sidebar", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {sessionId = Dash.identity, sessionDuration = Dash.identity},
}
v1[EventNames.CommunitySidebarEntrypointExposure] = {
    context = "communitiesPage",
    eventType = "cmntyEntrypointExposure",
    additionalInfo = {entryPoint = "communitiesPage", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {
        groupId = Dash.identity,
        entrypointImpressionId = Dash.identity,
        sessionId = Dash.identity,
    },
}
v1[EventNames.CommunitySidebarEntrypointClick] = {
    context = "communitiesPage",
    eventType = "cmntyEntrypointClick",
    additionalInfo = {entryPoint = "communitiesPage", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {
        groupId = Dash.identity,
        entrypointImpressionId = Dash.identity,
        sessionId = Dash.identity,
    },
}
v1[EventNames.CommunitySidebarSectionClicked] = {
    context = "communitySidebar",
    eventType = "groupPageClickEvent",
    additionalInfo = {clickTargetType = "tab", locationTab = "sidebar", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {
        groupId = Dash.identity,
        clickTargetId = Dash.identity,
        sessionId = Dash.identity,
    },
}
v1[EventNames.CommunitySidebarCategoryClicked] = {
    context = "communitySidebar",
    eventType = "groupPageClickEvent",
    additionalInfo = {clickTargetType = "changeCategory", locationTab = "sidebar", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {
        groupId = Dash.identity,
        clickTargetId = Dash.identity,
        sessionId = Dash.identity,
    },
}
v1[EventNames.CommunitySidebarSectionToggled] = {
    context = "communitySidebar",
    eventType = "cmntySidebarSectionToggled",
    additionalInfo = {locationTab = "sidebar", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {
        groupId = Dash.identity,
        section = Dash.identity,
        expanded = Dash.identity,
        sessionId = Dash.identity,
    },
}
v1[EventNames.CommunitySidebarExploreClicked] = {
    context = "communitySidebar",
    eventType = "groupPageClickEvent",
    additionalInfo = {clickTargetType = "explore", groupId = 0, locationTab = "sidebar", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {sessionId = Dash.identity},
}
v1[EventNames.CommunitySidebarSearchClicked] = {
    context = "communitySidebar",
    eventType = "groupPageClickEvent",
    additionalInfo = {clickTargetType = "search", groupId = 0, locationTab = "sidebar", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {sessionId = Dash.identity},
}
v1[EventNames.CommunitySidebarCreateClicked] = {
    context = "communitySidebar",
    eventType = "groupPageClickEvent",
    additionalInfo = {clickTargetType = "createGroup", groupId = 0, locationTab = "sidebar", pageRoute = "/sidebar"},
    formatRulesForAdditionalInfo = {sessionId = Dash.identity},
}
v2 = if not FFlagEnableGroupMembersSduiPage then
    nil
else
    {
        context = "groupHomepage",
        eventType = "groupPageClickEvent",
        additionalInfo = {clickTargetType = "membersList"},
        formatRulesForAdditionalInfo = u33,
    }
v1[EventNames.GroupHeaderMembersClicked] = v2

return v1