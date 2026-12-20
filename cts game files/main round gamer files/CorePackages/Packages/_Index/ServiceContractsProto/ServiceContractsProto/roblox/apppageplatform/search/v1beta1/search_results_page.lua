-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.search.v1beta1.search_results_page
-- Decompile time: 28.07 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local client_capabilities = require(script.Parent.Parent.Parent.shared.v1beta1.client_capabilities)
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local template_entry = require(script.Parent.Parent.Parent.shared.v1beta1.template_entry)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local u56 = {}
u56.__index = u56

function u56.new(a1) -- Line: 222; upvalues: u19 (val), u56 (val); types: a1: table?
    local v1 = {
        search_query = if a1 == nil then "" else if a1.search_query ~= nil then a1.search_query else "",
    }
    v1.session_id = if a1 == nil then "" else if a1.session_id ~= nil then a1.session_id else ""
    local vertical_type = if a1 == nil then
        assert(u19.SearchResultsPageVerticalType.fromNumber(0), "Enum has no 0 default")
    else
        if a1.vertical_type ~= nil then
            a1.vertical_type
        else
            assert(u19.SearchResultsPageVerticalType.fromNumber(0), "Enum has no 0 default")
    v1.vertical_type = vertical_type
    v1.global_session_id = if a1 == nil then
        ""
    else
        if a1.global_session_id ~= nil then a1.global_session_id else ""
    v1.client_capabilities = if a1 == nil then
        nil
    else
        if a1.client_capabilities ~= nil then a1.client_capabilities else nil
    v1.guided_search_context = if a1 == nil then
        nil
    else
        if a1.guided_search_context ~= nil then a1.guided_search_context else nil

    return (setmetatable(v1, u56))
end

