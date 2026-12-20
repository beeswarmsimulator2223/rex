-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.createSduiStreamingResponseHandler
-- Decompile time: 5.74 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local SduiStreamingResponseUtils = require(SduiSharedUtilities.SduiStreamingResponseUtils)

return function(a1) -- Line: 20; upvalues: SduiStreamingResponseUtils (val); types: a1: table
    local u1 = 0
    local u2 = nil
    local u3 = nil
    local u4 = ""

    local function processExtractedFrames(a1_2)
        -- Line: 28
        -- upvalues: a1 (val), u1 (ref), u2 (ref), u3 (ref)
        -- types: a1_2: table
        local v1, v2

        for i, j in a1_2 do
            v1, v2 = a1.processFrame(j)

            if not v1 then
                u3 = v2
                return
            else
                u1 = u1 + 1
                u2 = v2
            end
        end
    end

    local function extractAndProcessFrames(a1)
        -- Line: 41
        -- upvalues: SduiStreamingResponseUtils (upval), u3 (ref), u4 (ref), processExtractedFrames (val)
        -- types: a1: string
        local success, err, v1 = pcall(SduiStreamingResponseUtils.extractFrames, a1)

        if not success then
            u3 = err
            return
        end

        u4 = v1
        processExtractedFrames(err)
    end

    return {
        handleChunk = function(a1_2)
            -- Line: 52
            -- upvalues: a1 (val), u3 (ref), u4 (ref), SduiStreamingResponseUtils (upval), processExtractedFrames (val)
            -- types: a1_2: string
            a1.loadTimer.logUiStreamChunkReceived()

            if #a1_2 ~= 0 and u3 == nil then
                u4 = u4 .. a1_2
                local v1 = u4
                local success, err, v2 = pcall(SduiStreamingResponseUtils.extractFrames, v1)

                if not success then
                    u3 = err
                    return
                end

                u4 = v2
                processExtractedFrames(err)
            end
        end,
        finalize = function(a1_2)
            -- Line: 63
            -- upvalues: u1 (ref), SduiStreamingResponseUtils (upval), u4 (ref), u3 (ref), processExtractedFrames (val)
            -- upvalues: a1 (val), u2 (ref)
            if u1 == 0 and not SduiStreamingResponseUtils.isEmptyResponseBody(a1_2) then
                local v1 = if typeof(a1_2) ~= "buffer" then a1_2 else buffer.tostring(a1_2)

                if typeof(v1) == "string" and #v1 > 0 then
                    local success, err, v2 = pcall(SduiStreamingResponseUtils.extractFrames, v1)

                    if success then
                        u4 = v2
                        processExtractedFrames(err)
                    else
                        u3 = err
                    end
                end
            end

            if u3 ~= nil then
                return {ok = false, value = u3}
            end

            if #u4 > 0 then
                return {
                    ok = false,
                    value = ("Streaming response for %* ended with %* undecoded bytes remaining"):format(a1.configKey, #u4),
                }
            end

            if u1 > 0 then
                return {ok = true, value = u2}
            end

            return {
                ok = false,
                value = ("Streaming request for %* completed without receiving data"):format(a1.configKey),
            }
        end,
    }
end