-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.EnhancedVideo.EnhancedVideo.EnhancedVideoStore
-- Decompile time: 3.02 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Signals = require(Parent.Signals)
local t = require(Parent.t)
local Loggers = require(Parent.Loggers)
local EnhancedVideoTelemetry = require(Parent_2.EnhancedVideoTelemetry)
local flaggedMutedError = Loggers.flaggedMutedError
local createSignal = Signals.createSignal
local serveEnhancedVideo = require(Parent_2.serveEnhancedVideo)

require(Parent_2.Types)

local u31 = t.interface({
    adDisclosureText = t.string,
    showAdPreferencesUrl = t.boolean,
    videoAssetId = t.string,
    timelineJson = t.optional(t.string),
})

function createEnhancedVideoStore()
    -- Line: 35
    -- upvalues: createSignal (val), serveEnhancedVideo (val), u31 (val), flaggedMutedError (val)
    -- upvalues: EnhancedVideoTelemetry (val)
    local v1, u3 = createSignal("")
    local v2, u7 = createSignal(false)
    local v3, u11 = createSignal("")
    local v4, u15 = createSignal("")

    return {
        getAdDisclosureText = v1,
        getShowAdPreferencesUrl = v2,
        getVideoAssetId = v3,
        getTimelineJson = v4,
        fetchInitialData = function(a1, a2)
            -- Line: 41
            -- upvalues: serveEnhancedVideo (upval), u31 (upval), flaggedMutedError (upval), u3 (val), u7 (val)
            -- upvalues: u11 (val), u15 (val), EnhancedVideoTelemetry (upval)
            -- types: a2: number
            return ((serveEnhancedVideo(a1, a2)):andThen(function(a1)
                -- Line: 43
                -- upvalues: u31 (upval), flaggedMutedError (upval), a2 (val), u3 (upval), u7 (upval), u11 (upval)
                -- upvalues: u15 (upval)
                local responseBody = a1.responseBody

                if not u31(responseBody) then
                    flaggedMutedError("EnhancedVideo_InvalidResponseSchema", (("Response does not match expected schema for universe %*"):format(a2)))
                    return nil
                end

                u3(responseBody.adDisclosureText)
                u7(responseBody.showAdPreferencesUrl)
                u11(responseBody.videoAssetId)

                local v1 = responseBody.timelineJson or ""
                u15(v1)

                return {videoAssetId = responseBody.videoAssetId, timelineJson = v1}
            end)):catch(function(a1) -- Line: 62; upvalues: EnhancedVideoTelemetry (upval)
                EnhancedVideoTelemetry.logServeEnhancedVideoError((tostring(a1)))
                return nil
            end)
        end,
    }
end

return Signals.createComputed(createEnhancedVideoStore)