function u56:encode() -- Line: 241; upvalues: proto (val), u19 (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.search_query ~= nil and self.search_query ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.search_query)
        v4 = v1
        v5 = v2
    end

    if self.session_id ~= nil and self.session_id ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.session_id)
        v4 = v1
        v5 = v2
    end

    if self.vertical_type ~= nil then
        if self.vertical_type == nil then
            if self.vertical_type ~= u19.SearchResultsPageVerticalType.fromNumber(0) then
                v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.varint)
                v1, v2 = proto.writeVarInt(v1, v2, u19.SearchResultsPageVerticalType.toNumber(self.vertical_type))
                v4 = v1
                v5 = v2
            end
        elseif self.vertical_type ~= 0
            or self.vertical_type ~= u19.SearchResultsPageVerticalType.fromNumber(0) then
            v1, v2 = proto.writeTag(v4, v5, 3, proto.wireTypes.varint)
            v1, v2 = proto.writeVarInt(v1, v2, u19.SearchResultsPageVerticalType.toNumber(self.vertical_type))
            v4 = v1
            v5 = v2
        end
    end

    if self.global_session_id ~= nil and self.global_session_id ~= "" then
        v1, v2 = proto.writeTag(v4, v5, 4, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.global_session_id)
        v4 = v1
        v5 = v2
    end

    if self.client_capabilities ~= nil then
        v1 = self.client_capabilities:encode()
        v2, v3 = proto.writeTag(v4, v5, 5, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.guided_search_context ~= nil then
        v1 = self.guided_search_context:encode()
        v2, v3 = proto.writeTag(v4, v5, 6, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u56.decode(a1)
    -- Line: 292
    -- upvalues: u56 (val), proto (val), u19 (val), client_capabilities (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u56.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 ~= proto.wireTypes.varint then
            if v2 ~= proto.wireTypes.lengthDelimited then
                if v2 == proto.wireTypes.i32 then
                    v4, v5 = proto.readFixed32(v8, v7)
                    v7 = v5
                elseif v2 ~= proto.wireTypes.i64 then
                    error("Unsupported wire type: " .. v2)
                else
                    v4, v5 = proto.readFixed64(v8, v7)
                    v7 = v5
                end
            elseif v1 == 1 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.search_query = buffer.tostring(v4)
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.session_id = buffer.tostring(v4)
            elseif v1 == 4 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.global_session_id = buffer.tostring(v4)
            elseif v1 == 5 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.client_capabilities = client_capabilities.ClientCapabilities.decode(v4)
            elseif v1 ~= 6 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.guided_search_context = u19.GuidedSearchContext.decode(v4)
            end
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v3 = v4
            v7 = v5
            v6.vertical_type = u19.SearchResultsPageVerticalType.fromNumber(v3) or v3
        end
    end

    return v6
end

function u56:jsonEncode() -- Line: 361; upvalues: u19 (val)
    local v1 = {}

    if self.search_query ~= nil and self.search_query ~= "" then
        v1.searchQuery = self.search_query
    end

    if self.session_id ~= nil and self.session_id ~= "" then
        v1.sessionId = self.session_id
    end

    if self.vertical_type ~= nil then
        local vertical_type_2

        if self.vertical_type == nil then
            if self.vertical_type ~= u19.SearchResultsPageVerticalType.fromNumber(0) then
                vertical_type_2 = if typeof(self.vertical_type) ~= "number" then
                    u19.SearchResultsPageVerticalType.toNumber(self.vertical_type)
                else
                    self.vertical_type
                v1.verticalType = vertical_type_2
            end
        elseif self.vertical_type ~= 0
            or self.vertical_type ~= u19.SearchResultsPageVerticalType.fromNumber(0) then
            vertical_type_2 = if typeof(self.vertical_type) ~= "number" then
                u19.SearchResultsPageVerticalType.toNumber(self.vertical_type)
            else
                self.vertical_type
            v1.verticalType = vertical_type_2
        end
    end

    if self.global_session_id ~= nil and self.global_session_id ~= "" then
        v1.globalSessionId = self.global_session_id
    end

    if self.client_capabilities ~= nil then
        v1.clientCapabilities = self.client_capabilities:jsonEncode()
    end

    if self.guided_search_context ~= nil then
        v1.guidedSearchContext = self.guided_search_context:jsonEncode()
    end

    return v1
end

function u56.jsonDecode(a1)
    -- Line: 399
    -- upvalues: u56 (val), u19 (val), client_capabilities (val)
    -- types: a1: table
    local v1 = u56.new()

    if a1.search_query ~= nil then
        v1.search_query = a1.search_query
    end

    if a1.searchQuery ~= nil then
        v1.search_query = a1.searchQuery
    end

    if a1.session_id ~= nil then
        v1.session_id = a1.session_id
    end

    if a1.sessionId ~= nil then
        v1.session_id = a1.sessionId
    end

    if a1.vertical_type ~= nil then
        local vertical_type_2 = if typeof(a1.vertical_type) ~= "number" then
            u19.SearchResultsPageVerticalType.fromName(a1.vertical_type)
                or a1.vertical_type
        else
            u19.SearchResultsPageVerticalType.fromNumber(a1.vertical_type)
                or a1.vertical_type
        v1.vertical_type = vertical_type_2
    end

    if a1.verticalType ~= nil then
        local verticalType_2 = if typeof(a1.verticalType) ~= "number" then
            u19.SearchResultsPageVerticalType.fromName(a1.verticalType) or a1.verticalType
        else
            u19.SearchResultsPageVerticalType.fromNumber(a1.verticalType)
                or a1.verticalType
        v1.vertical_type = verticalType_2
    end

    if a1.global_session_id ~= nil then
        v1.global_session_id = a1.global_session_id
    end

    if a1.globalSessionId ~= nil then
        v1.global_session_id = a1.globalSessionId
    end

    if a1.client_capabilities ~= nil then
        v1.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.client_capabilities)
    end

    if a1.clientCapabilities ~= nil then
        v1.client_capabilities = client_capabilities.ClientCapabilities.jsonDecode(a1.clientCapabilities)
    end

    if a1.guided_search_context ~= nil then
        v1.guided_search_context = u19.GuidedSearchContext.jsonDecode(a1.guided_search_context)
    end

    if a1.guidedSearchContext ~= nil then
        v1.guided_search_context = u19.GuidedSearchContext.jsonDecode(a1.guidedSearchContext)
    end

    return v1
end

u56.descriptor = {
    name = "GetSearchResultsPageRequest",
    fullName = "roblox.apppageplatform.search.v1beta1.GetSearchResultsPageRequest",
}
u19.GetSearchResultsPageRequest = u56

typeRegistry.default:register(u19.GetSearchResultsPageRequest)

local u68 = {}
u68.__index = u68

function u68.new(a1) -- Line: 477; upvalues: u68 (val); types: a1: table?
    local v1 = {
        selected_option = if a1 == nil then "" else if a1.selected_option ~= nil then a1.selected_option else "",
    }
    v1.suggestions = if a1 == nil then
        {}
    else
        if a1.suggestions ~= nil then a1.suggestions else {}

    return (setmetatable(v1, u68))
end

function u68:encode() -- Line: 484; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.selected_option ~= nil and self.selected_option ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.selected_option)
        v2 = v1
        v3 = v4
    end

    if self.suggestions ~= nil and #self.suggestions > 0 then
        local v5, v6, v7

        for i, j in self.suggestions do
            v6 = j:encode()
            v7, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v7, v5 = proto.writeBuffer(v7, v5, v6, buffer.len(v6))
            v2 = v7
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u68.decode(a1) -- Line: 506; upvalues: u68 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u68.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.selected_option = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.suggestions, (u19.GuidedSearchSuggestion.decode(v4)))
        end
    end

    return v6
