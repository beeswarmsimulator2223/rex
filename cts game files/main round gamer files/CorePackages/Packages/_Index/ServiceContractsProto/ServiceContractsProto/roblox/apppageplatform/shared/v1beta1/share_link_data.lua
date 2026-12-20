-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.share_link_data
-- Decompile time: 34.91 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local prop_types = require(script.Parent.prop_types)
local u25 = {}
u25.__index = u25

function u25.new(a1) -- Line: 334; upvalues: u25 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u25
    ))
end

function u25:encode() -- Line: 340; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil and self.kind.type == "literal" then
        v1 = self.kind.value:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u25.decode(a1) -- Line: 357; upvalues: u25 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u25.new()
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
            v5.kind = {
                type = "literal",
                value = u19.GenericShareLinkData_GenericShareLinkLiteralData.decode(v3),
            }
        end
    end

    return v5
end

function u25:jsonEncode() -- Line: 403
    local v1 = {}

    if self.kind ~= nil and self.kind.type == "literal" then
        v1.literal = self.kind.value:jsonEncode()
    end

    return v1
end

function u25.jsonDecode(a1) -- Line: 415; upvalues: u25 (val), u19 (val); types: a1: table
    local v1 = u25.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.GenericShareLinkData_GenericShareLinkLiteralData.jsonDecode(a1.literal),
        }
    end

    return v1
end

u25.descriptor = {name = "GenericShareLinkData", fullName = "roblox.apppageplatform.shared.v1beta1.GenericShareLinkData"}
u19.GenericShareLinkData = u25

typeRegistry.default:register(u19.GenericShareLinkData)

local u37 = {}
u37.__index = u37

function u37.new(a1) -- Line: 443; upvalues: u37 (val); types: a1: table?
    local v1 = {url = if a1 == nil then nil else if a1.url ~= nil then a1.url else nil}
    v1.share_url_context = if a1 == nil then
        nil
    else
        if a1.share_url_context ~= nil then a1.share_url_context else nil

    return (setmetatable(v1, u37))
end

function u37:encode() -- Line: 457; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.url ~= nil then
        v1 = self.url:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.share_url_context ~= nil then
        v1 = self.share_url_context:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u37.decode(a1) -- Line: 480; upvalues: u37 (val), proto (val), prop_types (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u37.new()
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
            v6.url = prop_types.StringProp.decode(v4)
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.share_url_context = prop_types.StringProp.decode(v4)
        end
    end

    return v6
end

function u37:jsonEncode() -- Line: 530
    local v1 = {}

    if self.url ~= nil then
        v1.url = self.url:jsonEncode()
    end

    if self.share_url_context ~= nil then
        v1.shareUrlContext = self.share_url_context:jsonEncode()
    end

    return v1
end

function u37.jsonDecode(a1) -- Line: 546; upvalues: u37 (val), prop_types (val); types: a1: table
    local v1 = u37.new()

    if a1.url ~= nil then
        v1.url = prop_types.StringProp.jsonDecode(a1.url)
    end

    if a1.share_url_context ~= nil then
        v1.share_url_context = prop_types.StringProp.jsonDecode(a1.share_url_context)
    end

    if a1.shareUrlContext ~= nil then
        v1.share_url_context = prop_types.StringProp.jsonDecode(a1.shareUrlContext)
    end

    return v1
end

u37.descriptor = {
    name = "GenericShareLinkData_GenericShareLinkLiteralData",
    fullName = "roblox.apppageplatform.shared.v1beta1.GenericShareLinkLiteralData",
}
u19.GenericShareLinkData_GenericShareLinkLiteralData = u37

typeRegistry.default:register(u19.GenericShareLinkData_GenericShareLinkLiteralData)

local u49 = {}
u49.__index = u49

function u49.new(a1) -- Line: 583; upvalues: u49 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u49
    ))
end

function u49:encode() -- Line: 589; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil and self.kind.type == "literal" then
        v1 = self.kind.value:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u49.decode(a1) -- Line: 606; upvalues: u49 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u49.new()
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
            v5.kind = {
                type = "literal",
                value = u19.ShareLinkFetchData_ShareLinkFetchLiteralData.decode(v3),
            }
        end
    end

    return v5
end

function u49:jsonEncode() -- Line: 652
    local v1 = {}

    if self.kind ~= nil and self.kind.type == "literal" then
        v1.literal = self.kind.value:jsonEncode()
    end

    return v1
