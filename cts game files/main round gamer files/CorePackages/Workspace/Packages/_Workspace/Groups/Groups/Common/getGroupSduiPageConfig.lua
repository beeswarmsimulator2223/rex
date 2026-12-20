-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.getGroupSduiPageConfig
-- Decompile time: 8.22 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local Http = require(Parent.Http)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local FFlagEnableGroupSidebarSdui = (require(Parent.SharedFlags)).FFlagEnableGroupSidebarSdui
local FFlagEnableGroupHeader = require(Parent.SharedFlags).FFlagEnableGroupHeader
local FFlagSduiAlwaysCacheWithIdentifier = require(Parent.SharedFlags).FFlagSduiAlwaysCacheWithIdentifier

local function groupsApi(a1) -- Line: 56; upvalues: UrlBuilder (val), Http (val); types: a1: string
    return UrlBuilder.new({base = Http.Url.GROUPS_URL, path = a1})
end

local freeze = table.freeze
local v1 = {}
local freeze_2 = table.freeze
local v2 = {
    surfaceKey = "OverviewPane",
    configKey = "Groups-OverviewPane-{viewer}-{groupId}",
    requiresGroupId = true,
    protoModule = "group_overview_page",
    protoMessage = "GroupOverviewPage",
    allowNoConfigsBuilt = true,
    keepsSavedPage = true,
    pagesExperiences = true,
    buildUrl = UrlBuilder.new({path = "v1/groups/{groupId}/pages/overview", base = Http.Url.GROUPS_URL}),
}
v2.requestContentType = if not FFlagEnableGroupSidebarSdui then "Proto" else nil
v2.clearsSavedPageWhenEmpty = if not FFlagEnableGroupHeader then
    nil
else
    if FFlagSduiAlwaysCacheWithIdentifier then nil else true
v1.overview = freeze_2(v2)
v1.sidebar = table.freeze({
    surfaceKey = "GroupSidebar",
    configKey = "Groups-GroupSidebar-{viewer}-{presentation}-{groupId}",
    requiresGroupId = false,
    protoModule = "group_sidebar_page",
    protoMessage = "GroupSidebarPage",
    hasPresentation = true,
    cacheSingleEntryWithIdentifier = true,
    keepsSavedPage = true,
    replacesSavedEntries = true,
    buildUrl = UrlBuilder.new({path = "v1/groups/pages/sidebar", base = Http.Url.GROUPS_URL}),
})
v1.sidebarSection = table.freeze({
    surfaceKey = "GroupSidebarSection",
    configKey = "Groups-GroupSidebarSection-{viewer}-{groupId}",
    requiresGroupId = true,
    protoModule = "group_sidebar_section_page",
    protoMessage = "GroupSidebarSectionPage",
    keepsSavedPage = true,
    buildUrl = UrlBuilder.new({path = "v1/groups/{groupId}/pages/sidebar-section", base = Http.Url.GROUPS_URL}),
})
v1.header = table.freeze({
    surfaceKey = "GroupHeader",
    configKey = "Groups-GroupHeader-{viewer}-{groupId}",
    requiresGroupId = true,
    protoModule = "group_header_page",
    protoMessage = "GroupHeaderPage",
    keepsSavedPage = true,
    buildUrl = UrlBuilder.new({path = "v1/groups/{groupId}/pages/header", base = Http.Url.GROUPS_URL}),
    cacheSingleEntryWithIdentifier = if not FFlagEnableGroupHeader then nil else true,
    replacesSavedEntries = if not FFlagEnableGroupHeader then nil else true,
})
v1.members = table.freeze({
    surfaceKey = "GroupMembers",
    configKey = "Groups-GroupMembers-{viewer}-{groupId}-{role}",
    requiresGroupId = true,
    protoModule = "group_members_page",
    protoMessage = "GroupMembersPage",
    allowNoConfigsBuilt = true,
    keepsSavedPage = true,
    pagesMembers = true,
    buildUrl = UrlBuilder.new({path = "v1/groups/{groupId}/pages/members", base = Http.Url.GROUPS_URL}),
    clearsSavedPageWhenEmpty = if not FFlagSduiAlwaysCacheWithIdentifier then true else nil,
})
local u126 = freeze(v1)

return table.freeze({
    getGroupSduiPageConfig = function(a1, a2, a3, a4, a5) -- Line: 158; upvalues: u126 (val); types: a1: string, a2: string, a4: string?
        local v1, v2
        local v3 = u126[a1]

        if a3 == nil and v3.requiresGroupId then
            return nil
        end

        if a3 ~= nil then
            v1 = false

            if a3 ~= nil then
                v1 = string.match(tostring(a3), "^[1-9]%d*$") ~= nil
            end

            if not v1 then
                return nil
            end
        end

        v1 = if not v3.pagesMembers then nil else if a5 == nil then nil else tostring(a5)

        if v1 ~= nil then
            v2 = false

            if v1 ~= nil then
                v2 = string.match(tostring(v1), "^[1-9]%d*$") ~= nil
            end

            if not v2 then
                return nil
            end
        end

        v2 = if a3 == nil then nil else tostring(a3)
        local v4 = if not v3.hasPresentation then nil else a4 or "expanded"
        local v5 = {viewer = if a2 ~= "" then a2 else "unknown", groupId = v2 or "primary"}

        if v4 then
            v5.presentation = v4
        end

        if v3.pagesMembers then
            v5.role = v1 or "default"
        end

        return {
            page = a1,
            surfaceKey = v3.surfaceKey,
            configKey = string.gsub(v3.configKey, "{(%a+)}", v5),
            url = v3.buildUrl({groupId = v2}),
            groupId = v2,
            presentation = v4,
            roleSetId = v1,
        }
    end,
    isValidGroupId = function(a1) -- Line: 153
        local v1 = false

        if a1 ~= nil then
            v1 = string.match(tostring(a1), "^[1-9]%d*$") ~= nil
        end

        return v1
    end,
    pages = u126,
})