-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.search.v1beta1.search_autocomplete
-- Decompile time: 7.76 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local hydration_content = require(script.Parent.Parent.Parent.shared.v1beta1.hydration_content)
local page_entry_content = require(script.Parent.Parent.Parent.shared.v1beta1.page_entry_content)
local u38 = {}
u38.__index = u38

function u38.new(a1) -- Line: 80; upvalues: u38 (val); types: a1: table?
    return (setmetatable(
        {
            prefix = if a1 == nil then "" else if a1.prefix ~= nil then a1.prefix else "",
        },
        u38
    ))
end

function u38:encode() -- Line: 88; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.prefix ~= nil and self.prefix ~= "" then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v1, v4 = proto.writeString(v1, v4, self.prefix)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u38.decode(a1) -- Line: 102; upvalues: u38 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u38.new()
    local v6 = 0
    local v7 = a1

    while v6 < buffer.len(v7) do
        v2, v3, v4 = proto.readTag(v7, v6)
        v1 = v3
        v6 = v4

        if v1 == proto.wireTypes.varint then
            v3, v4 = proto.readVarInt(v7, v6)
            v6 = v4
        elseif v1 ~= proto.wireTypes.lengthDelimited then
            if v1 == proto.wireTypes.i32 then
                v3, v4 = proto.readFixed32(v7, v6)
                v6 = v4
            elseif v1 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v1)
            else
                v3, v4 = proto.readFixed64(v7, v6)
                v6 = v4
            end
        elseif v2 ~= 1 then
            v3, v4 = proto.readVarInt(v7, v6)
            v6 = v4 + v3
        else
            v3, v4 = proto.readBuffer(v7, v6)
            v6 = v4
            v5.prefix = buffer.tostring(v3)
        end
    end

    return v5
end

function u38:jsonEncode() -- Line: 145
    local v1 = {}

    if self.prefix ~= nil and self.prefix ~= "" then
        v1.prefix = self.prefix
    end

    return v1
end

function u38.jsonDecode(a1) -- Line: 155; upvalues: u38 (val); types: a1: table
    local v1 = u38.new()

    if a1.prefix ~= nil then
        v1.prefix = a1.prefix
    end

    return v1
end

u38.descriptor = {
    name = "GetSearchAutocompleteRequest",
    fullName = "roblox.apppageplatform.search.v1beta1.GetSearchAutocompleteRequest",
}
v1.GetSearchAutocompleteRequest = u38

typeRegistry.default:register(v1.GetSearchAutocompleteRequest)

local u50 = {}
u50.__index = u50

function u50.new(a1) -- Line: 179; upvalues: u50 (val); types: a1: table?
    local v1 = {
        page_entries = if a1 == nil then {} else if a1.page_entries ~= nil then a1.page_entries else {},
    }
    v1.hydration_data = if a1 == nil then
        nil
    else
        if a1.hydration_data ~= nil then a1.hydration_data else nil

    return (setmetatable(v1, u50))
end

function u50:encode() -- Line: 188; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.page_entries ~= nil and #self.page_entries > 0 then
        local v4, v5, v6

        for i, j in self.page_entries do
            v5 = j:encode()
            v6, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v6, v4 = proto.writeBuffer(v6, v4, v5, buffer.len(v5))
            v2 = v6
            v3 = v4
        end
    end

    if self.hydration_data ~= nil then
        v1 = self.hydration_data:encode()
        local v7, v8 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
        v7, v8 = proto.writeBuffer(v7, v8, v1, buffer.len(v1))
        v2 = v7
        v3 = v8
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u50.decode(a1)
    -- Line: 211
    -- upvalues: u50 (val), proto (val), page_entry_content (val), hydration_content (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u50.new()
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
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.hydration_data = hydration_content.HydrationContent.decode(v4)
        end
    end

    return v6
end

function u50:jsonEncode() -- Line: 263
    local v1 = {}

    if self.page_entries ~= nil then
        local v2 = #self.page_entries

        if v2 > 0 then
            v2 = {}

            for i, j in self.page_entries do
                table.insert(v2, (j:jsonEncode()))
            end

            v1.pageEntries = v2
        end
    end

    if self.hydration_data ~= nil then
        v1.hydrationData = self.hydration_data:jsonEncode()
    end

    return v1
end

function u50.jsonDecode(a1)
    -- Line: 281
    -- upvalues: u50 (val), page_entry_content (val), hydration_content (val)
    -- types: a1: table
    local v1
    local v2 = u50.new()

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

    return v2
end

u50.descriptor = {
    name = "GetSearchAutocompleteResponse",
    fullName = "roblox.apppageplatform.search.v1beta1.GetSearchAutocompleteResponse",
}
v1.GetSearchAutocompleteResponse = u50

typeRegistry.default:register(v1.GetSearchAutocompleteResponse)

return {
    GetSearchAutocompleteRequest = v1.GetSearchAutocompleteRequest,
    GetSearchAutocompleteResponse = v1.GetSearchAutocompleteResponse,
}