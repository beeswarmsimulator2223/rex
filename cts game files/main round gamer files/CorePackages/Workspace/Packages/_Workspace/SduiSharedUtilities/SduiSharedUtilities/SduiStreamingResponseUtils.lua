-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiStreamingResponseUtils
-- Decompile time: 2.88 ms

local function readFrameLength(a1, a2) -- Line: 27; types: a1: string, a2: number
    local v1
    local v2 = 0
    local v3 = 1

    for i = a2, (math.min(a2 + 5 - 1, #a1)) do
        v1 = string.byte(a1, i)
        v2 = v2 + v1 % 128 * v3

        if v1 < 128 then
            return v2, i - a2 + 1
        end

        v3 = v3 * 128
    end

    if 5 <= #a1 - a2 + 1 then
        error("Frame length varint exceeds maximum size")
    end

    return nil, 0
end

return {
    isEmptyResponseBody = function(a1) -- Line: 9
        if a1 == nil then
            return true
        end

        if typeof(a1) == "string" then
            return a1 == ""
        end

        if typeof(a1) == "buffer" then
            return buffer.len(a1) == 0
        end

        return false
    end,
    extractFrames = function(a1) -- Line: 51; upvalues: readFrameLength (val); types: a1: string
        local v1, v2, v3, v4
        local v5 = {}
        local v6 = 1
        local v7 = a1

        while v6 <= #v7 do
            v1, v2 = readFrameLength(v7, v6)

            if v1 == nil then
                break
            end

            if v1 == 0 then
                error("Frame length of zero is not a valid frame")
            end

            if v1 > 52428800 then
                error((("Frame length %* exceeds maximum supported size"):format(v1)))
            end

            v3 = v6 + v2
            v4 = v3 + v1 - 1

            if #v7 < v4 then
                break
            end

            table.insert(v5, (string.sub(v7, v3, v4)))

            v6 = v4 + 1
        end

        return v5, (string.sub(v7, v6))
    end,
}