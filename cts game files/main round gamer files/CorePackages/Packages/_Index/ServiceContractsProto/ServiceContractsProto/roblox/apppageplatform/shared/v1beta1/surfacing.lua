-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.surfacing
-- Decompile time: 12.14 ms

local proto = require(script.Parent.Parent.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)
local u19 = {}
local u20 = {}
u20.__index = u20

function u20.new(a1) -- Line: 87; upvalues: u20 (val); types: a1: table?
    return (setmetatable(
        {
            kind = if a1 == nil then nil else if a1.kind ~= nil then a1.kind else nil,
        },
        u20
    ))
end

function u20:encode() -- Line: 93; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.kind ~= nil then
        local v4, v5

        if self.kind.type == "peek_view" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 1, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        elseif self.kind.type == "full_page" then
            v1 = self.kind.value:encode()
            v4, v5 = proto.writeTag(v2, v3, 2, proto.wireTypes.lengthDelimited)
            v4, v5 = proto.writeBuffer(v4, v5, v1, buffer.len(v1))
            v2 = v4
            v3 = v5
        end
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u20.decode(a1) -- Line: 114; upvalues: u20 (val), proto (val), u19 (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u20.new()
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
            v6.kind = {type = "peek_view", value = u19.PeekView.decode(v4)}
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5 + v4
        else
            v4, v5 = proto.readBuffer(v8, v7)
            v7 = v5
            v6.kind = {type = "full_page", value = u19.FullPage.decode(v4)}
        end
    end

    return v6
end

function u20:jsonEncode() -- Line: 162
    local v1 = {}

    if self.kind ~= nil then
        if self.kind.type == "peek_view" then
            v1.peekView = self.kind.value:jsonEncode()
            return v1
        end

        if self.kind.type == "full_page" then
            v1.fullPage = self.kind.value:jsonEncode()
        end
    end

    return v1
end

function u20.jsonDecode(a1) -- Line: 176; upvalues: u20 (val), u19 (val); types: a1: table
    local v1 = u20.new()

    if a1.peek_view ~= nil then
        v1.kind = {type = "peek_view", value = u19.PeekView.jsonDecode(a1.peek_view)}
    end

    if a1.peekView ~= nil then
        v1.kind = {type = "peek_view", value = u19.PeekView.jsonDecode(a1.peekView)}
    end

    if a1.full_page ~= nil then
        v1.kind = {type = "full_page", value = u19.FullPage.jsonDecode(a1.full_page)}
    end

    if a1.fullPage ~= nil then
        v1.kind = {type = "full_page", value = u19.FullPage.jsonDecode(a1.fullPage)}
    end

    return v1
end

u20.descriptor = {name = "Surfacing", fullName = "roblox.apppageplatform.shared.v1beta1.Surfacing"}
u19.Surfacing = u20

typeRegistry.default:register(u19.Surfacing)

local u32 = {}
u32.__index = u32

function u32.new(a1) -- Line: 212; upvalues: u32 (val); types: a1: table?
    return (setmetatable(
        {
            height_offset = if a1 == nil then nil else if a1.height_offset ~= nil then a1.height_offset else nil,
        },
        u32
    ))
end

function u32:encode() -- Line: 218; upvalues: proto (val)
    local v1
    local v2 = buffer.create(0)
    local v3 = 0

    if self.height_offset ~= nil then
        local v4
        v1, v4 = proto.writeTag(v2, v3, 1, proto.wireTypes.varint)
        v1, v4 = proto.writeVarInt(v1, v4, self.height_offset)
        v2 = v1
        v3 = v4
    end

    v1 = buffer.create(v3)
    buffer.copy(v1, 0, v2, 0, v3)

    return v1
end

function u32.decode(a1) -- Line: 232; upvalues: u32 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4
    local v5 = u32.new()
    local v6 = 0
    local v7 = a1

    while v6 < buffer.len(v7) do
        v2, v3, v4 = proto.readTag(v7, v6)
        v1 = v3
        v6 = v4

        if v1 ~= proto.wireTypes.varint then
            if v1 == proto.wireTypes.lengthDelimited then
                v3, v4 = proto.readVarInt(v7, v6)
                v6 = v4 + v3
            elseif v1 == proto.wireTypes.i32 then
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
            v6 = v4
        else
            v3, v4 = proto.readVarIntI32(v7, v6)
            v6 = v4
            v5.height_offset = v3
        end
    end

    return v5
end

function u32:jsonEncode() -- Line: 275
    local v1 = {}

    if self.height_offset ~= nil then
        v1.heightOffset = self.height_offset
    end

    return v1
end

function u32.jsonDecode(a1) -- Line: 285; upvalues: u32 (val); types: a1: table
    local v1 = u32.new()

    if a1.height_offset ~= nil then
        v1.height_offset = a1.height_offset
    end

    if a1.heightOffset ~= nil then
        v1.height_offset = a1.heightOffset
    end

    return v1
end

u32.descriptor = {name = "PeekView", fullName = "roblox.apppageplatform.shared.v1beta1.PeekView"}
u19.PeekView = u32

typeRegistry.default:register(u19.PeekView)

local u44 = {}
u44.__index = u44

function u44.new(a1) -- Line: 313; upvalues: u44 (val); types: a1: table?
    local v1 = {
        content_top_padding = if a1 == nil then
            nil
        else
            if a1.content_top_padding ~= nil then a1.content_top_padding else nil,
    }
    v1.cover_bottom_navigation = if a1 == nil then
        nil
    else
        if a1.cover_bottom_navigation ~= nil then a1.cover_bottom_navigation else nil
    v1.force_dark_mode = if a1 == nil then
        nil
    else
        if a1.force_dark_mode ~= nil then a1.force_dark_mode else nil

    return (setmetatable(v1, u44))
end

function u44:encode() -- Line: 325; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if self.content_top_padding ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, self.content_top_padding)
        v3 = v1
        v4 = v2
    end

    if self.cover_bottom_navigation ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.cover_bottom_navigation then 0 else 1)
        v3 = v1
        v4 = v2
    end

    if self.force_dark_mode ~= nil then
        v1, v2 = proto.writeTag(v3, v4, 3, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, if not self.force_dark_mode then 0 else 1)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u44.decode(a1) -- Line: 349; upvalues: u44 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u44.new()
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
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.content_top_padding = v4
        elseif v1 == 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.cover_bottom_navigation = v4
        elseif v1 ~= 3 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
            v4 = v4 ~= 0
            v6.force_dark_mode = v4
        end
    end

    return v6
