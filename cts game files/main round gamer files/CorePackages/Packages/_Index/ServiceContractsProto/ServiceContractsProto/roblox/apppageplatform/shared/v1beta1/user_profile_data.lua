-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.user_profile_data
-- Decompile time: 5.84 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 47; upvalues: u20 (val); types: a1: table?
    local v1 = {
        user_id = if a1 == nil then nil else if a1.user_id ~= nil then a1.user_id else nil,
    }
    v1.username = if a1 == nil then nil else if a1.username ~= nil then a1.username else nil
    v1.display_name = if a1 == nil then
        nil
    else
        if a1.display_name ~= nil then a1.display_name else nil
    v1.is_verified = if a1 == nil then
        nil
    else
        if a1.is_verified ~= nil then a1.is_verified else nil
    v1.previous_usernames = if a1 == nil then
        {}
    else
        if a1.previous_usernames ~= nil then a1.previous_usernames else {}

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 57; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.user_id ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.user_id)
        v3 = v1
        v4 = v2
    end

    if a1.username ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.username)
        v3 = v1
        v4 = v2
    end

    if a1.display_name ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.display_name)
        v3 = v1
        v4 = v2
    end

    if a1.is_verified ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 4, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_verified then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if a1.previous_usernames ~= nil and #a1.previous_usernames > 0 then
        local v5, v6

        for i, j in a1.previous_usernames do
            v5, v6 = proto.writeTag(v3, v4, 5, proto.wireTypes.lengthDelimited)
            v5, v6 = proto.writeString(v5, v6, j)
            v3 = v5
            v4 = v6
        end
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 93; upvalues: u20 (val), proto (val); types: a1: buffer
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
            elseif v1 == 2 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.username = buffer.tostring(v4)
            elseif v1 == 3 then
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.display_name = buffer.tostring(v4)
            elseif v1 ~= 5 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5

                table.insert(v6.previous_usernames, (buffer.tostring(v4)))
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.user_id = v4
        elseif v1 ~= 4 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_verified = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 156
    local v1 = {}

    if a1.user_id ~= nil then
        v1.userId = a1.user_id
    end

    if a1.username ~= nil then
        v1.username = a1.username
    end

    if a1.display_name ~= nil then
        v1.displayName = a1.display_name
    end

    if a1.is_verified ~= nil then
        v1.isVerified = a1.is_verified
    end

    if a1.previous_usernames ~= nil then
        local v2 = #a1.previous_usernames

        if v2 > 0 then
            v2 = {}

            for i, j in a1.previous_usernames do
                table.insert(v2, j)
            end

            v1.previousUsernames = v2
        end
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 186; upvalues: u20 (val); types: a1: table
    local v1
    local v2 = u20.new()

    if a1.user_id ~= nil then
        v2.user_id = a1.user_id
    end

    if a1.userId ~= nil then
        v2.user_id = a1.userId
    end

    if a1.username ~= nil then
        v2.username = a1.username
    end

    if a1.display_name ~= nil then
        v2.display_name = a1.display_name
    end

    if a1.displayName ~= nil then
        v2.display_name = a1.displayName
    end

    if a1.is_verified ~= nil then
        v2.is_verified = a1.is_verified
    end

    if a1.isVerified ~= nil then
        v2.is_verified = a1.isVerified
    end

    if a1.previous_usernames ~= nil then
        v1 = {}

        for i, j in a1.previous_usernames do
            table.insert(v1, j)
        end

        v2.previous_usernames = v1
    end

    if a1.previousUsernames ~= nil then
        v1 = {}

        for k, n in a1.previousUsernames do
            table.insert(v1, n)
        end

        v2.previous_usernames = v1
    end

    return v2
end

u20.descriptor = {name = "UserProfileData", fullName = "roblox.apppageplatform.shared.v1beta1.UserProfileData"}
v1.UserProfileData = u20

typeRegistry.default:register(v1.UserProfileData)

return {UserProfileData = v1.UserProfileData}