end

function u49.jsonDecode(a1) -- Line: 664; upvalues: u49 (val), u19 (val); types: a1: table
    local v1 = u49.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ShareLinkFetchData_ShareLinkFetchLiteralData.jsonDecode(a1.literal),
        }
    end

    return v1
end

u49.descriptor = {name = "ShareLinkFetchData", fullName = "roblox.apppageplatform.shared.v1beta1.ShareLinkFetchData"}
u19.ShareLinkFetchData = u49

typeRegistry.default:register(u19.ShareLinkFetchData)

local u61 = {}
u61.__index = u61

function u61.new(a1) -- Line: 691; upvalues: u61 (val); types: a1: table?
    local v1 = {
        share_url_context = if a1 == nil then
            nil
        else
            if a1.share_url_context ~= nil then a1.share_url_context else nil,
    }
    v1.link_type = if a1 == nil then nil else if a1.link_type ~= nil then a1.link_type else nil
    v1.link_data = if a1 == nil then nil else if a1.link_data ~= nil then a1.link_data else nil

    return (setmetatable(v1, u61))
end

function u61:encode() -- Line: 701; upvalues: proto (val)
    local v1, v2, v3
    local v4 = buffer.create(0)
    local v5 = 0

    if self.share_url_context ~= nil then
        v1 = self.share_url_context:encode()
        v2, v3 = proto.writeTag(v4, v5, 1, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.link_type ~= nil then
        v1 = self.link_type:encode()
        v2, v3 = proto.writeTag(v4, v5, 2, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    if self.link_data ~= nil then
        v1 = self.link_data:encode()
        v2, v3 = proto.writeTag(v4, v5, 3, proto.wireTypes.lengthDelimited)
        v2, v3 = proto.writeBuffer(v2, v3, v1, buffer.len(v1))
        v4 = v2
        v5 = v3
    end

    v1 = buffer.create(v5)
    buffer.copy(v1, 0, v4, 0, v5)

    return v1
end

function u61.decode(a1)
    -- Line: 730
    -- upvalues: u61 (val), proto (val), prop_types (val), u19 (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u61.new()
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
            v6.share_url_context = prop_types.StringProp.decode(v4)
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.link_type = prop_types.StringProp.decode(v4)
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.link_data = u19.ShareLinkPayload.decode(v4)
        end
    end

    return v6
end

function u61:jsonEncode() -- Line: 785
    local v1 = {}

    if self.share_url_context ~= nil then
        v1.shareUrlContext = self.share_url_context:jsonEncode()
    end

    if self.link_type ~= nil then
        v1.linkType = self.link_type:jsonEncode()
    end

    if self.link_data ~= nil then
        v1.linkData = self.link_data:jsonEncode()
    end

    return v1
end

function u61.jsonDecode(a1) -- Line: 805; upvalues: u61 (val), prop_types (val), u19 (val); types: a1: table
    local v1 = u61.new()

    if a1.share_url_context ~= nil then
        v1.share_url_context = prop_types.StringProp.jsonDecode(a1.share_url_context)
    end

    if a1.shareUrlContext ~= nil then
        v1.share_url_context = prop_types.StringProp.jsonDecode(a1.shareUrlContext)
    end

    if a1.link_type ~= nil then
        v1.link_type = prop_types.StringProp.jsonDecode(a1.link_type)
    end

    if a1.linkType ~= nil then
        v1.link_type = prop_types.StringProp.jsonDecode(a1.linkType)
    end

    if a1.link_data ~= nil then
        v1.link_data = u19.ShareLinkPayload.jsonDecode(a1.link_data)
    end

    if a1.linkData ~= nil then
        v1.link_data = u19.ShareLinkPayload.jsonDecode(a1.linkData)
    end

    return v1
end

u61.descriptor = {
    name = "ShareLinkFetchData_ShareLinkFetchLiteralData",
    fullName = "roblox.apppageplatform.shared.v1beta1.ShareLinkFetchLiteralData",
}
u19.ShareLinkFetchData_ShareLinkFetchLiteralData = u61

typeRegistry.default:register(u19.ShareLinkFetchData_ShareLinkFetchLiteralData)

local u73 = {}
u73.__index = u73

function u73.new(a1) -- Line: 853; upvalues: u73 (val); types: a1: table?
    return (setmetatable(
        {
            oneof_prop = if a1 == nil then nil else if a1.oneof_prop ~= nil then a1.oneof_prop else nil,
        },
        u73
    ))
end

function u73:encode() -- Line: 859; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.oneof_prop ~= nil then
        local v4, v5

        if self.oneof_prop.type == "experience_share_link_payload" then
            v1 = self.oneof_prop.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.oneof_prop.type == "event_share_link_payload" then
            v1 = self.oneof_prop.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.oneof_prop.type == "landing_page_share_link_payload" then
            v1 = self.oneof_prop.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 3, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u73.decode(a1) -- Line: 884; upvalues: u73 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u73.new()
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
            v6.oneof_prop = {
                type = "experience_share_link_payload",
                value = u19.ExperienceShareLinkPayload.decode(v4),
            }
        elseif v1 == 2 then
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "event_share_link_payload",
                value = u19.EventShareLinkPayload.decode(v4),
            }
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.oneof_prop = {
                type = "landing_page_share_link_payload",
                value = u19.LandingPageShareLinkPayload.decode(v4),
            }
        end
    end

    return v6
end

function u73:jsonEncode() -- Line: 944
    local v1 = {}

    if self.oneof_prop ~= nil then
        if self.oneof_prop.type == "experience_share_link_payload" then
            v1.experienceShareLinkPayload = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "event_share_link_payload" then
            v1.eventShareLinkPayload = self.oneof_prop.value:jsonEncode()
            return v1
        end

        if self.oneof_prop.type == "landing_page_share_link_payload" then
            v1.landingPageShareLinkPayload = self.oneof_prop.value:jsonEncode()
        end
    end

    return v1
end

function u73.jsonDecode(a1) -- Line: 960; upvalues: u73 (val), u19 (val); types: a1: table
    local v1 = u73.new()

    if a1.experience_share_link_payload ~= nil then
        v1.oneof_prop = {
            type = "experience_share_link_payload",
            value = u19.ExperienceShareLinkPayload.jsonDecode(a1.experience_share_link_payload),
        }
    end

    if a1.experienceShareLinkPayload ~= nil then
        v1.oneof_prop = {
            type = "experience_share_link_payload",
            value = u19.ExperienceShareLinkPayload.jsonDecode(a1.experienceShareLinkPayload),
        }
    end

    if a1.event_share_link_payload ~= nil then
        v1.oneof_prop = {
            type = "event_share_link_payload",
            value = u19.EventShareLinkPayload.jsonDecode(a1.event_share_link_payload),
        }
    end

    if a1.eventShareLinkPayload ~= nil then
        v1.oneof_prop = {
            type = "event_share_link_payload",
            value = u19.EventShareLinkPayload.jsonDecode(a1.eventShareLinkPayload),
        }
    end

    if a1.landing_page_share_link_payload ~= nil then
        v1.oneof_prop = {
            type = "landing_page_share_link_payload",
            value = u19.LandingPageShareLinkPayload.jsonDecode(a1.landing_page_share_link_payload),
        }
    end

    if a1.landingPageShareLinkPayload ~= nil then
        v1.oneof_prop = {
            type = "landing_page_share_link_payload",
            value = u19.LandingPageShareLinkPayload.jsonDecode(a1.landingPageShareLinkPayload),
        }
    end

    return v1
end

u73.descriptor = {name = "ShareLinkPayload", fullName = "roblox.apppageplatform.shared.v1beta1.ShareLinkPayload"}
u19.ShareLinkPayload = u73

typeRegistry.default:register(u19.ShareLinkPayload)

local u85 = {}
u85.__index = u85

function u85.new(a1) -- Line: 1022; upvalues: u85 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u85
    ))
