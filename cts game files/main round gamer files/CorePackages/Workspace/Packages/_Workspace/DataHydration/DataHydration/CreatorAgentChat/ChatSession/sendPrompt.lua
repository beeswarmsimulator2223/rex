-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.ChatSession.sendPrompt
-- Decompile time: 12.73 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)

require(script.Parent.Parent.types)

local sendConfiguration = require(script.Parent.Parent.sendConfiguration)
local FFlagDataHydrationAccountReset = SharedFlags.FFlagDataHydrationAccountReset
local FFlagBuildExperiencePromptFailureTelemetry = SharedFlags.FFlagBuildExperiencePromptFailureTelemetry
local FFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary
local FFlagBuildExperienceChatOpenId = SharedFlags.FFlagBuildExperienceChatOpenId

return {
    createSendPrompt = function(a1)
        -- Line: 48
        -- upvalues: FFlagBuildExperienceChatOpenId (val), FFlagDataHydrationAccountReset (val), sendConfiguration (val)
        -- upvalues: Signals (val), FFlagBuildExperiencePromptFailureTelemetry (val), FFlagBuildExperienceLibrary (val)
        -- types: a1: table
        return {
            sendPrompt = function(a1_2)
                -- Line: 49
                -- upvalues: FFlagBuildExperienceChatOpenId (upval), a1 (val), FFlagDataHydrationAccountReset (upval)
                -- upvalues: sendConfiguration (upval), Signals (upval)
                -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), FFlagBuildExperienceLibrary (upval)
                local u90, u95, v1, v2
                local u7 = if not FFlagBuildExperienceChatOpenId then
                    nil
                else
                    if a1.getSendChatOpenId == nil then nil else a1.getSendChatOpenId()
                local u19 = if not FFlagDataHydrationAccountReset then
                    nil
                else
                    if a1_2.sendConfiguration == nil then
                        nil
                    else
                        sendConfiguration.capture(a1_2.sendConfiguration.tier, a1_2.sendConfiguration.experiment)
                local tier = if u19 == nil then
                    if not FFlagDataHydrationAccountReset then nil else a1_2.model
                else
                    u19.tier

                if FFlagDataHydrationAccountReset then
                    v1 = true

                    if u19 ~= nil then
                        v1 = true

                        if a1_2.model ~= nil then
                            v1 = a1_2.model == tier
                        end
                    end

                    assert(v1, "conflicting model tiers")

                    local promptMeta = a1_2.promptMeta
                        and a1_2.promptMeta._roblox and a1_2.promptMeta._roblox.model
                    local v3 = true

                    if tier ~= nil then
                        v3 = true

                        if promptMeta ~= nil then
                            v3 = promptMeta == tier
                        end
                    end

                    assert(v3, "conflicting model tiers")

                    local promptMeta_2 = a1_2.promptMeta
                        and a1_2.promptMeta._roblox
                            and a1_2.promptMeta._roblox.experiment
                    v2 = true

                    if u19 ~= nil then
                        v2 = true

                        if promptMeta_2 ~= nil then
                            v2 = sendConfiguration.sameExperiment(promptMeta_2, u19.experiment)
                        end
                    end

                    assert(v2, "conflicting experiments")
                end

                local u85 = a1.incrementAssistantTurnSequence()
                v1, u90 = Signals.createSignal(nil)
                v2, u95 = Signals.createSignal(nil)
                local u96 = false
                local u97 = false
                local u98 = false
                local u99 = false
                local u100 = false
                local u101 = nil
                local u102 = nil
                local u103 = nil

                local function fireCompleted(a1_3)
                    -- Line: 90
                    -- upvalues: u97 (ref), u85 (val), a1 (upval), u103 (ref), u102 (ref), u101 (ref), a1_2 (val)
                    if u97 or u85 ~= a1.getAssistantTurnSequence() then
                        return
                    end

                    u97 = true
                    a1.setActiveStop(nil)

                    if u103 ~= nil then
                        u103()

                        u103 = nil
                    end

                    if u102 ~= nil then
                        u102()

                        u102 = nil
                    end

                    if u101 ~= nil then
                        a1.noteTurnSequenceIds(u101)
                    end

                    if a1_2.onCompleted ~= nil then
                        a1_2.onCompleted(a1_3)
                    end
                end

                local function stop()
                    -- Line: 243
                    -- upvalues: u97 (ref), u100 (ref), u101 (ref), u103 (ref), u102 (ref), fireCompleted (val)
                    if u97 then
                        return
                    end

                    u100 = true

                    if u101 ~= nil then
                        u101.cancel()
                        return
                    end

                    if u103 ~= nil then
                        u103()

                        u103 = nil
                    end

                    if u102 ~= nil then
                        u102()

                        u102 = nil
                    end

                    fireCompleted(nil)
                end

                a1.setActiveStop(stop)

                return {
                    getTurnHandle = v1,
                    getSetupError = v2,
                    start = function()
                        -- Line: 115
                        -- upvalues: u96 (ref), u100 (ref), FFlagDataHydrationAccountReset (upval), a1_2 (val)
                        -- upvalues: fireCompleted (val), a1 (upval), u95 (val)
                        -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), tier (val), u19 (val)
                        -- upvalues: FFlagBuildExperienceChatOpenId (upval), u7 (val), u101 (ref), u90 (val), u102 (ref)
                        -- upvalues: u103 (ref), Signals (upval), FFlagBuildExperienceLibrary (upval), u99 (ref)
                        -- upvalues: u98 (ref)
                        if u96 then
                            return
                        end

                        u96 = true
                        task.spawn(function()
                            -- Line: 121
                            -- upvalues: u100 (upval), FFlagDataHydrationAccountReset (upval), a1_2 (upval)
                            -- upvalues: fireCompleted (upval), a1 (upval), u95 (upval)
                            -- upvalues: FFlagBuildExperiencePromptFailureTelemetry (upval), tier (upval), u19 (upval)
                            -- upvalues: FFlagBuildExperienceChatOpenId (upval), u7 (upval), u101 (upval), u90 (upval)
                            -- upvalues: u102 (upval), u103 (upval), Signals (upval)
                            -- upvalues: FFlagBuildExperienceLibrary (upval), u99 (upval), u98 (upval)
                            local v1, v2, v3, v4, v5

                            if u100 then
                                fireCompleted(nil)
                                return
                            end

                            if FFlagDataHydrationAccountReset
                                and a1_2.isCancelled ~= nil
                                and a1_2.isCancelled() then
                                fireCompleted(nil)
                                return
                            end

                            if not FFlagDataHydrationAccountReset then
                                v1, v2, v3 = a1.ensureInitialized()

                                if not v1 then
                                    u95({
                                        stage = "initialize",
                                        errorCode = v2,
                                        requestFailure = if not FFlagBuildExperiencePromptFailureTelemetry then nil else v3,
                                    })

                                    fireCompleted(nil)

                                    return
                                end
                            end

                            if not FFlagDataHydrationAccountReset then
                                v5 = if not FFlagBuildExperienceChatOpenId then nil else u7
                                v3, v4 = a1.ensureCasSession(tier, nil, nil, nil, v5)
                            else
                                v5 = if not FFlagBuildExperienceChatOpenId then nil else u7
                                v3, v4 = a1.ensureCasSession(tier, a1_2.isCancelled, u19, true, v5)
                            end

                            v2 = v4

                            if v3 == nil then
                                if not FFlagDataHydrationAccountReset or v2 ~= nil then
                                    u95(
                                        v2 or {stage = "session_new"}
                                    )
                                end

                                fireCompleted(nil)

                                return
                            end

                            if u100 then
                                fireCompleted(nil)
                                return
                            end

                            if FFlagDataHydrationAccountReset then
                                if a1_2.isCancelled ~= nil and a1_2.isCancelled() then
                                    fireCompleted(nil)
                                    return
                                end

                                if a1_2.expectedSessionId ~= nil and a1_2.expectedSessionId ~= v1 then
                                    fireCompleted(nil)
                                    return
                                end
                            end

                            local u102_2, u103_2 = a1.sessionPrompt(
                                {
                                    sessionId = v1,
                                    prompt = a1_2.prompt,
                                    model = tier,
                                    _meta = a1_2.promptMeta,
                                },
                                u19
                            )
                            u101 = u102_2

                            u90(u102_2)

                            if u100 then
                                u102_2.cancel()
                            end

                            u102 = a1.startPollingTurnFromHistory(
                                v1,
                                u102_2,
                                {
                                    rtnIdleFallbackSeconds = a1_2.rtnIdleFallbackSeconds,
                                    rtnSequenceGapFallbackSeconds = a1_2.rtnSequenceGapFallbackSeconds,
                                    pollMinIntervalSeconds = a1_2.pollMinIntervalSeconds,
                                    pollMaxIntervalSeconds = a1_2.pollMaxIntervalSeconds,
                                    afterSequenceId = a1.getLatestObservedHistorySequenceId(),
                                    onDroppedChatMessage = a1_2.onDroppedChatMessage,
                                }
                            )
                            u103 = Signals.createEffect(function(a1)
                                -- Line: 208
                                -- upvalues: u102_2 (val), FFlagDataHydrationAccountReset (upval), u103_2 (ref)
                                -- upvalues: FFlagBuildExperienceLibrary (upval), a1_2 (upval), u99 (upval), u98 (upval)
                                -- upvalues: fireCompleted (upval)
                                local v1
                                local v2 = u102_2.state(a1)

                                if FFlagDataHydrationAccountReset and u103_2 ~= nil then
                                    v1 = true

                                    if v2.status ~= "streaming" then
                                        v1 = true

                                        if v2.status ~= "succeeded" then
                                            v1 = FFlagBuildExperienceLibrary
                                                and u102_2.isAccepted(a1) and not v2.isDone
                                        end
                                    end

                                    if v1 then
                                        u103_2()

                                        u103_2 = nil
                                    end
                                end

                                if FFlagBuildExperienceLibrary and a1_2.onAccepted ~= nil and not u99 then
                                    v1 = true

                                    if v2.status ~= "streaming" then
                                        v1 = v2.status == "succeeded"
                                    end

                                    local v3 = u102_2.isAccepted(a1) and not v2.isDone

                                    if v1 or v3 then
                                        u99 = true
                                        a1_2.onAccepted()
                                    end
                                end

                                if a1_2.onReceived ~= nil and not u98 then
                                    if v2.status == "streaming" or v2.status == "succeeded" then
                                        u98 = true
                                        a1_2.onReceived(u102_2.getTurnId())
                                    end
                                end

                                if v2.isDone then
                                    fireCompleted(u102_2.state(false))
                                end
                            end)
                        end)
                    end,
                    stop = stop,
                }
            end,
        }
    end,
}