-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.vote_data
-- Decompile time: 4.59 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}

require(script.Parent.custom_options)

local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 45; upvalues: u25 (val); types: a1: table?
    local v1 = {
        total_up_votes = if a1 == nil then 0 else if a1.total_up_votes ~= nil then a1.total_up_votes else 0,
    }
    v1.total_down_votes = if a1 == nil then
        0
    else
        if a1.total_down_votes ~= nil then a1.total_down_votes else 0
    v1.user_vote = if a1 == nil then nil else if a1.user_vote ~= nil then a1.user_vote else nil

    return (setmetatable(v1, u25))
end

function u25.encode(a1) -- Line: 53; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.total_up_votes ~= nil and a1.total_up_votes ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.total_up_votes)
        v3 = v1
        v4 = v2
    end

    if a1.total_down_votes ~= nil and a1.total_down_votes ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.total_down_votes)
        v3 = v1
        v4 = v2
    end

    if a1.user_vote ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.user_vote then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u25.decode(a1) -- Line: 77; upvalues: u25 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u25.new()
    local v7 = 0
    local v8 = a1

    while v7 < buffer.len(v8) do
        v3, v4, v5 = proto.readTag(v8, v7)
        v1 = v3
        v2 = v4
        v7 = v5

        if v2 ~= proto.wireTypes.varint then
            if v2 == proto.wireTypes.lengthDelimited then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            elseif v2 == proto.wireTypes.i32 then
                v4, v5 = proto.readFixed32(v8, v7)
                v7 = v5
            elseif v2 ~= proto.wireTypes.i64 then
                error("Unsupported wire type: " .. v2)
            else
                v4, v5 = proto.readFixed64(v8, v7)
                v7 = v5
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.total_up_votes = v4
        elseif v1 == 2 then
            v4, v5 = proto.readVarIntI64(v8, v7)
            v7 = v5
            v6.total_down_votes = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.user_vote = v4
        end
    end

    return v6
end

function u25.jsonEncode(a1) -- Line: 130
    local v1 = {}

    if a1.total_up_votes ~= nil and a1.total_up_votes ~= 0 then
        v1.totalUpVotes = a1.total_up_votes
    end

    if a1.total_down_votes ~= nil and a1.total_down_votes ~= 0 then
        v1.totalDownVotes = a1.total_down_votes
    end

    if a1.user_vote ~= nil then
        v1.userVote = a1.user_vote
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 148; upvalues: u25 (val); types: a1: table
    local v1 = u25.new()

    if a1.total_up_votes ~= nil then
        v1.total_up_votes = a1.total_up_votes
    end

    if a1.totalUpVotes ~= nil then
        v1.total_up_votes = a1.totalUpVotes
    end

    if a1.total_down_votes ~= nil then
        v1.total_down_votes = a1.total_down_votes
    end

    if a1.totalDownVotes ~= nil then
        v1.total_down_votes = a1.totalDownVotes
    end

    if a1.user_vote ~= nil then
        v1.user_vote = a1.user_vote
    end

    if a1.userVote ~= nil then
        v1.user_vote = a1.userVote
    end

    return v1
end

u25.descriptor = {name = "VoteData", fullName = "roblox.apppageplatform.shared.v1beta1.VoteData"}
v1.VoteData = u25

typeRegistry.default:register(v1.VoteData)

return {VoteData = v1.VoteData}