end

function u85:encode() -- Line: 1030; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil and self.kind.type == "literal" then
        v1 = self.kind.value:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u85.decode(a1) -- Line: 1047; upvalues: u85 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u85.new()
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
            v5.kind = {
                type = "literal",
                value = u19.ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload.decode(v3),
            }
        end
    end

    return v5
end

function u85:jsonEncode() -- Line: 1093
    local v1 = {}

    if self.kind ~= nil and self.kind.type == "literal" then
        v1.literal = self.kind.value:jsonEncode()
    end

    return v1
end

function u85.jsonDecode(a1) -- Line: 1105; upvalues: u85 (val), u19 (val); types: a1: table
    local v1 = u85.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload.jsonDecode(a1.literal),
        }
    end

    return v1
end

u85.descriptor = {
    name = "ExperienceShareLinkPayload",
    fullName = "roblox.apppageplatform.shared.v1beta1.ExperienceShareLinkPayload",
}
u19.ExperienceShareLinkPayload = u85

typeRegistry.default:register(u19.ExperienceShareLinkPayload)

local u97 = {}
u97.__index = u97

function u97.new(a1) -- Line: 1133; upvalues: u97 (val); types: a1: table?
    return (setmetatable(
        {
            universe_id = if a1 == nil then nil else if a1.universe_id ~= nil then a1.universe_id else nil,
        },
        u97
    ))
