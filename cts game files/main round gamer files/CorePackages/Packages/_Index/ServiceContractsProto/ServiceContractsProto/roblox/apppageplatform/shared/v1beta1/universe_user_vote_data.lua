-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.universe_user_vote_data
-- Decompile time: 4.52 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 46; upvalues: u20 (val); types: a1: table?
    local v1 = {
        user_vote = if a1 == nil then nil else if a1.user_vote ~= nil then a1.user_vote else nil,
    }
    v1.can_vote = if a1 == nil then false else if a1.can_vote ~= nil then a1.can_vote else false
    v1.reason_for_not_voteable = if a1 == nil then
        ""
    else
        if a1.reason_for_not_voteable ~= nil then a1.reason_for_not_voteable else ""

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 56; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.user_vote ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.user_vote then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if a1.can_vote then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.can_vote then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if a1.reason_for_not_voteable ~= nil and a1.reason_for_not_voteable ~= "" then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.lengthDelimited)
        v1, v2 = proto.writeString(v1, v2, a1.reason_for_not_voteable)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u20.decode(a1) -- Line: 80; upvalues: u20 (val), proto (val); types: a1: buffer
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
            elseif v1 ~= 3 then
                v4, v5 = proto.readVarInt(v8, v7)
                v7 = v5 + v4
            else
                v4, v5 = proto.readBuffer(v8, v7)
                v7 = v5
                v6.reason_for_not_voteable = buffer.tostring(v4)
            end
        elseif v1 == 1 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.user_vote = v4
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.can_vote = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 133
    local v1 = {}

    if a1.user_vote ~= nil then
        v1.userVote = a1.user_vote
    end

    if a1.can_vote then
        v1.canVote = a1.can_vote
    end

    if a1.reason_for_not_voteable ~= nil and a1.reason_for_not_voteable ~= "" then
        v1.reasonForNotVoteable = a1.reason_for_not_voteable
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 151; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.user_vote ~= nil then
        v1.user_vote = a1.user_vote
    end

    if a1.userVote ~= nil then
        v1.user_vote = a1.userVote
    end

    if a1.can_vote ~= nil then
        v1.can_vote = a1.can_vote
    end

    if a1.canVote ~= nil then
        v1.can_vote = a1.canVote
    end

    if a1.reason_for_not_voteable ~= nil then
        v1.reason_for_not_voteable = a1.reason_for_not_voteable
    end

    if a1.reasonForNotVoteable ~= nil then
        v1.reason_for_not_voteable = a1.reasonForNotVoteable
    end

    return v1
end

u20.descriptor = {name = "UniverseUserVoteData", fullName = "roblox.apppageplatform.shared.v1beta1.UniverseUserVoteData"}
v1.UniverseUserVoteData = u20

typeRegistry.default:register(v1.UniverseUserVoteData)

return {UniverseUserVoteData = v1.UniverseUserVoteData}