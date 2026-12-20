-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.community_user_membership_data
-- Decompile time: 5.48 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 47; upvalues: u20 (val); types: a1: table?
    local v1 = {
        can_join = if a1 == nil then false else if a1.can_join ~= nil then a1.can_join else false,
    }
    v1.is_pending_approval = if a1 == nil then
        false
    else
        if a1.is_pending_approval ~= nil then a1.is_pending_approval else false

    return (setmetatable(v1, u20))
end

function u20.encode(a1) -- Line: 58; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.can_join then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.can_join then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if a1.is_pending_approval then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not a1.is_pending_approval then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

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
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.can_join = v4
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.is_pending_approval = v4
        end
    end

    return v6
end

function u20.jsonEncode(a1) -- Line: 125
    local v1 = {}

    if a1.can_join then
        v1.canJoin = a1.can_join
    end

    if a1.is_pending_approval then
        v1.isPendingApproval = a1.is_pending_approval
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 139; upvalues: u20 (val); types: a1: table
    local v1 = u20.new()

    if a1.can_join ~= nil then
        v1.can_join = a1.can_join
    end

    if a1.canJoin ~= nil then
        v1.can_join = a1.canJoin
    end

    if a1.is_pending_approval ~= nil then
        v1.is_pending_approval = a1.is_pending_approval
    end

    if a1.isPendingApproval ~= nil then
        v1.is_pending_approval = a1.isPendingApproval
    end

    return v1
end

u20.descriptor = {
    name = "CommunityUserMembershipData",
    fullName = "roblox.apppageplatform.shared.v1beta1.CommunityUserMembershipData",
}
v1.CommunityUserMembershipData = u20

typeRegistry.default:register(v1.CommunityUserMembershipData)

return {CommunityUserMembershipData = v1.CommunityUserMembershipData}