end

function u97:encode() -- Line: 1144; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.universe_id ~= nil then
        v1 = self.universe_id:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u97.decode(a1) -- Line: 1161; upvalues: u97 (val), proto (val), prop_types (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u97.new()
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
            v5.universe_id = prop_types.StringProp.decode(v3)
        end
    end

    return v5
end

function u97:jsonEncode() -- Line: 1206
    local v1 = {}

    if self.universe_id ~= nil then
        v1.universeId = self.universe_id:jsonEncode()
    end

    return v1
end

function u97.jsonDecode(a1) -- Line: 1218; upvalues: u97 (val), prop_types (val); types: a1: table
    local v1 = u97.new()

    if a1.universe_id ~= nil then
        v1.universe_id = prop_types.StringProp.jsonDecode(a1.universe_id)
    end

    if a1.universeId ~= nil then
        v1.universe_id = prop_types.StringProp.jsonDecode(a1.universeId)
    end

    return v1
end

u97.descriptor = {
    name = "ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload",
    fullName = "roblox.apppageplatform.shared.v1beta1.ExperienceShareLinkLiteralPayload",
}
u19.ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload = u97

typeRegistry.default:register(u19.ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload)

local u109 = {}
u109.__index = u109

function u109.new(a1) -- Line: 1250; upvalues: u109 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u109
    ))
end

function u109:encode() -- Line: 1256; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil and self.kind.type == "literal" then
        v1 = self.kind.value:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u109.decode(a1) -- Line: 1273; upvalues: u109 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u109.new()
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
            v5.kind = {
                type = "literal",
                value = u19.EventShareLinkPayload_EventShareLinkLiteralPayload.decode(v3),
            }
        end
    end

    return v5
end

function u109:jsonEncode() -- Line: 1319
    local v1 = {}

    if self.kind ~= nil and self.kind.type == "literal" then
        v1.literal = self.kind.value:jsonEncode()
    end

    return v1
end

function u109.jsonDecode(a1) -- Line: 1331; upvalues: u109 (val), u19 (val); types: a1: table
    local v1 = u109.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.EventShareLinkPayload_EventShareLinkLiteralPayload.jsonDecode(a1.literal),
        }
    end

    return v1
end

u109.descriptor = {
    name = "EventShareLinkPayload",
    fullName = "roblox.apppageplatform.shared.v1beta1.EventShareLinkPayload",
}
u19.EventShareLinkPayload = u109

typeRegistry.default:register(u19.EventShareLinkPayload)

local u121 = {}
u121.__index = u121

function u121.new(a1) -- Line: 1359; upvalues: u121 (val); types: a1: table?
    return (setmetatable(
        {
            event_id = if a1 == nil then nil else if a1.event_id ~= nil then a1.event_id else nil,
        },
        u121
    ))
end

function u121:encode() -- Line: 1370; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.event_id ~= nil then
        v1 = self.event_id:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u121.decode(a1) -- Line: 1387; upvalues: u121 (val), proto (val), prop_types (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u121.new()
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
            v5.event_id = prop_types.StringProp.decode(v3)
        end
    end

    return v5
end

function u121:jsonEncode() -- Line: 1432
    local v1 = {}

    if self.event_id ~= nil then
        v1.eventId = self.event_id:jsonEncode()
    end

    return v1
end

function u121.jsonDecode(a1) -- Line: 1444; upvalues: u121 (val), prop_types (val); types: a1: table
    local v1 = u121.new()

    if a1.event_id ~= nil then
        v1.event_id = prop_types.StringProp.jsonDecode(a1.event_id)
    end

    if a1.eventId ~= nil then
        v1.event_id = prop_types.StringProp.jsonDecode(a1.eventId)
    end

    return v1
end

u121.descriptor = {
    name = "EventShareLinkPayload_EventShareLinkLiteralPayload",
    fullName = "roblox.apppageplatform.shared.v1beta1.EventShareLinkLiteralPayload",
}
u19.EventShareLinkPayload_EventShareLinkLiteralPayload = u121

typeRegistry.default:register(u19.EventShareLinkPayload_EventShareLinkLiteralPayload)

local u133 = {}
u133.__index = u133

function u133.new(a1) -- Line: 1475; upvalues: u133 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u133
    ))
