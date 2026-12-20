-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.proto
-- Decompile time: 14.13 ms

local base64 = require(script.base64)
require(script.message)
require(script.typeRegistry)

local u12 = {}

local function readVarIntBytes(a1, a2) -- Line: 21; types: a1: buffer, a2: number
    local v1, v2
    local v3 = 0
    local v4 = 0
    local v5 = 0
    local v6 = a2

    repeat
        v2 = bit32.band(buffer.readu8(a1, v6), 127)
        v3 = bit32.bor(v3, (bit32.lshift(v2, v5)))
        v4 = bit32.bor(v4, (bit32.lshift(v2, v5 - 32)))
        v5 = v5 + 7
        v6 = v6 + 1
    until not bit32.btest(v1, 128)

    return v3, v4, v6
end

function u12.readVarIntU64(a1, a2) -- Line: 38; upvalues: readVarIntBytes (val); types: a1: buffer, a2: number
    local v1, v2, v3 = readVarIntBytes(a1, a2)
    v1 = v2 * 4294967296 + v1

    return v1, v3
end

function u12.readVarIntU32(a1, a2) -- Line: 45; upvalues: readVarIntBytes (val); types: a1: buffer, a2: number
    local v1, v2, v3 = readVarIntBytes(a1, a2)
    return v1, v3
end

function u12.readVarIntI64(a1, a2) -- Line: 52; upvalues: readVarIntBytes (val); types: a1: buffer, a2: number
    local v1, v2, v3 = readVarIntBytes(a1, a2)
    local v4 = v1
    local v5 = v2
    local v6 = v3

    if v5 < 2147483648 then
        return v5 * 4294967296 + v4, v6
    end

    v4 = bit32.bnot(v4) + 1
    v5 = bit32.bnot(v5)

    if v4 > 4294967295 then
        v4 = 0
        v5 = v5 + 1
    end

    return -(v5 * 4294967296 + v4), v6
end

function u12.readVarIntI32(a1, a2) -- Line: 71; upvalues: readVarIntBytes (val); types: a1: buffer, a2: number
    local v1, v2, v3 = readVarIntBytes(a1, a2)
    local v4 = v1
    local v5 = v3

    if v4 < 2147483648 then
        return v4, v5
    end

    return v4 - 4294967296, v5
end

function u12.readVarIntS64(a1, a2) -- Line: 82; upvalues: readVarIntBytes (val); types: a1: buffer, a2: number
    local v1, v2, v3 = readVarIntBytes(a1, a2)
    local v4 = v1
    local v5 = v2
    local v6 = v3
    v1 = bit32.btest(v4, 1)

    if v1 then
        v4 = v4 + 1

        if v4 > 4294967295 then
            v4 = 0
            v5 = v5 + 1
        end
    end

    if v5 > 4294967295 then
        return -9.223372036854776e+18, v6
    end

    v4 = bit32.bor(bit32.rshift(v4, 1), (bit32.lshift(bit32.band(v5, 1), 31)))
    v5 = bit32.rshift(v5, 1)

    if v1 then
        return -(v5 * 4294967296 + v4), v6
    end

    return v5 * 4294967296 + v4, v6
end

function u12.readVarIntS32(a1, a2) -- Line: 113; upvalues: readVarIntBytes (val); types: a1: buffer, a2: number
    local v1, v2, v3 = readVarIntBytes(a1, a2)
    local v4 = v1
    local v5 = v3

    if bit32.btest(v4, 1) then
        return -(v4 + 1) / 2, v5
    end

    return v4 / 2, v5
end

u12.readVarInt = u12.readVarIntI64

function u12.readFloat(a1, a2) -- Line: 126; types: a1: buffer, a2: number
    return (buffer.readf32(a1, a2)), a2 + 4
end

function u12.readDouble(a1, a2) -- Line: 130; types: a1: buffer, a2: number
    return (buffer.readf64(a1, a2)), a2 + 8
end

function u12.readFixed32(a1, a2) -- Line: 134; types: a1: buffer, a2: number
    return (buffer.readu32(a1, a2)), a2 + 4
end

function u12.readSignedFixed32(a1, a2) -- Line: 138; types: a1: buffer, a2: number
    return (buffer.readi32(a1, a2)), a2 + 4
end

function u12.readFixed64(a1, a2) -- Line: 143; types: a1: buffer, a2: number
    local format = string.format
    local v1 = a2 + 4

    return (assert(tonumber((format("%08x", (buffer.readu32(a1, v1)))) .. (string.format("%08x", (buffer.readu32(a1, a2)))), 16), "Couldn't parse created hex")),
        a2 + 8
end

function u12.readSignedFixed64(a1, a2) -- Line: 151; types: a1: buffer, a2: number
    error("TODO: Read sfixed64")
