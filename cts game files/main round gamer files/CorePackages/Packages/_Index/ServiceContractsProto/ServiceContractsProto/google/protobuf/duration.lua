-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.google.protobuf.duration
-- Decompile time: 5.84 ms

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

local function serializeFractionalNanos(a1) -- Line: 122; types: a1: number
    local v1 = tostring(a1 * (math.sign(a1)))
    local v2 = string.rep("0", 9 - #v1)

    while v1:sub(-1) == "0" do
        v1 = v1:sub(1, -2)
    end

    return ((".%*%*s"):format(v2, v1))
end

local function deserializeFractionalNanos(a1) -- Line: 139; types: a1: string
    local v1 = assert(tonumber(a1), "Invalid nanos string received, couldn't turn into a number")

    for i = #a1 + 1, 9 do
        v1 = v1 * 10
    end

    return v1
end

function u16.jsonEncode(a1) -- Line: 148; upvalues: serializeFractionalNanos (val)
    local v1 = true

    if a1.seconds ~= nil then
        v1 = false

        if -315576000000 <= a1.seconds then
            v1 = a1.seconds <= 315576000000
        end
    end

    assert(v1, "Seconds out of range")

    v1 = true

    if a1.nanos ~= nil then
        v1 = false

        if -999999999 <= a1.nanos then
            v1 = a1.nanos <= 999999999
        end
    end

    assert(v1, "Nanoseconds out of range")

    if a1.nanos ~= nil and a1.nanos ~= 0 and a1.nanos % 1000000000 ~= 0 then
        return string.format("%s%d%s", if a1.seconds ~= 0 then "" else if math.sign(a1.nanos) ~= -1 then "" else "-", a1.seconds or 0, (serializeFractionalNanos(a1.nanos)))
    end

    return (("%*s"):format(a1.seconds))
end

function u16.jsonDecode(a1) -- Line: 167; upvalues: u16 (val)
    local v1
    local v2 = string.match(a1, "^([%-0-9]+)s$")
    local v3 = 0

    if v2 == nil then
        local v4, v5 = string.match(a1, "^([%-0-9]+)%.([0-9]+)s$")
        assert(v4 ~= nil, "Invalid duration string received--seconds provided are invalid")
        assert(v5 ~= nil, "Invalid duration string received--nanos provided are invalid")

        v1 = assert(tonumber(v4), "Invalid duration string received--seconds provided are invalid")
        local v6 = assert(tonumber(v5), "Invalid nanos string received, couldn't turn into a number")

        for i = #v5 + 1, 9 do
            v6 = v6 * 10
        end

        v3 = v6 * (if v4:sub(1, 1) ~= "-" then 1 else -1)
    else
        v1 = assert(tonumber(v2), "Invalid duration string received--was formatted as just having seconds, but wasn't a properly formatted int")
    end

    if v1 > 315576000000 then
        error((("Duration seconds cannot exceed %*"):format(315576000000)))
    elseif v1 < -315576000000 then
        error((("Duration seconds cannot be less than %*"):format(-315576000000)))
    end

    return u16.new({seconds = v1, nanos = v3})
end

u16.descriptor = {name = "Duration", fullName = "google.protobuf.Duration"}
v1.Duration = u16

typeRegistry.default:register(v1.Duration)

return {Duration = v1.Duration}