end

function u133:encode() -- Line: 1483; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil and self.kind.type == "literal" then
        v1 = self.kind.value:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u133.decode(a1) -- Line: 1500; upvalues: u133 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u133.new()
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
            v5.kind = {
                type = "literal",
                value = u19.LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload.decode(v3),
            }
        end
    end

    return v5
end

function u133:jsonEncode() -- Line: 1546
    local v1 = {}

    if self.kind ~= nil and self.kind.type == "literal" then
        v1.literal = self.kind.value:jsonEncode()
    end

    return v1
end

function u133.jsonDecode(a1) -- Line: 1558; upvalues: u133 (val), u19 (val); types: a1: table
    local v1 = u133.new()

    if a1.literal ~= nil then
        v1.kind = {
            type = "literal",
            value = u19.LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload.jsonDecode(a1.literal),
        }
    end

    return v1
end

u133.descriptor = {
    name = "LandingPageShareLinkPayload",
    fullName = "roblox.apppageplatform.shared.v1beta1.LandingPageShareLinkPayload",
}
u19.LandingPageShareLinkPayload = u133

typeRegistry.default:register(u19.LandingPageShareLinkPayload)

local u145 = {}
u145.__index = u145

function u145.new(a1) -- Line: 1588; upvalues: u145 (val); types: a1: table?
    return (setmetatable(
        {
            page = if a1 == nil then nil else if a1.page ~= nil then a1.page else nil,
        },
        u145
    ))
end

function u145:encode() -- Line: 1599; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.page ~= nil then
        v1 = self.page:encode()
        local v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
        v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
        v2 = v4
        v3 = v5
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u145.decode(a1) -- Line: 1616; upvalues: u145 (val), proto (val), prop_types (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u145.new()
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
            v5.page = prop_types.StringProp.decode(v3)
        end
    end

    return v5
end

function u145:jsonEncode() -- Line: 1661
    local v1 = {}

    if self.page ~= nil then
        v1.page = self.page:jsonEncode()
    end

    return v1
end

function u145.jsonDecode(a1) -- Line: 1673; upvalues: u145 (val), prop_types (val); types: a1: table
    local v1 = u145.new()

    if a1.page ~= nil then
        v1.page = prop_types.StringProp.jsonDecode(a1.page)
    end

    return v1
end

u145.descriptor = {
    name = "LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload",
    fullName = "roblox.apppageplatform.shared.v1beta1.LandingPageShareLinkLiteralPayload",
}
u19.LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload = u145

typeRegistry.default:register(u19.LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload)

return {
    GenericShareLinkData = u19.GenericShareLinkData,
    GenericShareLinkData_GenericShareLinkLiteralData = u19.GenericShareLinkData_GenericShareLinkLiteralData,
    ShareLinkFetchData = u19.ShareLinkFetchData,
    ShareLinkFetchData_ShareLinkFetchLiteralData = u19.ShareLinkFetchData_ShareLinkFetchLiteralData,
    ShareLinkPayload = u19.ShareLinkPayload,
    ExperienceShareLinkPayload = u19.ExperienceShareLinkPayload,
    ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload = u19.ExperienceShareLinkPayload_ExperienceShareLinkLiteralPayload,
    EventShareLinkPayload = u19.EventShareLinkPayload,
    EventShareLinkPayload_EventShareLinkLiteralPayload = u19.EventShareLinkPayload_EventShareLinkLiteralPayload,
    LandingPageShareLinkPayload = u19.LandingPageShareLinkPayload,
    LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload = u19.LandingPageShareLinkPayload_LandingPageShareLinkLiteralPayload,
}