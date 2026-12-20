-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Stores.GetVoiceStore.createVoiceStore
-- Decompile time: 7.16 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local Signals = require(Parent.Signals)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed
local VOICE_STATE = (require(Parent.VoiceChat)).Constants.VOICE_STATE

return function() -- Line: 26; upvalues: createSignal (val), createComputed (val), VOICE_STATE (val)
    local u2, u3 = createSignal({})
    local u4 = {}

    local function getKey(a1) -- Line: 32
        return (tostring(a1))
    end

    return {
        getOrCreateVoiceState = function(a1) -- Line: 36; upvalues: u4 (val), createComputed (upval), u2 (val)
            local u3 = tostring(a1)

            if not u4[u3] then
                u4[u3] = (createComputed(function(a1) -- Line: 39; upvalues: u2 (upval), u3 (val)
                    return u2(a1)[u3]
                end))
            end

            return u4[u3]
        end,
        getVoiceParticipants = u2,
        handleVoiceParticipantAdded = function(a1) -- Line: 48; upvalues: u3 (val), VOICE_STATE (upval)
            local u3_2 = tostring(a1)
            u3(function(a1) -- Line: 51; upvalues: u3_2 (val), VOICE_STATE (upval)
                local v1 = table.clone(a1)
                local HIDDEN = v1[u3_2] or VOICE_STATE.HIDDEN
                v1[u3_2] = HIDDEN

                return v1
            end)
        end,
        handleVoiceParticipantRemoved = function(a1) -- Line: 61; upvalues: u3 (val), u4 (val)
            local u3_2 = tostring(a1)
            u3(function(a1) -- Line: 64; upvalues: u4 (upval), u3_2 (val)
                if u4[u3_2] then
                    u4[u3_2] = nil
                end

                local v1 = table.clone(a1)
                v1[u3_2] = nil

                return v1
            end)
        end,
        handleVoiceParticipantsChanged = function(a1) -- Line: 75; upvalues: u3 (val), VOICE_STATE (upval); types: a1: table
            u3(function(a1_2) -- Line: 76; upvalues: a1 (val), VOICE_STATE (upval)
                local INACTIVE
                local v1 = table.clone(a1_2)
                local v2 = nil
                local v3 = nil

                for i, j in a1, v2, v3 do
                    INACTIVE = VOICE_STATE.INACTIVE

                    if not j.subscriptionCompleted then
                        INACTIVE = VOICE_STATE.CONNECTING
                    elseif j.isMutedLocally then
                        INACTIVE = VOICE_STATE.LOCAL_MUTED
                    elseif j.isMuted then
                        INACTIVE = VOICE_STATE.MUTED
                    elseif j.isSignalActive then
                        INACTIVE = VOICE_STATE.TALKING
                    end

                    v1[tostring(i)] = INACTIVE
                end

                return v1
            end)
        end,
        handleVoiceStateChanged = function(a1, a2) -- Line: 96; upvalues: u3 (val); types: a2: string?
            local u4 = tostring(a1)
            u3(function(a1) -- Line: 99; upvalues: u4 (val), a2 (val)
                if not a1[u4] then
                    return a1
                end

                local v1 = table.clone(a1)
                v1[u4] = a2

                return v1
            end)
        end,
    }
end