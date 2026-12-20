-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugData
-- Decompile time: 16.76 ms

local CorePackages = game:GetService("CorePackages")
local CircularBuffer = require(script.Parent.Parent.Parent.CircularBuffer)
local Signal = require(script.Parent.Parent.Parent.Signal)
local VoiceDebugFieldMeta = require(script.Parent.VoiceDebugFieldMeta)
local VoiceDebugSource = require(script.Parent.VoiceDebugSource)
local VoiceChatService = game:GetService("VoiceChatService")
local u42 = tonumber((settings():GetFVariable("NewDevConsoleMaxGraphCount"))) or 60
local default = require(CorePackages.Workspace.Packages.CrossExperienceVoice).CrossExperienceVoiceManager.default
local InExperience = VoiceDebugSource.InExperience
local Party = VoiceDebugSource.Party
local GetFFlagVoiceDebugConsoleV2 = require(script.Parent.GetFFlagVoiceDebugConsoleV2)

local function computeSubscriptionBitrates(a1, a2, a3) -- Line: 177; types: a1: table, a2: table, a3: number?
    local audioSsrc, bytes, incomingBytes, v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = nil
    local v7, v8 = a2, a3

    for i, j in a1, v5, v6 do
        audioSsrc = j.audioSsrc

        if type(audioSsrc) == "number" and audioSsrc == audioSsrc and audioSsrc % 1 == 0 then
            v4[audioSsrc] = true
            v1 = v7[audioSsrc]
            v2 = false

            if v1 ~= nil then
                v2 = v1.userId == j.userId
            end

            incomingBytes = j.incomingBytes
            bytes = v2 and v1.bytes or nil
            v3 = if type(incomingBytes) ~= "number" then
                nil
            else
                if type(bytes) ~= "number" then
                    nil
                else
                    if type(v8) ~= "number" then
                        nil
                    else
                        if not (v8 <= 0) then
                            if not (incomingBytes < bytes) then
                                (incomingBytes - bytes) * 8 / v8 / 1000
                            else
                                nil
                        else
                            nil
            j.incomingBitrateKbps = v3
            v7[audioSsrc] = {userId = j.userId, bytes = j.incomingBytes}
        end
    end

    for k in v7 do
        if not v4[k] then
            v7[k] = nil
        end
    end
end

local function countActiveIncomingStreams(a1) -- Line: 209; types: a1: table
    local v1 = 0

    for i, j in a1 do
        if type(j.incomingBitrateKbps) == "number" and 0 < j.incomingBitrateKbps then
            v1 = v1 + 1
        end
    end

    return v1
end

