-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment.decodeMomentSceneProto
-- Decompile time: 3.80 ms

local function readVarint(a1, a2) -- Line: 16; types: a1: buffer, a2: number
    local v1
    local v2 = 0
    local v3 = 1
    local v4, v5 = a1, a2

    for i = 1, 10 do
        if buffer.len(v4) <= v5 then
            error("MomentScene protobuf ended inside a varint")
        end

        v1 = buffer.readu8(v4, v5)
        v5 = v5 + 1
        v2 = v2 + bit32.band(v1, 127) * v3

        if v1 < 128 then
            return v2, v5
        end

        v3 = v3 * 128
    end

    error("MomentScene protobuf contains an invalid varint")
end

local function readLengthDelimited(a1, a2) -- Line: 34; upvalues: readVarint (val); types: a1: buffer, a2: number
    local v1, v2 = readVarint(a1, a2)
    local v3 = v1
    local v4 = v2
    v1 = v4 + v3

    if v3 < 0 or buffer.len(a1) < v1 then
        error("MomentScene protobuf contains an invalid byte field")
    end

    return (buffer.readstring(a1, v4, v3)), v1
end

local function skipField(a1, a2, a3)
    -- Line: 44
    -- upvalues: readVarint (val), readLengthDelimited (val)
    -- types: a1: buffer, a2: number, a3: number
    local v1, v2

    if a3 == 0 then
        v1, v2 = readVarint(a1, a2)
        return v2
    end

    if a3 == 1 then
        a2 = a2 + 8

        if buffer.len(a1) < a2 then
            error("MomentScene protobuf ended inside a fixed-width field")
        end

        return a2
    end

    if a3 == 2 then
        v1, v2 = readLengthDelimited(a1, a2)
        return v2
    end

    if a3 ~= 5 then
        error((("MomentScene protobuf uses unsupported wire type %*"):format(a3)))
    else
        a2 = a2 + 4
    end

    if buffer.len(a1) < a2 then
        error("MomentScene protobuf ended inside a fixed-width field")
    end

    return a2
end

return function(a1)
    -- Line: 66
    -- upvalues: readVarint (val), readLengthDelimited (val), skipField (val)
    -- types: a1: buffer
    local v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = 0
    local v9 = a1

    while v8 < buffer.len(v9) do
        v2, v3 = readVarint(v9, v8)
        v1 = v2
        v8 = v3
        v2 = math.floor(v1 / 8)
        v3 = v1 % 8

        if v2 == 0 then
            error("MomentScene protobuf contains field number zero")
        end

        if v2 == 1 or v2 == 5 then
            if v3 ~= 2 then
                error((("MomentScene protobuf field %* has the wrong wire type"):format(v2)))
            end

            v5, v6 = readLengthDelimited(v9, v8)
            v4 = v5
            v8 = v6

            if v2 ~= 1 then
                v7.emote_name = v4
            else
                v7.camera_metadata = v4
            end
        elseif not (v2 >= 2) or not (v2 <= 4) then
            v8 = skipField(v9, v8, v3)
        else
            if v3 ~= 0 then
                error((("MomentScene protobuf field %* has the wrong wire type"):format(v2)))
            end

            v5, v6 = readVarint(v9, v8)
            v4 = v5
            v8 = v6

            if v2 == 2 then
                v7.outfit_id = v4
            elseif v2 ~= 3 then
                v7.background_asset_id = v4
            else
                v7.emote_asset_id = v4
            end
        end
    end

    return v7
end