end

function u68:jsonEncode() -- Line: 554
    local v1 = {}

    if self.selected_option ~= nil and self.selected_option ~= "" then
        v1.selectedOption = self.selected_option
    end

    if self.suggestions ~= nil then
        local v2 = #self.suggestions

        if v2 > 0 then
            v2 = {}

            for i, j in self.suggestions do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.suggestions = v2
        end
    end

    return v1
end

function u68.jsonDecode(a1) -- Line: 572; upvalues: u68 (val), u19 (val); types: a1: table
    local v1 = u68.new()

    if a1.selected_option ~= nil then
        v1.selected_option = a1.selected_option
    end

    if a1.selectedOption ~= nil then
        v1.selected_option = a1.selectedOption
    end

    if a1.suggestions ~= nil then
        local v2 = {}

        for i, j in a1.suggestions do
            table.insert(v2, (u19.GuidedSearchSuggestion.jsonDecode(j)))
        end

        v1.suggestions = v2
    end

    return v1
end

u68.descriptor = {name = "GuidedSearchContext", fullName = "roblox.apppageplatform.search.v1beta1.GuidedSearchContext"}
u19.GuidedSearchContext = u68

typeRegistry.default:register(u19.GuidedSearchContext)

local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 609; upvalues: u80 (val); types: a1: table?
    local v1 = {id = if a1 == nil then "" else if a1.id ~= nil then a1.id else ""}
    v1.query = if a1 == nil then "" else if a1.query ~= nil then a1.query else ""

    return (setmetatable(v1, u80))
end

function u80:encode() -- Line: 616; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.id ~= nil and self.id ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.id)
        v3 = v1
        v4 = v2
    end

    if self.query ~= nil and self.query ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.query)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u80.decode(a1) -- Line: 635; upvalues: u80 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u80.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.id = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.query = buffer.tostring(v4)
        end
    end

    return v6
end

function u80:jsonEncode() -- Line: 683
    local v1 = {}

    if self.id ~= nil and self.id ~= "" then
        v1.id = self.id
    end

    if self.query ~= nil and self.query ~= "" then
        v1.query = self.query
    end

    return v1