local function decorateOperationEntries(a1, a2, a3) -- Line: 252; types: a1: table, a2: number, a3: number
    local v1, v2
    local v3 = table.create(#a1)
    local v4 = nil
    local v5 = nil
    local v6, v7 = a2, a3

    for i, j in a1, v4, v5 do
        v2 = if not j.timestampSeconds then
            nil
        else
            os.date("%H:%M:%S", v7 + (j.timestampSeconds - v6))
        v1 = {
            name = j.name,
            operationType = j.operationType,
            timestampSeconds = j.timestampSeconds,
            timestampText = v2,
        }
        v3[i] = v1
    end

    return v3
end

local function decorateRemoteOperationsPayload(a1) -- Line: 268; upvalues: decorateOperationEntries (val)
    local v1 = os.time()
    local v2 = a1.nativeNowSeconds or 0

    return {
        sent = decorateOperationEntries(
            a1.sent or {},
            v2,
            v1
        ),
        received = decorateOperationEntries(
            a1.received or {},
            v2,
            v1
        ),
        operations = decorateOperationEntries(
            a1.operations or {},
            v2,
            v1
        ),
        nativeNowSeconds = a1.nativeNowSeconds,
        sentCaptureEnabled = a1.sentCaptureEnabled == true,
        receivedCaptureEnabled = a1.receivedCaptureEnabled == true,
        opQueueCaptureEnabled = a1.opQueueCaptureEnabled == true,
    }
end

local u69 = {}
u69.__index = u69
u69.PARTY_STATS_POLL_INTERVAL_SECONDS = 30

function u69.new() -- Line: 286; upvalues: u69 (val), Signal (val), InExperience (val)
    local v1 = {}
    setmetatable(v1, u69)

    v1._statsUpdated = Signal.new()
    v1._statsData = {}
    v1._series = {}
    v1._connectivityData = {}
    v1._subscriptionsData = {}
    v1._remoteOperationsData = {}
    v1._prevSubscriptionBytesBySsrc = {}
    v1._isRunning = false
    v1._statsListenerConnection = nil
    v1._source = InExperience
    v1._partyStatsData = {}
    v1._partySeries = {}
    v1._partyConnectivityData = {}
    v1._partySubscriptionsData = {}
    v1._partyRemoteOperationsData = {}
    v1._isPartyActive = false
    v1._partyPollTask = nil
    v1._partyPollGeneration = 0
    v1._prevPartySubscriptionBytesBySsrc = {}
    v1._prevBytesClock = nil

    return v1
end

function u69.Signal(a1) -- Line: 329
    return a1._statsUpdated
end

function u69:getCurrentData() -- Line: 333; upvalues: Party (val)
    if self._source == Party then
        return self._partyStatsData
    end

    return self._statsData
end

function u69:getSeries() -- Line: 340; upvalues: Party (val)
    if self._source == Party then
        return self._partySeries
    end

    return self._series
end

function u69.getSeriesSnapshot(a1) -- Line: 350
    local v1
    local v2 = {}

    for i, j in a1:getSeries() do
        v1 = {max = j.max, min = j.min, dataSet = j.dataSet:clone()}
        v2[i] = v1
    end

    return v2
end

function u69.isRunning(a1) -- Line: 362
    return a1._isRunning
end

function u69.getConnectivity(a1) -- Line: 366; upvalues: Party (val)
    if a1._source == Party then
        return a1._partyConnectivityData
    end

    return a1._connectivityData
end

function u69.getSource(a1) -- Line: 373
    return a1._source
end

function u69.isPartyVoiceActive(a1) -- Line: 377
    return a1._isPartyActive
end

function u69.setSource(a1, a2) -- Line: 381; types: a1: table, a2: string
    if a1._source == a2 then
        return
    end

    a1._source = a2
    a1._statsUpdated:Fire((a1:getCurrentData()))
end

function u69.getSubscriptions(a1) -- Line: 389; upvalues: Party (val)
    if a1._source == Party then
        return a1._partySubscriptionsData.subscriptions or {}
    end

    return a1._subscriptionsData.subscriptions or {}
end

function u69.getRemoteOperations(a1) -- Line: 396; upvalues: Party (val)
    if a1._source == Party then
        return a1._partyRemoteOperationsData
    end

    return a1._remoteOperationsData
end

function u69._updateSeriesValueInto(a1, a2, a3, a4, a5)
    -- Line: 403
    -- upvalues: CircularBuffer (val), u42 (val)
    -- types: a1: table, a2: table, a3: string, a4: number, a5: number
    local v1

    if not a2[a3] then
        v1 = CircularBuffer.new(u42)
        v1:push_back({value = a4, time = a5})

        a2[a3] = {max = a4, min = a4, dataSet = v1}

        return
    end

    v1 = a2[a3]
    local max = v1.max
    local min = v1.min
    local v2 = v1.dataSet:push_back({value = a4, time = a5})

    if v2 then
        if max == v2.value or min == v2.value then
            local v3 = v1.dataSet:iterator()
            local v4 = v3:next()
            local value = v4 and v4.value
            local value_2 = v4 and v4.value

            while v4 do
                value = v4.value < value and value or v4.value
                value_2 = value_2 < v4.value and value_2 or v4.value
                v4 = v3:next()
            end

            if max == v2.value then
                max = value
            end

            if min == v2.value then
                min = value_2
            end
        end
    end

    v1.max = max < a4 and a4 or max
    v1.min = min < a4 and min or a4
end

function u69:_updateSeriesValue(a2, a3, a4) -- Line: 455; types: self: table, a2: string, a3: number, a4: number
    self:_updateSeriesValueInto(self._series, a2, a3, a4)
end

function u69.start(a1)
    -- Line: 459
    -- upvalues: VoiceChatService (val), GetFFlagVoiceDebugConsoleV2 (val), decorateRemoteOperationsPayload (val)
    -- upvalues: computeSubscriptionBitrates (val), countActiveIncomingStreams (val), VoiceDebugFieldMeta (val)
    -- upvalues: InExperience (val)
    if VoiceChatService and not a1._statsListenerConnection then
        a1._statsListenerConnection = VoiceChatService.VoiceChatStatsCollected:Connect(function()
            -- Line: 461
            -- upvalues: a1 (val), VoiceChatService (upval), GetFFlagVoiceDebugConsoleV2 (upval)
            -- upvalues: decorateRemoteOperationsPayload (upval), computeSubscriptionBitrates (upval)
            -- upvalues: countActiveIncomingStreams (upval), VoiceDebugFieldMeta (upval), InExperience (upval)
            local v1
            a1._statsData = VoiceChatService:lastVoiceChatStats()
            a1._connectivityData = VoiceChatService:lastVoiceChatConnectivity()
            local v2 = VoiceChatService:lastVoiceChatSubscriptions() or {}
            a1._subscriptionsData = v2
            local v3 = VoiceChatService:lastVoiceChatRemoteOperations() or {}
            v2 = os.time()

            if GetFFlagVoiceDebugConsoleV2() then
                local v4, v5

                if not v3.nativeNowSeconds then
                    a1._remoteOperationsData = {}
                else
                    a1._remoteOperationsData = decorateRemoteOperationsPayload(v3)
                end

                local v6 = os.clock()
                local _prevBytesClock = a1._prevBytesClock

                if _prevBytesClock and 180 < v6 - _prevBytesClock then
                    a1._series = {}
                    a1._prevSubscriptionBytesBySsrc = {}
                    _prevBytesClock = nil
                end

                local v7 = if not _prevBytesClock then nil else v6 - _prevBytesClock
                local _statsData = a1._statsData
                local incomingBytes = a1._statsData.incomingBytes
                _statsData.incomingBitrateKbps = if type(incomingBytes) ~= "number" then
                    nil
                else
                    if type(v7) ~= "number" then
                        nil
                    else
                        if not (v7 <= 0) then incomingBytes * 8 / v7 / 1000 else nil
                local _statsData_2 = a1._statsData
                local outgoingBytes = a1._statsData.outgoingBytes
                _statsData_2.outgoingBitrateKbps = if type(outgoingBytes) ~= "number" then
                    nil
                else
                    if type(v7) ~= "number" then
                        nil
                    else
                        if not (v7 <= 0) then outgoingBytes * 8 / v7 / 1000 else nil
                a1._prevBytesClock = v6
                local _statsData_3 = a1._statsData
                local sdpPublishOffer = a1._connectivityData.sdpPublishOffer

                if not sdpPublishOffer then
                    v4 = nil
                elseif sdpPublishOffer ~= "" then
                    local v8, v9
                    _, v5, v8, v9 = string.match(sdpPublishOffer, "a=rtpmap:(%d+) (%a+)/(%d+)/(%d+)")
                    v4 = if not v5 then
                        nil
                    else
                        if not v8 then
                            nil
                        else
                            if v9 then string.format("%s/%s/%s", v5, v8, v9) else nil
                else
                    v4 = nil
                end

                _statsData_3.outgoingCodec = v4
                local _statsData_4 = a1._statsData
                local incomingPackets = a1._statsData.incomingPackets
                local incomingPacketsLost = a1._statsData.incomingPacketsLost

                if type(incomingPackets) ~= "number" then
                    v4 = nil
                elseif type(incomingPacketsLost) == "number" then
                    v5 = incomingPackets + incomingPacketsLost
                    v4 = if not (v5 <= 0) then incomingPacketsLost / v5 * 100 else nil
                else
                    v4 = nil
                end

                _statsData_4.incomingLossPercent = v4
                local _statsData_5 = a1._statsData
                local outgoingPackets = a1._statsData.outgoingPackets
                local outgoingPacketsLost = a1._statsData.outgoingPacketsLost
                _statsData_5.outgoingLossPercent = if type(outgoingPackets) ~= "number"
                    or type(outgoingPacketsLost) ~= "number" then
                    nil
                else
                    if not (outgoingPackets <= 0) then
                        math.min(outgoingPacketsLost / outgoingPackets * 100, 100)
                    else
                        nil
                local _statsData_6 = a1._statsData
                local jitterBufferDelayMs = a1._statsData.jitterBufferDelayMs
                local jitterBufferEmittedCount = a1._statsData.jitterBufferEmittedCount
                _statsData_6.jitterBufferDelayMs = if type(jitterBufferDelayMs) ~= "number" then
                    nil
                else
                    if type(jitterBufferEmittedCount) ~= "number" then
                        nil
                    else
                        if not (jitterBufferEmittedCount <= 0) then
                            jitterBufferDelayMs * 1000 / jitterBufferEmittedCount
                        else
                            nil

                computeSubscriptionBitrates(
                    a1._subscriptionsData.subscriptions or {},
                    a1._prevSubscriptionBytesBySsrc,
                    v7
                )

                if v7 then
                    a1._statsData.incomingStreams = countActiveIncomingStreams(
                        a1._subscriptionsData.subscriptions or {}
                    )
                end
            end

            for i, j in a1._statsData do
                v1 = VoiceDebugFieldMeta[i]

                if v1 and v1.plottable and type(j) == "number" then
                    a1:_updateSeriesValue(i, j, v2)
                end
            end

            if a1._source == InExperience then
                a1._statsUpdated:Fire(a1._statsData)
            end
        end)
        a1._isRunning = true

        if GetFFlagVoiceDebugConsoleV2() then
            a1:_startPartyPipeline()
        end
    end
end

function u69:_correctPartyJitterBufferDelay() -- Line: 529
    local _partyStatsData = self._partyStatsData
    local jitterBufferDelayMs = self._partyStatsData.jitterBufferDelayMs
    local jitterBufferEmittedCount = self._partyStatsData.jitterBufferEmittedCount
    _partyStatsData.jitterBufferDelayMs = if type(jitterBufferDelayMs) ~= "number" then
        nil
    else
        if type(jitterBufferEmittedCount) ~= "number" then
            nil
        else
            if not (jitterBufferEmittedCount <= 0) then
                jitterBufferDelayMs * 1000 / jitterBufferEmittedCount
            else
                nil
end

function u69:_correctPartyAggregateStats(a2)
    -- Line: 536
    -- upvalues: GetFFlagVoiceDebugConsoleV2 (val)
    -- types: self: table, a2: number?
    local v1, v2

    if not GetFFlagVoiceDebugConsoleV2() then
        return
    end

    local _partyStatsData = self._partyStatsData
    local incomingBytes = self._partyStatsData.incomingBytes
    _partyStatsData.incomingBitrateKbps = if type(incomingBytes) ~= "number" then
        nil
    else
        if type(a2) ~= "number" then
            nil
        else
            if not (a2 <= 0) then incomingBytes * 8 / a2 / 1000 else nil
    local _partyStatsData_2 = self._partyStatsData
    local outgoingBytes = self._partyStatsData.outgoingBytes
    _partyStatsData_2.outgoingBitrateKbps = if type(outgoingBytes) ~= "number" then
        nil
    else
        if type(a2) ~= "number" then
            nil
        else
            if not (a2 <= 0) then outgoingBytes * 8 / a2 / 1000 else nil
    local _partyStatsData_3 = self._partyStatsData
    local sdpPublishOffer = self._partyConnectivityData.sdpPublishOffer

    if not sdpPublishOffer then
        v1 = nil
    elseif sdpPublishOffer ~= "" then
        local v3, v4
        _, v2, v3, v4 = string.match(sdpPublishOffer, "a=rtpmap:(%d+) (%a+)/(%d+)/(%d+)")
        v1 = if not v2 then
            nil
        else
            if not v3 then nil else if v4 then string.format("%s/%s/%s", v2, v3, v4) else nil
    else
        v1 = nil
    end

    _partyStatsData_3.outgoingCodec = v1
    local _partyStatsData_4 = self._partyStatsData
    local incomingPackets = self._partyStatsData.incomingPackets
    local incomingPacketsLost = self._partyStatsData.incomingPacketsLost

    if type(incomingPackets) ~= "number" then
        v1 = nil
    elseif type(incomingPacketsLost) == "number" then
        v2 = incomingPackets + incomingPacketsLost
        v1 = if not (v2 <= 0) then incomingPacketsLost / v2 * 100 else nil
    else
        v1 = nil
    end

    _partyStatsData_4.incomingLossPercent = v1
    local _partyStatsData_5 = self._partyStatsData
    local outgoingPackets = self._partyStatsData.outgoingPackets
    local outgoingPacketsLost = self._partyStatsData.outgoingPacketsLost
    _partyStatsData_5.outgoingLossPercent = if type(outgoingPackets) ~= "number"
        or type(outgoingPacketsLost) ~= "number" then
        nil
    else
        if not (outgoingPackets <= 0) then
            math.min(outgoingPacketsLost / outgoingPackets * 100, 100)
        else
            nil
end

function u69:_clearPartyDataOnDisconnect() -- Line: 556; upvalues: Party (val)
    self._partyStatsData = {}
    self._partyConnectivityData = {}
    self._partyRemoteOperationsData = {}
    self._partySubscriptionsData = {}
    self._partySeries = {}
    self._prevPartySubscriptionBytesBySsrc = {}

    if self._source == Party then
        self._statsUpdated:Fire(self._partyStatsData)
    end
end

function u69:_startPartyPipeline()
    -- Line: 568
    -- upvalues: default (val), decorateRemoteOperationsPayload (val), computeSubscriptionBitrates (val)
    -- upvalues: countActiveIncomingStreams (val), VoiceDebugFieldMeta (val), Party (val)
    if self._partyPollTask then
        return
    end

    self._partyPollGeneration = self._partyPollGeneration + 1
    local _partyPollGeneration = self._partyPollGeneration
    self._partyPollTask = task.spawn(function()
        -- Line: 580
        -- upvalues: self (val), _partyPollGeneration (val), default (upval), decorateRemoteOperationsPayload (upval)
        -- upvalues: computeSubscriptionBitrates (upval), countActiveIncomingStreams (upval)
        -- upvalues: VoiceDebugFieldMeta (upval), Party (upval)
        local err, success
        local u22 = nil

        while self._isRunning do
            if _partyPollGeneration ~= self._partyPollGeneration then
                break
            end

            success, err = pcall(function()
                -- Line: 583
                -- upvalues: default (upval), self (upval), _partyPollGeneration (upval), u22 (ref)
                -- upvalues: decorateRemoteOperationsPayload (upval), computeSubscriptionBitrates (upval)
                -- upvalues: countActiveIncomingStreams (upval), VoiceDebugFieldMeta (upval), Party (upval)
                local v1
                local v2 = false
                local v3 = false

                if game:GetEngineFeature("CEVGetBackgroundState") then
                    local v4
                    v4, v1 = default:getIsBackgroundDMActive():await()
                    v2 = v4
                    v3 = v1
                end

                if self._isRunning and _partyPollGeneration == self._partyPollGeneration then
                    local _isPartyActive = self._isPartyActive
                    self._isPartyActive = v2 and v3 == true

                    if _isPartyActive and not self._isPartyActive then
                        self:_clearPartyDataOnDisconnect()

                        u22 = nil
                    end

                    v1 = os.clock()
                    local _isPartyActive_2 = self._isPartyActive and (not u22 or 30 <= v1 - u22)

                    if not _isPartyActive_2 then
                        return false
                    end

                    local v5, v6 = default:getPartyVoiceDebugStats():await()

                    if self._isRunning and _partyPollGeneration == self._partyPollGeneration then
                        if v5 and v6 then
                            local v7
                            local v8 = os.clock()
                            local v9 = u22 and v8 - u22 or nil
                            u22 = v8
                            local v10 = self
                            local stats = v6.stats or {}
                            v10._partyStatsData = stats
                            v10 = self
                            local connectivity = v6.connectivity or {}
                            v10._partyConnectivityData = connectivity
                            v10 = self
                            local subscriptions = v6.subscriptions or {}
                            v10._partySubscriptionsData = subscriptions
                            local remoteOperations = v6.remoteOperations or {}
                            self._partyRemoteOperationsData = remoteOperations.nativeNowSeconds
                                and decorateRemoteOperationsPayload(remoteOperations)
                                or {}

                            self:_correctPartyJitterBufferDelay()
                            self:_correctPartyAggregateStats(v9)

                            computeSubscriptionBitrates(
                                self._partySubscriptionsData.subscriptions or {},
                                self._prevPartySubscriptionBytesBySsrc,
                                v9
                            )

                            if v9 then
                                self._partyStatsData.incomingStreams = countActiveIncomingStreams(
                                    self._partySubscriptionsData.subscriptions or {}
                                )
                            end

                            local v11 = os.time()

                            for i, j in self._partyStatsData do
                                v7 = VoiceDebugFieldMeta[i]

                                if v7 and v7.plottable and type(j) == "number" then
                                    self:_updateSeriesValueInto(self._partySeries, i, j, v11)
                                end
                            end

                            if self._source == Party then
                                self._statsUpdated:Fire(self._partyStatsData)
                            end
                        end

                        return false
                    end

                    return true
                end

                return true
            end)

            if success then
                if err then
                    break
                end
            else
                warn(string.format("VoiceDebugData: party poll tick failed, continuing next interval: %s", (tostring(err))))
            end

            task.wait(1)
        end
    end)
end

function u69.pausePartyPoll(a1) -- Line: 660
    a1._partyPollTask = nil
    a1._partyPollGeneration = a1._partyPollGeneration + 1
    a1._prevPartySubscriptionBytesBySsrc = {}
end

function u69.resumePartyPoll(a1) -- Line: 666; upvalues: GetFFlagVoiceDebugConsoleV2 (val)
    if a1._isRunning and GetFFlagVoiceDebugConsoleV2() then
        a1:_startPartyPipeline()
    end
end

function u69.stop(a1) -- Line: 672
    a1._isRunning = false

    if a1._statsListenerConnection then
        a1._statsListenerConnection:Disconnect()

        a1._statsListenerConnection = nil
    end

    a1._partyPollTask = nil
    a1._partyPollGeneration = a1._partyPollGeneration + 1
    a1._prevBytesClock = nil
    a1._prevSubscriptionBytesBySsrc = {}
    a1._prevPartySubscriptionBytesBySsrc = {}
end

function u69._parseCodecFromSdp(a1) -- Line: 131; types: a1: string?
    if a1 and a1 ~= "" then
        local v1, v2, v3
        _, v1, v2, v3 = string.match(a1, "a=rtpmap:(%d+) (%a+)/(%d+)/(%d+)")

        if v1 and v2 and v3 then
            return string.format("%s/%s/%s", v1, v2, v3)
        end

        return nil
    end

    return nil
end

function u69._computeBitrateKbps(a1, a2, a3) -- Line: 142; types: a1: number?, a2: number?, a3: number?
    if type(a1) == "number"
        and type(a2) == "number"
        and type(a3) == "number"
        and not (a3 <= 0) then
        if a1 < a2 then
            return nil
        end

        return (a1 - a2) * 8 / a3 / 1000
    end

    return nil
end

function u69._computeIntervalBitrateKbps(a1, a2) -- Line: 165; types: a1: number?, a2: number?
    if type(a1) == "number" and type(a2) == "number" and not (a2 <= 0) then
        return a1 * 8 / a2 / 1000
    end

    return nil
end

function u69._computeLossPercent(a1, a2) -- Line: 219; types: a1: number?, a2: number?
    if type(a1) == "number" and type(a2) == "number" then
        local v1 = a1 + a2

        if v1 <= 0 then
            return nil
        end

        return a2 / v1 * 100
    end

    return nil
end

function u69._computeOutgoingLossPercent(a1, a2) -- Line: 230; types: a1: number?, a2: number?
    if type(a1) == "number" and type(a2) == "number" and not (a1 <= 0) then
        return (math.min(a2 / a1 * 100, 100))
    end

    return nil
end

function u69._computeIntervalJitterBufferDelayMs(a1, a2) -- Line: 237; types: a1: number?, a2: number?
    if type(a1) == "number" and type(a2) == "number" and not (a2 <= 0) then
        return a1 * 1000 / a2
    end

    return nil
end

u69._computeSubscriptionBitrates = computeSubscriptionBitrates
u69._countActiveIncomingStreams = countActiveIncomingStreams

function u69._nativeSecondsToWallClockSeconds(a1, a2, a3) -- Line: 244; types: a1: number, a2: number, a3: number
    return a3 + (a1 - a2)
end

function u69._formatWallClockTime(a1) -- Line: 248; types: a1: number
    return (os.date("%H:%M:%S", a1))
end

u69._decorateOperationEntries = decorateOperationEntries
u69._decorateRemoteOperationsPayload = decorateRemoteOperationsPayload

return u69