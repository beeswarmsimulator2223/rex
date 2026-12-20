-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiLoadTimer
-- Decompile time: 8.32 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SduiPageAnalytics = require(SduiSharedUtilities.SduiPageAnalytics)

require(SduiSharedUtilities.SduiIntegrationTypes)

local FFlagLuaAppSduiStreamingFirstDataTiming = require(Parent.SharedFlags).FFlagLuaAppSduiStreamingFirstDataTiming

return {
    createLoadTimer = function(a1, a2)
        -- Line: 86
        -- upvalues: FFlagLuaAppSduiStreamingFirstDataTiming (val), SduiPageAnalytics (val)
        -- types: a1: string, a2: function?
        local u2 = nil
        local u3 = nil
        local u4 = {}
        local u5 = nil
        local u6 = "NotStarted"
        local u7 = nil
        local u8 = nil

        local function calculateDuration(a1, a2) -- Line: 100; upvalues: u4 (val); types: a1: string, a2: string
            local v1 = u4[a1]
            local v2 = u4[a2]

            if v1 and v2 then
                return (v2 - v1) * 1000
            end

            return nil
        end

        local function finish()
            -- Line: 117
            -- upvalues: u6 (ref), u2 (ref), u3 (ref), FFlagLuaAppSduiStreamingFirstDataTiming (upval), u4 (val)
            -- upvalues: u5 (ref), u7 (ref), a1 (val), u8 (ref), a2 (val), SduiPageAnalytics (upval)
            if u6 == "Running" and u2 ~= nil then
                local v1, v2, v3
                u6 = "Finished"
                u3 = os.clock()
                local v4 = (u3 - u2) * 1000

                if not FFlagLuaAppSduiStreamingFirstDataTiming then
                    local UiRequestQueued_3 = u4.UiRequestQueued
                    local UiResponseReceived_2 = u4.UiResponseReceived
                    v1 = if not UiRequestQueued_3 then
                        nil
                    else
                        if not UiResponseReceived_2 then
                            nil
                        else
                            (UiResponseReceived_2 - UiRequestQueued_3) * 1000
                else
                    local UiRequestQueued = u4.UiRequestQueued
                    local UiStreamChunkReceived = u4.UiStreamChunkReceived
                    v2 = if not UiRequestQueued then
                        nil
                    else
                        if not UiStreamChunkReceived then
                            nil
                        else
                            (UiStreamChunkReceived - UiRequestQueued) * 1000
                    local UiRequestQueued_2 = u4.UiRequestQueued
                    local UiResponseReceived = u4.UiResponseReceived
                    v3 = if not UiRequestQueued_2 then
                        nil
                    else
                        if not UiResponseReceived then
                            nil
                        else
                            (UiResponseReceived - UiRequestQueued_2) * 1000
                    v1 = if not v2 then
                        v2 or v3
                    else
                        if not v3 then v2 or v3 else math.min(v2, v3)
                end

                local ResponseDecodeBegin = u4.ResponseDecodeBegin
                local ResponseDecodeEnd = u4.ResponseDecodeEnd
                v2 = if not ResponseDecodeBegin then
                    nil
                else
                    if not ResponseDecodeEnd then nil else (ResponseDecodeEnd - ResponseDecodeBegin) * 1000
                local ResponseDataUpdateBegin = u4.ResponseDataUpdateBegin
                local ResponseDataUpdateEnd = u4.ResponseDataUpdateEnd
                v3 = if not ResponseDataUpdateBegin then
                    nil
                else
                    if not ResponseDataUpdateEnd then
                        nil
                    else
                        (ResponseDataUpdateEnd - ResponseDataUpdateBegin) * 1000
                local SduiTreeBuildBegin = u4.SduiTreeBuildBegin
                local SduiTreeBuildEnd = u4.SduiTreeBuildEnd
                local v5 = {
                    totalDurationMs = v4,
                    uiRequestDurationMs = v1,
                    responseDecodeDurationMs = v2,
                    sduiTreeBuildDurationMs = if not SduiTreeBuildBegin then
                        nil
                    else
                        if not SduiTreeBuildEnd then nil else (SduiTreeBuildEnd - SduiTreeBuildBegin) * 1000,
                    dataUpdateDurationMs = v3,
                    netRoundTripTimeMs = u5 and u5.RoundTripTime and u5.RoundTripTime * 1000,
                    netDurationReceiveResponseMs = u5 and u5.DurationReceiveResponse and u5.DurationReceiveResponse * 1000,
                    requestStatus = u7,
                    pageKey = a1,
                    startSource = u8 or "unknown",
                }
                local SduiClientHintsBegin = u4.SduiClientHintsBegin
                local SduiClientHintsEnd = u4.SduiClientHintsEnd
                v5.clientHintsDurationMs = if not SduiClientHintsBegin then
                    nil
                else
                    if not SduiClientHintsEnd then
                        nil
                    else
                        (SduiClientHintsEnd - SduiClientHintsBegin) * 1000

                if a2 then
                    a2(v5)
                    return
                end

                SduiPageAnalytics.sendLoadTimerEvent(v5)
            end
        end

        local function logTimestamp(a1) -- Line: 174; upvalues: u4 (val); types: a1: string
            u4[a1] = (os.clock())
        end

        return {
            start = function(a1) -- Line: 110; upvalues: u2 (ref), u6 (ref), u8 (ref); types: a1: string
                u2 = os.clock()
                u6 = "Running"
                u8 = a1
            end,
            logUiRequestQueued = function() -- Line: 184; upvalues: u6 (ref), u2 (ref), u8 (ref), u4 (val)
                if u6 == "NotStarted" then
                    u2 = os.clock()
                    u6 = "Running"
                    u8 = "UiRequestQueued"
                end

                u4.UiRequestQueued = os.clock()
            end,
            logUiRequestSent = function() -- Line: 192; upvalues: u6 (ref), u2 (ref), u8 (ref), u4 (val)
                if u6 == "NotStarted" then
                    u2 = os.clock()
                    u6 = "Running"
                    u8 = "UiRequestSent"
                end

                u4.UiRequestSent = os.clock()
            end,
            logUiResponseReceived = function() -- Line: 200; upvalues: u4 (val)
                u4.UiResponseReceived = os.clock()
            end,
            logUiStreamChunkReceived = function() -- Line: 204; upvalues: FFlagLuaAppSduiStreamingFirstDataTiming (upval), u4 (val)
                if FFlagLuaAppSduiStreamingFirstDataTiming and u4.UiStreamChunkReceived ~= nil then
                    return
                end

                u4.UiStreamChunkReceived = os.clock()
            end,
            logResponseDecodeBegin = function() -- Line: 213; upvalues: u4 (val)
                u4.ResponseDecodeBegin = os.clock()
            end,
            logResponseDecodeEnd = function() -- Line: 218; upvalues: u4 (val)
                u4.ResponseDecodeEnd = os.clock()
            end,
            logResponseDataUpdateBegin = function() -- Line: 223; upvalues: u4 (val)
                u4.ResponseDataUpdateBegin = os.clock()
            end,
            logResponseDataUpdateEnd = function() -- Line: 228; upvalues: u4 (val)
                u4.ResponseDataUpdateEnd = os.clock()
            end,
            logSduiTreeBuildBegin = function() -- Line: 233; upvalues: u4 (val)
                u4.SduiTreeBuildBegin = os.clock()
            end,
            logSduiTreeBuildEnd = function() -- Line: 238; upvalues: u4 (val)
                u4.SduiTreeBuildEnd = os.clock()
            end,
            logSduiClientHintsBegin = function() -- Line: 243; upvalues: u4 (val)
                u4.SduiClientHintsBegin = os.clock()
            end,
            logSduiClientHintsEnd = function() -- Line: 248; upvalues: u4 (val)
                u4.SduiClientHintsEnd = os.clock()
            end,
            logComponentMounted = function() -- Line: 253; upvalues: u4 (val)
                u4.SduiComponentMounted = os.clock()
            end,
            logComponentReady = function() -- Line: 259; upvalues: u4 (val), u6 (ref), finish (val)
                u4.SduiComponentReady = os.clock()

                if u6 == "Running" then
                    finish()
                end
            end,
            logRefreshComplete = function() -- Line: 268; upvalues: u4 (val), u6 (ref), finish (val)
                u4.RefreshComplete = os.clock()

                if u6 == "Running" then
                    finish()
                end
            end,
            logNetRequestStats = function(a1) -- Line: 179; upvalues: u5 (ref); types: a1: table
                u5 = a1
            end,
            updateRequestStatus = function(a1) -- Line: 276; upvalues: u7 (ref)
                u7 = a1
            end,
            finish = finish,
        }
    end,
}