end

function u80.jsonDecode(a1) -- Line: 697; upvalues: u80 (val); types: a1: table
    local v1 = u80.new()

    if a1.id ~= nil then
        v1.id = a1.id
    end

    if a1.query ~= nil then
        v1.query = a1.query
    end

    return v1
end

u80.descriptor = {
    name = "GuidedSearchSuggestion",
    fullName = "roblox.apppageplatform.search.v1beta1.GuidedSearchSuggestion",
}
u19.GuidedSearchSuggestion = u80

typeRegistry.default:register(u19.GuidedSearchSuggestion)

local u92 = {}
u92.__index = u92

function u92.new(a1) -- Line: 725; upvalues: u92 (val); types: a1: table?
    local v1 = {
        page_entries = if a1 == nil then {} else if a1.page_entries ~= nil then a1.page_entries else {},
    }
    v1.hydration_data = if a1 == nil then
        nil
    else
        if a1.hydration_data ~= nil then a1.hydration_data else nil
    v1.templates = if a1 == nil then {} else if a1.templates ~= nil then a1.templates else {}
    v1.localized_literals = if a1 == nil then
        {}
    else
        if a1.localized_literals ~= nil then a1.localized_literals else {}

    return (setmetatable(v1, u92))
end

function u92:encode() -- Line: 736; upvalues: proto (val)
    local v1, v2, v3, v4, v5
    local v6 = buffer.create(0)
    local v7 = 0

    if self.page_entries ~= nil and #self.page_entries > 0 then
        for i, j in self.page_entries do
            v4 = j:encode()
            v5, v1 = proto.writeTag(v6, v7, 1, proto.wireTypes.lengthDelimited)
            v5, v1 = proto.writeBuffer(v5, v1, v4, buffer.len(v4))
            v6 = v5
            v7 = v1
        end
    end

    if self.hydration_data ~= nil then
        v3 = self.hydration_data:encode()
        local v8, v9 = proto.writeTag(v6, v7, 2, proto.wireTypes.lengthDelimited)
        v8, v9 = proto.writeBuffer(v8, v9, v3, buffer.len(v3))
        v6 = v8
        v7 = v9
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        local v10

        for k, n in self.templates do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, k)
            v4 = v1
            v1 = n:encode()
            v2, v10 = proto.writeTag(v4, v2, 2, proto.wireTypes.lengthDelimited)
            v2, v10 = proto.writeBuffer(v2, v10, v1, buffer.len(v1))
            v4 = v2
            v5 = v10
            v2, v10 = proto.writeTag(v6, v7, 3, proto.wireTypes.lengthDelimited)
            v2, v10 = proto.writeBuffer(v2, v10, v4, v5)
            v6 = v2
            v7 = v10
        end
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        for m, i5 in self.localized_literals do
            v1, v2 = proto.writeTag(buffer.create(0), 0, 1, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, m)
            v1, v2 = proto.writeTag(v1, v2, 2, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeString(v1, v2, i5)
            v4 = v1
            v5 = v2
            v1, v2 = proto.writeTag(v6, v7, 4, proto.wireTypes.lengthDelimited)
            v1, v2 = proto.writeBuffer(v1, v2, v4, v5)
            v6 = v1
            v7 = v2
        end
    end

    v3 = buffer.create(v7)
    buffer.copy(v3, 0, v6, 0, v7)

    return v3
end

function u92.decode(a1)
    -- Line: 786
    -- upvalues: u92 (val), proto (val), page_entry_content (val), hydration_content (val), u19 (val)
    -- upvalues: template_entry (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u92.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5

            table.insert(v6.page_entries, (page_entry_content.UniversalPageEntry.decode(v4)))
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        elseif v1 == 3 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetSearchResultsPageResponse_TemplatesEntry.decode(v4)
            v5 = template_entry.TemplateEntry.new()
            v6.templates[v4.key or ""] = v4.value or v5
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v4 = u19.GetSearchResultsPageResponse_LocalizedLiteralsEntry.decode(v4)
            v6.localized_literals[v4.key or ""] = v4.value or ""
        end
    end

    return v6
end

function u92:jsonEncode() -- Line: 862
    local v1
    local v2 = {}

    if self.page_entries ~= nil then
        v1 = #self.page_entries

        if v1 > 0 then
            v1 = {}

            for i, j in self.page_entries do
                table.insert(v1, (j:jsonEncode()))
            end

            v2.pageEntries = v1
        end
    end

    if self.hydration_data ~= nil then
        v2.hydrationData = self.hydration_data:jsonEncode()
    end

    if self.templates ~= nil and next(self.templates) ~= nil then
        v1 = {}

        for k, n in self.templates do
            v1[k] = (n:jsonEncode())
        end

        v2.templates = v1
    end

    if self.localized_literals ~= nil and next(self.localized_literals) ~= nil then
        v1 = {}

        for m, i5 in self.localized_literals do
            v1[m] = i5
        end

        v2.localizedLiterals = v1
    end

    return v2
end

function u92.jsonDecode(a1)
    -- Line: 896
    -- upvalues: u92 (val), page_entry_content (val), hydration_content (val), template_entry (val)
    -- types: a1: table
    local v1
    local v2 = u92.new()

    if a1.page_entries ~= nil then
        v1 = {}

        for i, j in a1.page_entries do
            table.insert(v1, (page_entry_content.UniversalPageEntry.jsonDecode(j)))
        end

        v2.page_entries = v1
    end

    if a1.pageEntries ~= nil then
        v1 = {}

        for k, n in a1.pageEntries do
            table.insert(v1, (page_entry_content.UniversalPageEntry.jsonDecode(n)))
        end

        v2.page_entries = v1
    end

    if a1.hydration_data ~= nil then
        v2.hydration_data = hydration_content.HydrationContent.jsonDecode(a1.hydration_data)
    end

    if a1.hydrationData ~= nil then
        v2.hydration_data = hydration_content.HydrationContent.jsonDecode(a1.hydrationData)
    end

    if a1.templates ~= nil then
        v1 = {}

        for m, i5 in a1.templates do
            v1[m] = (template_entry.TemplateEntry.jsonDecode(i5))
        end

        v2.templates = v1
    end

    if a1.localized_literals ~= nil then
        v1 = {}

        for i6, i7 in a1.localized_literals do
            v1[i6] = i7
        end

        v2.localized_literals = v1
    end

    if a1.localizedLiterals ~= nil then
        v1 = {}

        for i8, i9 in a1.localizedLiterals do
            v1[i8] = i9
        end

        v2.localized_literals = v1
    end

    return v2
end

u92.descriptor = {
    name = "GetSearchResultsPageResponse",
    fullName = "roblox.apppageplatform.search.v1beta1.GetSearchResultsPageResponse",
}
u19.GetSearchResultsPageResponse = u92

typeRegistry.default:register(u19.GetSearchResultsPageResponse)

local u104 = {}
u104.__index = u104

function u104.new(a1) -- Line: 979; upvalues: u104 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then nil else if a1.value ~= nil then a1.value else nil

    return (setmetatable(v1, u104))
end

function u104:encode() -- Line: 988; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil then
        local v5
        v1 = self.value:encode()
        v2, v5 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v2, v5 = proto.writeBuffer(v2, v5, v1, buffer.len(v1))
        v3 = v2
        v4 = v5
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u104.decode(a1) -- Line: 1010; upvalues: u104 (val), proto (val), template_entry (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u104.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = template_entry.TemplateEntry.decode(v4)
        end
    end

    return v6
end

function u104:jsonEncode() -- Line: 1060
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil then
        v1.value = self.value:jsonEncode()
    end

    return v1
end

function u104.jsonDecode(a1) -- Line: 1076; upvalues: u104 (val), template_entry (val); types: a1: table
    local v1 = u104.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = template_entry.TemplateEntry.jsonDecode(a1.value)
    end

    return v1
end

u104.descriptor = {
    name = "GetSearchResultsPageResponse_TemplatesEntry",
    fullName = "roblox.apppageplatform.search.v1beta1.TemplatesEntry",
}
u19.GetSearchResultsPageResponse_TemplatesEntry = u104

typeRegistry.default:register(u19.GetSearchResultsPageResponse_TemplatesEntry)

local u116 = {}
u116.__index = u116

function u116.new(a1) -- Line: 1107; upvalues: u116 (val); types: a1: table?
    local v1 = {key = if a1 == nil then "" else if a1.key ~= nil then a1.key else ""}
    v1.value = if a1 == nil then "" else if a1.value ~= nil then a1.value else ""

    return (setmetatable(v1, u116))
end

function u116:encode() -- Line: 1119; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.key ~= nil and self.key ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.key)
        v3 = v1
        v4 = v2
    end

    if self.value ~= nil and self.value ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, self.value)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u116.decode(a1) -- Line: 1140; upvalues: u116 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u116.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 == proto.wireTypes.varint then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        elseif v2 ~= proto.wireTypes.lengthDelimited then
            if v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.key = buffer.tostring(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.value = buffer.tostring(v4)
        end
    end

    return v6
end

function u116:jsonEncode() -- Line: 1190
    local v1 = {}

    if self.key ~= nil and self.key ~= "" then
        v1.key = self.key
    end

    if self.value ~= nil and self.value ~= "" then
        v1.value = self.value
    end

    return v1
end

function u116.jsonDecode(a1) -- Line: 1206; upvalues: u116 (val); types: a1: table
    local v1 = u116.new()

    if a1.key ~= nil then
        v1.key = a1.key
    end

    if a1.value ~= nil then
        v1.value = a1.value
    end

    return v1
end

u116.descriptor = {
    name = "GetSearchResultsPageResponse_LocalizedLiteralsEntry",
    fullName = "roblox.apppageplatform.search.v1beta1.LocalizedLiteralsEntry",
}
u19.GetSearchResultsPageResponse_LocalizedLiteralsEntry = u116

typeRegistry.default:register(u19.GetSearchResultsPageResponse_LocalizedLiteralsEntry)

u19.SearchResultsPageVerticalType = {
    fromNumber = function(a1) -- Line: 1234; types: a1: number
        if a1 == 0 then
            return "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_INVALID"
        end

        if a1 == 1 then
            return "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_BLENDED"
        end

        if a1 == 2 then
            return "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_GAME"
        end

        if a1 == 3 then
            return "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_USER"
        end

        return nil
    end,
    toNumber = function(a1) -- Line: 1248
        if a1 == "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_INVALID" then
            return 0
        end

        if a1 == "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_BLENDED" then
            return 1
        end

        if a1 == "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_GAME" then
            return 2
        end

        if a1 == "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_USER" then
            return 3
        end

        return a1
    end,
    fromName = function(a1) -- Line: 1262; types: a1: string
        if a1 == "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_INVALID" then
            return "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_INVALID"
        end

        if a1 == "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_BLENDED" then
            return "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_BLENDED"
        end

        if a1 == "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_GAME" then
            return "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_GAME"
        end

        if a1 == "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_USER" then
            return "SEARCH_RESULTS_PAGE_VERTICAL_TYPE_USER"
        end

        return nil
    end,
}

return {
    GetSearchResultsPageRequest = u19.GetSearchResultsPageRequest,
    GuidedSearchContext = u19.GuidedSearchContext,
    GuidedSearchSuggestion = u19.GuidedSearchSuggestion,
    GetSearchResultsPageResponse = u19.GetSearchResultsPageResponse,
    SearchResultsPageVerticalType = u19.SearchResultsPageVerticalType,
}