end

function u12.readTag(a1, a2) -- Line: 155; upvalues: u12 (val); types: a1: buffer, a2: number
    local v1, v2 = u12.readVarInt(a1, a2)
    return (bit32.rshift(v1, 3)), (bit32.band(v1, 7)), v2
end

function u12.readBuffer(a1, a2) -- Line: 160; upvalues: u12 (val); types: a1: buffer, a2: number
    local v1, v2 = u12.readVarInt(a1, a2)
    local v3 = buffer.create(v1)

    buffer.copy(v3, 0, a1, v2, v1)

    return v3, v2 + v1
end

local function reserveBuffer(a1, a2, a3) -- Line: 167; types: a1: buffer, a2: number, a3: number
    if not (buffer.len(a1) - a2 < a3) then
        return a1
    end

    local v1 = buffer.create(3 ^ math.ceil((math.log(buffer.len(a1) + a3, 3))))
    buffer.copy(v1, 0, a1, 0, a2)

    return v1
end

u12.wireTypes = {
    varint = 0,
    i64 = 1,
    lengthDelimited = 2,
    sgroup = 3,
    egroup = 4,
    i32 = 5,
}

function u12.writeVarInt(a1, a2, a3)
    -- Line: 186
    -- upvalues: reserveBuffer (val)
    -- types: a1: buffer, a2: number, a3: number
    local v1, v2, v3

    if not (a3 >= 0) then
        v3 = -a3
        local v4 = bit32.bnot(v3 // 4294967296)
        local v5 = bit32.bnot(v3 % 4294967296) + 1

        if v5 == 4294967296 then
            v5 = 0
            v4 = v4 + 1
        end

        v1 = reserveBuffer(a1, a2, 10)
        local v6 = bit32.bor(128, (bit32.band(v5, 127)))

        buffer.writeu8(v1, a2, v6)

        local v7 = a2 + 1
        v6 = bit32.bor(128, (bit32.band(bit32.rshift(v5, 7), 127)))

        buffer.writeu8(v1, v7, v6)

        v7 = a2 + 2
        v6 = bit32.bor(128, (bit32.band(bit32.rshift(v5, 14), 127)))

        buffer.writeu8(v1, v7, v6)

        v7 = a2 + 3
        v6 = bit32.bor(128, (bit32.band(bit32.rshift(v5, 21), 127)))

        buffer.writeu8(v1, v7, v6)

        v7 = a2 + 4
        v6 = bit32.bor(128, bit32.lshift(bit32.band(v4, 7), 4), (bit32.rshift(v5, 28)))

        buffer.writeu8(v1, v7, v6)

        v7 = a2 + 5
        v6 = bit32.bor(128, (bit32.band(bit32.rshift(v4, 3), 127)))

        buffer.writeu8(v1, v7, v6)

        v7 = a2 + 6
        v6 = bit32.bor(128, (bit32.band(bit32.rshift(v4, 10), 127)))

        buffer.writeu8(v1, v7, v6)

        v7 = a2 + 7
        v6 = bit32.bor(128, (bit32.band(bit32.rshift(v4, 17), 127)))

        buffer.writeu8(v1, v7, v6)

        v7 = a2 + 8
        v6 = bit32.bor(128, (bit32.band(bit32.rshift(v4, 24), 127)))

        buffer.writeu8(v1, v7, v6)

        v7 = a2 + 9
        v6 = bit32.rshift(v4, 31)

        buffer.writeu8(v1, v7, v6)

        v2 = a2 + 10
    else
        local v8, v9
        v1, v2, v8 = a1, a2, a3

        repeat
            v1 = reserveBuffer(v1, v2, 1)
            v3 = v8 % 128
            v8 = v8 // 128
            v9 = if v8 ~= 0 then v3 + 128 else v3

            buffer.writeu8(v1, v2, v9)

            v2 = v2 + 1
        until v8 == 0
    end

    return v1, v2
end

function u12.writeVarIntZigZag(a1, a2, a3)
    -- Line: 225
    -- upvalues: reserveBuffer (val)
    -- types: a1: buffer, a2: number, a3: number
    local v1, v2, v3
    local v4 = a3 < 0
    local v5 = math.abs(a3)
    local v6 = v5 // 4294967296
    local v7 = v5 % 4294967296
    local v8 = bit32.extract(v7, 31)
    v7 = bit32.lshift(v7, 1)
    v6 = bit32.bor(bit32.lshift(v6, 1), v8)

    if v4 then
        v7 = v7 - 1

        if v7 < 0 then
            v7 = 4294967295
            v6 = v6 - 1
        end
    end

    local v9, v10 = a1, a2

    repeat
        v9 = reserveBuffer(v9, v10, 1)
        v2 = v7 % 128
        v7 = bit32.bor(bit32.rshift(v7, 7), (bit32.lshift(bit32.band(v6, 127), 25)))
        v6 = bit32.rshift(v6, 7)
        v3 = false

        if v7 == 0 then
            v3 = v6 == 0
        end

        v1 = if not v3 then v2 + 128 else v2
        buffer.writeu8(v9, v10, v1)

        v10 = v10 + 1
    until v3

    return v9, v10
end

function u12.writeFloat(a1, a2, a3)
    -- Line: 259
    -- upvalues: reserveBuffer (val)
    -- types: a1: buffer, a2: number, a3: number
    local v1 = reserveBuffer(a1, a2, 4)
    buffer.writef32(v1, a2, a3)

    return v1, a2 + 4
end

function u12.writeDouble(a1, a2, a3)
    -- Line: 265
    -- upvalues: reserveBuffer (val)
    -- types: a1: buffer, a2: number, a3: number
    local v1 = reserveBuffer(a1, a2, 8)
    buffer.writef64(v1, a2, a3)

    return v1, a2 + 8
end

function u12.writeFixed32(a1, a2, a3)
    -- Line: 271
    -- upvalues: reserveBuffer (val)
    -- types: a1: buffer, a2: number, a3: number
    local v1 = reserveBuffer(a1, a2, 4)
    buffer.writeu32(v1, a2, a3)

    return v1, a2 + 4
end

function u12.writeSignedFixed32(a1, a2, a3)
    -- Line: 277
    -- upvalues: reserveBuffer (val)
    -- types: a1: buffer, a2: number, a3: number
    local v1 = reserveBuffer(a1, a2, 4)
    buffer.writei32(v1, a2, a3)

    return v1, a2 + 4
end

function u12.writeFixed64(a1, a2, a3)
    -- Line: 283
    -- upvalues: reserveBuffer (val)
    -- types: a1: buffer, a2: number, a3: number
    local v1 = reserveBuffer(a1, a2, 8)
    local v2 = string.format("%016x", a3)
    local v3 = assert(tonumber(v2:sub(9, 16), 16), "Couldn't parse created hex")

    buffer.writeu32(v1, a2, v3)

    local v4 = a2 + 4
    v3 = assert(tonumber(v2:sub(1, 8), 16), "Couldn't parse created hex")

    buffer.writeu32(v1, v4, v3)

    return v1, a2 + 8
end

function u12.writeSignedFixed64(a1, a2, a3) -- Line: 294; types: a1: buffer, a2: number, a3: number
    error("TODO: Write sfixed64")
end

function u12.writeTag(a1, a2, a3, a4)
    -- Line: 298
    -- upvalues: u12 (val)
    -- types: a1: buffer, a2: number, a3: number, a4: number
    return u12.writeVarInt(a1, a2, bit32.lshift(a3, 3) + a4)
end

function u12.writeBuffer(a1, a2, a3, a4)
    -- Line: 302
    -- upvalues: u12 (val), reserveBuffer (val)
    -- types: a1: buffer, a2: number, a3: buffer, a4: number
    local v1, v2 = u12.writeVarInt(a1, a2, a4)
    local v3 = v2
    local v4 = reserveBuffer(v1, v3, a4)

    buffer.copy(v4, v3, a3, 0, a4)

    return v4, v3 + a4
end

function u12.writeString(a1, a2, a3) -- Line: 311; upvalues: u12 (val); types: a1: buffer, a2: number, a3: string
    return u12.writeBuffer(a1, a2, buffer.fromstring(a3), #a3)
end

u12.json = {}

function u12.json.serializeNumber(a1) -- Line: 317; types: a1: number
    if a1 == (1 / 0) then
        return "Infinity"
    end

    if a1 == (-1 / 0) then
        return "-Infinity"
    end

    if a1 ~= a1 then
        return "NaN"
    end

    return a1
end

function u12.json.deserializeNumber(a1) -- Line: 325
    if a1 == "Infinity" then
        return (1 / 0)
    end

    if a1 == "-Infinity" then
        return (-1 / 0)
    end

    if a1 == "NaN" then
        return (0 / 0)
    end

    if typeof(a1) ~= "string" then
        return a1
    end

    local v1 = tonumber(a1)
    assert(v1 ~= nil, "Number given that could not be parsed")

    return v1
end

function u12.json.serializeBuffer(a1) -- Line: 341; upvalues: base64 (val); types: a1: buffer
    return base64.encode(buffer.tostring(a1))
end

function u12.json.deserializeBuffer(a1) -- Line: 345; upvalues: base64 (val); types: a1: string
    return buffer.fromstring(base64.decode(a1))
end

return u12