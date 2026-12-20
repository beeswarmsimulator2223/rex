-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.fetchGroupSduiPage
-- Decompile time: 18.72 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getGroupSduiPageConfig = require(script.Parent.getGroupSduiPageConfig)
local FFlagEnableGroupOverviewPane = require(Parent.SharedFlags).FFlagEnableGroupOverviewPane
local u20 = table.freeze({
    expanded = "GROUP_SIDEBAR_PRESENTATION_EXPANDED",
    compactTouch = "GROUP_SIDEBAR_PRESENTATION_COMPACT_TOUCH",
})
local u24 = table.freeze({
    getDecodedResponse = function() -- Line: 28
        return nil
    end,
})

return function(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: getGroupSduiPageConfig (val), Parent (val), SduiSharedUtilities (val), u20 (val)
    -- upvalues: FFlagEnableGroupOverviewPane (val), u24 (val)
    -- types: a3: boolean?, a4: number?
    local u7 = getGroupSduiPageConfig.pages[a1.page]
    local v1 = require(Parent.ServiceContractsProto).apppageplatform.groups[u7.protoModule]
    local u21 = v1[("%*Request"):format(u7.protoMessage)]
    local u22 = {group_id = a1.groupId}
    u22.client_capabilities = SduiSharedUtilities.SduiCapabilities.buildClientCapabilities()
    u22.cached_roblox_component_to_template_id = SduiSharedUtilities.getSduiTemplateStore().getCachedRobloxComponentToTemplateId(a1.surfaceKey)

    if u7.hasPresentation then
        u22.presentation = u20[a1.presentation or "expanded"]
    end

    if u7.pagesMembers then
        u22.role_set_id = a1.roleSetId
        u22.config_key = a1.configKey
        u22.surface_key = a1.surfaceKey
    end

    local SduiApiStorePostConfigContentType = SduiSharedUtilities.SduiApiStorePostConfigContentType
    local v2 = u21.new(u22)
    local v3 = if u7.requestContentType ~= SduiApiStorePostConfigContentType.Proto then
        {
            contentType = SduiApiStorePostConfigContentType.Json,
            body = u21.jsonEncode(v2),
        }
    else
        {
            contentType = SduiApiStorePostConfigContentType.Proto,
            protoMessage = u21,
            body = v2,
        }

    local function readInputData(a1, a2) -- Line: 72; types: a1: table?, a2: string
        local input_data = a1 and a1.input_data and a1.input_data.kind

        if input_data and input_data.type == a2 then
            return input_data.value
        end

        return nil
    end

    local function readExperiencesPageToken(a1) -- Line: 78; types: a1: table?
        local v1 = a1 and a1.page_entries[1]
        local input_data = v1 and v1.input_data and v1.input_data.kind
        local value = if not input_data then
            nil
        else
            if input_data.type ~= "group_overview_pane" then nil else input_data.value
        local groupExperiences = value and value.entry_map.groupExperiences
        local input_data_2 = groupExperiences
            and groupExperiences.input_data and groupExperiences.input_data.kind
        local value_2 = if not input_data_2 then
            nil
        else
            if input_data_2.type ~= "group_experiences" then nil else input_data_2.value
        local carousel = value_2 and value_2.carousel and value_2.carousel.next_page_token

        if carousel and carousel ~= "" then
            return carousel
        end

        return nil
    end

    local function readNextMembersPage(a1) -- Line: 86; types: a1: table?
        local v1 = a1 and a1.page_entries[1]
        local input_data = v1 and v1.input_data and v1.input_data.kind
        local value = if not input_data then
            nil
        else
            if input_data.type ~= "group_members" then nil else input_data.value
        local next_cursor = value and value.next_cursor

        if next_cursor ~= nil and next_cursor ~= "" then
            return next_cursor, value and value.selected_role_set_id
        end

        return nil, nil
    end

    local function buildPageBody(a1_2)
        -- Line: 96
        -- upvalues: u22 (val), SduiSharedUtilities (upval), a1 (val), u21 (val), u7 (val)
        -- upvalues: SduiApiStorePostConfigContentType (val)
        -- types: a1_2: table?
        local v1 = table.clone(u22)
        v1.cached_roblox_component_to_template_id = SduiSharedUtilities.getSduiTemplateStore().getCachedRobloxComponentToTemplateId(a1.surfaceKey)

        if a1_2 then
            v1.cursor = a1_2.cursor
            local role_set_id = a1_2.role_set_id or v1.role_set_id
            v1.role_set_id = role_set_id
            v1.experiences_page_token = a1_2.experiences_page_token
        end

        local v2 = u21.new(v1)

        if u7.requestContentType == SduiApiStorePostConfigContentType.Proto then
            return v2
        end

        return (u21.jsonEncode(v2))
    end

    local pagesExperiences = FFlagEnableGroupOverviewPane and u7.pagesExperiences

    return SduiSharedUtilities.getSduiApiStore().fetchIfNeeded(
        {
            enableTemplateCache = true,
            responseType = SduiSharedUtilities.SduiResponseType.Protobuf,
            url = a1.url,
            surfaceKey = a1.surfaceKey,
            configKey = a1.configKey,
            loadTimer = a2,
            apiProto = v1[("%*Response"):format(u7.protoMessage)],
            postConfig = v3,
            allowNoConfigsBuilt = u7.allowNoConfigsBuilt,
            cacheSingleEntryWithIdentifier = u7.cacheSingleEntryWithIdentifier,
            recoverFromError = if not u7.keepsSavedPage then nil else u24,
            replaceOnFetch = u7.replacesSavedEntries,
            clearOnEmptyResponse = u7.clearsSavedPageWhenEmpty,
            staleTimeSec = a4,
            buildNextPageUrl = if not u7.pagesMembers then
                if not pagesExperiences then
                    nil
                else
                    function(a1_2) -- Line: 134; upvalues: a1 (val); types: a1_2: table?
                        local v1 = a1_2 and a1_2.page_entries[1]
                        local input_data = v1 and v1.input_data and v1.input_data.kind
                        local value = if not input_data then
                            nil
                        else
                            if input_data.type ~= "group_overview_pane" then nil else input_data.value
                        local groupExperiences = value and value.entry_map.groupExperiences
                        local input_data_2 = groupExperiences
                            and groupExperiences.input_data and groupExperiences.input_data.kind
                        local value_2 = if not input_data_2 then
                            nil
                        else
                            if input_data_2.type ~= "group_experiences" then
                                nil
                            else
                                input_data_2.value
                        local carousel = value_2
                            and value_2.carousel and value_2.carousel.next_page_token

                        if if not carousel then nil else if carousel == "" then nil else carousel then
                            return a1.url
                        end

                        return nil
                    end
            else
                function(a1_2) -- Line: 131; upvalues: a1 (val); types: a1_2: table?
                    local v1
                    local v2 = a1_2 and a1_2.page_entries[1]
                    local input_data = v2 and v2.input_data and v2.input_data.kind
                    local value = if not input_data then
                        nil
                    else
                        if input_data.type ~= "group_members" then nil else input_data.value
                    local next_cursor = value and value.next_cursor

                    if next_cursor == nil then
                        v1 = nil
                    elseif next_cursor ~= "" then
                        v1 = next_cursor

                        if value then
                            local selected_role_set_id = value.selected_role_set_id
                        end
                    else
                        v1 = nil
                    end

                    if v1 then
                        return a1.url
                    end

                    return nil
                end,
            buildNextPagePostBody = if not u7.pagesMembers then
                if not pagesExperiences then
                    nil
                else
                    function(a1) -- Line: 145; upvalues: buildPageBody (val); types: a1: table?
                        local v1 = a1 and a1.page_entries[1]
                        local input_data = v1 and v1.input_data and v1.input_data.kind
                        local value = if not input_data then
                            nil
                        else
                            if input_data.type ~= "group_overview_pane" then nil else input_data.value
                        local groupExperiences = value and value.entry_map.groupExperiences
                        local input_data_2 = groupExperiences
                            and groupExperiences.input_data and groupExperiences.input_data.kind
                        local value_2 = if not input_data_2 then
                            nil
                        else
                            if input_data_2.type ~= "group_experiences" then
                                nil
                            else
                                input_data_2.value
                        local carousel = value_2
                            and value_2.carousel and value_2.carousel.next_page_token
                        local v2 = if not carousel then nil else if carousel == "" then nil else carousel

                        if v2 then
                            return (buildPageBody({experiences_page_token = v2}))
                        end

                        return nil
                    end
            else
                function(a1_2) -- Line: 139; upvalues: buildPageBody (val), a1 (val); types: a1_2: table?
                    local selected_role_set_id, v1
                    local v2 = a1_2 and a1_2.page_entries[1]
                    local input_data = v2 and v2.input_data and v2.input_data.kind
                    local value = if not input_data then
                        nil
                    else
                        if input_data.type ~= "group_members" then nil else input_data.value
                    local next_cursor = value and value.next_cursor

                    if next_cursor == nil then
                        v1 = nil
                        selected_role_set_id = nil
                    elseif next_cursor ~= "" then
                        v1 = next_cursor
                        selected_role_set_id = value and value.selected_role_set_id
                    else
                        v1 = nil
                        selected_role_set_id = nil
                    end

                    if v1 then
                        return (buildPageBody({cursor = v1, role_set_id = selected_role_set_id or a1.roleSetId}))
                    end

                    return nil
                end,
            buildRefreshUrl = if not pagesExperiences then
                nil
            else
                function() -- Line: 152; upvalues: a1 (val)
                    return a1.url
                end,
            buildRefreshPostBody = if not pagesExperiences then
                nil
            else
                function()
                    -- Line: 157
                    -- upvalues: u22 (val), SduiSharedUtilities (upval), a1 (val), u21 (val), u7 (val)
                    -- upvalues: SduiApiStorePostConfigContentType (val)
                    local v1 = table.clone(u22)
                    v1.cached_roblox_component_to_template_id = SduiSharedUtilities.getSduiTemplateStore().getCachedRobloxComponentToTemplateId(a1.surfaceKey)
                    local v2 = u21.new(v1)

                    if u7.requestContentType == SduiApiStorePostConfigContentType.Proto then
                        return v2
                    end

                    return (u21.jsonEncode(v2))
                end,
        },
        a3
    )
end