end

function u44:jsonEncode() -- Line: 402
    local v1 = {}

    if self.content_top_padding ~= nil then
        v1.contentTopPadding = self.content_top_padding
    end

    if self.cover_bottom_navigation ~= nil then
        v1.coverBottomNavigation = self.cover_bottom_navigation
    end

    if self.force_dark_mode ~= nil then
        v1.forceDarkMode = self.force_dark_mode
    end

    return v1
end

function u44.jsonDecode(a1) -- Line: 420; upvalues: u44 (val); types: a1: table
    local v1 = u44.new()

    if a1.content_top_padding ~= nil then
        v1.content_top_padding = a1.content_top_padding
    end

    if a1.contentTopPadding ~= nil then
        v1.content_top_padding = a1.contentTopPadding
    end

    if a1.cover_bottom_navigation ~= nil then
        v1.cover_bottom_navigation = a1.cover_bottom_navigation
    end

    if a1.coverBottomNavigation ~= nil then
        v1.cover_bottom_navigation = a1.coverBottomNavigation
    end

    if a1.force_dark_mode ~= nil then
        v1.force_dark_mode = a1.force_dark_mode
    end

    if a1.forceDarkMode ~= nil then
        v1.force_dark_mode = a1.forceDarkMode
    end

    return v1
end

u44.descriptor = {name = "FullPage", fullName = "roblox.apppageplatform.shared.v1beta1.FullPage"}
u19.FullPage = u44

typeRegistry.default:register(u19.FullPage)

return {Surfacing = u19.Surfacing, PeekView = u19.PeekView, FullPage = u19.FullPage}