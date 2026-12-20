-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.google.protobuf.timestamp
-- Decompile time: 5.24 ms

local proto = require(script.Parent.Parent.Parent.proto)
local typeRegistry = require(script.Parent.Parent.Parent.proto.typeRegistry)
local v1 = {}
local u16 = {}
u16.__index = u16

function u16.new(a1) -- Line: 41; upvalues: u16 (val); types: a1: table?
    local v1 = {
        seconds = if a1 == nil then 0 else if a1.seconds ~= nil then a1.seconds else 0,
    }
    v1.nanos = if a1 == nil then 0 else if a1.nanos ~= nil then a1.nanos else 0

    return (setmetatable(v1, u16))
end

function u16.encode(a1) -- Line: 48; upvalues: proto (val)
    local v1, v2
    local v3 = buffer.create(0)
    local v4 = 0

    if a1.seconds ~= nil and a1.seconds ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 1, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.seconds)
        v3 = v1
        v4 = v2
    end

    if a1.nanos ~= nil and a1.nanos ~= 0 then
        v1, v2 = proto.writeTag(v3, v4, 2, proto.wireTypes.varint)
        v1, v2 = proto.writeVarInt(v1, v2, a1.nanos)
        v3 = v1
        v4 = v2
    end

    v1 = buffer.create(v4)
    buffer.copy(v1, 0, v3, 0, v4)

    return v1
end

function u16.decode(a1) -- Line: 67; upvalues: u16 (val), proto (val); types: a1: buffer
    local v1, v2, v3, v4, v5
    local v6 = u16.new()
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
            v6.seconds = v4
        elseif v1 ~= 2 then
            v4, v5 = proto.readVarInt(v8, v7)
            v7 = v5
        else
            v4, v5 = proto.readVarIntI32(v8, v7)
            v7 = v5
            v6.nanos = v4
        end
    end

    return v6
end

local function serializeFractionalNanos(a1) -- Line: 115; types: a1: number
    if a1 % 1000000 == 0 then
        return string.format(".%03d", a1)
    end

    if a1 % 1000 == 0 then
        return string.format(".%06d", a1)
    end

    return string.format(".%09d", a1)
end

local function deserializeFractionalNanos(a1) -- Line: 125; types: a1: string
    local v1 = assert(tonumber(a1), "Invalid nanos string received, couldn't turn into a number")

    for i = #a1 + 1, 9 do
        v1 = v1 + 10 ^ (i - 1)
    end

    return v1
end

function u16.jsonEncode(a1) -- Line: 134; upvalues: serializeFractionalNanos (val)
    if 253402300799 < a1.seconds then
        error("Invalid timestamp provided: years after 9999 are not supported")
    end

    if a1.seconds < -62135596800 then
        error("Invalid timestamp provided: years before 0001 are not supported")
    end

    local v1 = os.date("!*t", a1.seconds or 0)

    if v1 == nil then
        error("Invalid timestamp provided: exceeded supported timestamp range on this platform")
    end

    return string.format("%04d-%02d-%02dT%02d:%02d:%02d%sZ", v1.year, v1.month, v1.day, v1.hour, v1.min, v1.sec, if a1.nanos ~= 0 then serializeFractionalNanos(a1.nanos) else "")
end

function u16.jsonDecode(a1) -- Line: 160; upvalues: u16 (val)
    local v1, v2, v3, v4, v5, v6, v7 = string.match(a1, "^([0-9]+)-([0-9]+)-([0-9]+)T([0-9]+):([0-9]+):([0-9]+)(.*)Z$")

    if v1 == nil
        or v2 == nil
        or v3 == nil
        or v4 == nil
        or v5 == nil
        or v6 == nil
        or v7 == nil then
        error("Invalid timestamp provided")
    end

    local v8 = 0

    if #v7 ~= 0 then
        local v9 = string.match(v7, "^%.([0-9]+)$")

        if v9 == nil then
            error("Invalid nanoseconds provided in timestamp: `" .. v7 .. "`")
        end

        v8 = assert(tonumber(v9), "Invalid nanos string received, couldn't turn into a number")

        for i = #v9 + 1, 9 do
            v8 = v8 + 10 ^ (i - 1)
        end
    end

    return u16.new({
        seconds = os.time({
            year = assert(tonumber(v1), "Invalid formatted year"),
            month = assert(tonumber(v2), "Invalid formatted month"),
            day = assert(tonumber(v3), "Invalid formatted day"),
            hour = assert(tonumber(v4), "Invalid formatted hour"),
            min = assert(tonumber(v5), "Invalid formatted min"),
            sec = assert(tonumber(v6), "Invalid formatted sec"),
        }),
        nanos = v8,
    })
end

u16.descriptor = {name = "Timestamp", fullName = "google.protobuf.Timestamp"}
v1.Timestamp = u16

typeRegistry.default:register(v1.Timestamp)

return {Timestamp = v1.Timestamp}