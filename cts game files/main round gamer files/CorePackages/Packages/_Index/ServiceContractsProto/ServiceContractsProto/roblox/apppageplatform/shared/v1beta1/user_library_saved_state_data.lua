-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.user_library_saved_state_data
-- Decompile time: 3.73 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 47; upvalues: u20 (val); types: a1: table?
    local v1 = {
        is_saved = if a1 == nil then false else if a1.is_saved ~= nil then a1.is_saved else false,
    }
    v1.collection_ids = if a1 == nil then
        {}
    else
        if a1.collection_ids ~= nil then a1.collection_ids else {}

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 56; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if a1.is_saved then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
        v1, v4 = proto.writeVarInt(v1, v4, if not a1.is_saved then 0 else 1)
        v2 = v1
        v3 = v4
    end

    if a1.collection_ids ~= nil and #a1.collection_ids > 0 then
        local v5, v6

        for i, j in a1.collection_ids do
            v5, v6 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeString(v5, v6, j)
            v2 = v5
            v3 = v6
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u20.decode(a1) -- Line: 77; upvalues: u20 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u20.new()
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
            elseif v1 ~= 2 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.collection_ids, (buffer.tostring(v4)))
            end
        elseif v1 ~= 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_saved = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 125
    local v1 = {}

    if a1.is_saved then
        v1.isSaved = a1.is_saved
    end

    if a1.collection_ids ~= nil then
        local v2 = #a1.collection_ids

        if v2 > 0 then
            v2 = {}

            for i, j in a1.collection_ids do
                table.insert(v2, j)
            end

            v1.collectionIds = v2
        end
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 143; upvalues: u20 (val); types: a1: table
    local v1
    local v2 = u20.new()

    if a1.is_saved ~= nil then
        v2.is_saved = a1.is_saved
    end

    if a1.isSaved ~= nil then
        v2.is_saved = a1.isSaved
    end

    if a1.collection_ids ~= nil then
        v1 = {}

        for i, j in a1.collection_ids do
            table.insert(v1, j)
        end

        v2.collection_ids = v1
    end

    if a1.collectionIds ~= nil then
        v1 = {}

        for k, n in a1.collectionIds do
            table.insert(v1, n)
        end

        v2.collection_ids = v1
    end

    return v2
end

u20.descriptor = {
    name = "UserLibrarySavedStateData",
    fullName = "roblox.apppageplatform.shared.v1beta1.UserLibrarySavedStateData",
}
v1.UserLibrarySavedStateData = u20

typeRegistry.default:register(v1.UserLibrarySavedStateData)

return {UserLibrarySavedStateData = v1.UserLibrarySavedStateData}