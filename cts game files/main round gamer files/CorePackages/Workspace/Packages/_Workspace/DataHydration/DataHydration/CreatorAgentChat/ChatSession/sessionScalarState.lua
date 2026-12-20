-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.ChatSession.sessionScalarState
-- Decompile time: 4.30 ms

local Parent = script:FindFirstAncestor("DataHydration").Parent
local Signals = require(Parent.Signals)

require(script.Parent.Parent.Types.model)
require(script.Parent.Parent.Types.acpSession)

local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local FFlagBuildExperiencePromptQueue = require(script.Parent.Parent.FFlagBuildExperiencePromptQueue)

local function getNoQueueCapability(a1) -- Line: 13
    return nil
end

local function noopSetQueueCapability(a1) -- Line: 17
end

return {
    createSessionScalarState = function(a1)
        -- Line: 44
        -- upvalues: FFlagDataHydrationAccountReset (val), Signals (val), getNoQueueCapability (val)
        -- upvalues: noopSetQueueCapability (val), FFlagBuildExperiencePromptQueue (val)
        -- types: a1: string?
        local v1, v2, v3, v4
        local v5 = nil
        local v6 = nil
        local v7 = nil
        local v8 = nil

        if FFlagDataHydrationAccountReset then
            v1, v2 = Signals.createSignal(nil)
            v5 = v1
            v6 = v2
            v1, v2 = Signals.createSignal(false)
            v7 = v1
            v8 = v2
        end

        v1 = getNoQueueCapability
        v2 = noopSetQueueCapability

        if FFlagBuildExperiencePromptQueue then
            v3, v4 = Signals.createSignal(nil)
            v1 = v3
            v2 = v4
        end

        v3, v4 = Signals.createSignal(a1)
        local v9, u41 = Signals.createSignal(false)
        local v10, v11 = Signals.createSignal(nil)
        local v12, v13 = Signals.createSignal(false)
        local v14, v15 = Signals.createSignal(false)
        local u60, u61 = Signals.createSignal(0)
        local u65, u66 = Signals.createSignal(nil)

        return {
            getModels = v5,
            hasObservedModels = v7,
            setHasObservedModels = v8,
            setModels = v6,
            getQueueCapability = v1,
            setQueueCapability = v2,
            getCasSessionId = v3,
            setCasSessionId = v4,
            getHasLoadedHistory = v9,
            setHasLoadedHistory = u41,
            markHistoryLoaded = function() -- Line: 99; upvalues: u41 (val)
                u41(true)
            end,
            getNextHistoryPageToken = v10,
            setNextHistoryPageToken = v11,
            getHistoryLoadInFlight = v12,
            setHistoryLoadInFlight = v13,
            getInitialized = v14,
            setInitialized = v15,
            getAssistantTurnSequence = u60,
            incrementAssistantTurnSequence = function() -- Line: 82; upvalues: u60 (val), u61 (val)
                local v1 = u60(false) + 1
                u61(v1)

                return v1
            end,
            getLatestObservedHistorySequenceId = u65,
            setLatestObservedHistorySequenceId = function(a1) -- Line: 68; upvalues: u66 (val); types: a1: number?
                u66(a1)
            end,
            noteHistorySequenceId = function(a1) -- Line: 72; upvalues: u65 (val), u66 (val); types: a1: number?
                if a1 == nil then
                    return
                end

                local v1 = u65(false)

                if v1 == nil or v1 < a1 then
                    u66(a1)
                end
            end,
        }
    end,
}