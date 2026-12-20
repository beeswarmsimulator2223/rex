-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.Signals.voiceSpeakingSignals
-- Decompile time: 4.35 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local u14 = React.createContext(nil)

local function createVoiceSpeakingStore() -- Line: 17; upvalues: Signals (val)
    local u3, u4 = Signals.createSignal({})
    local u5 = {}
    local u6 = {}

    local function pruneCache() -- Line: 22; upvalues: u6 (val), u5 (val)
        local v1 = os.clock()

        for i, j in u6 do
            if 300 < v1 - j then
                u5[i] = nil
                u6[i] = nil
            end
        end
    end

    return {
        getIsSpeaking = function(a1) -- Line: 32; upvalues: u6 (val), u5 (val), Signals (upval), u3 (val); types: a1: string
            u6[a1] = (os.clock())

            if not u5[a1] then
                u5[a1] = (Signals.createComputed(function(a1_2) -- Line: 35; upvalues: u3 (upval), a1 (val)
                    return u3(a1_2)[a1] == true
                end))
            end

            return u5[a1]
        end,
        setParticipants = function(a1) -- Line: 43; upvalues: u6 (val), u5 (val), u4 (val); types: a1: table
            local v1 = os.clock()

            for i, j in u6 do
                if 300 < v1 - j then
                    u5[i] = nil
                    u6[i] = nil
                end
            end

            u4(a1)
        end,
    }
end

local function buildParticipantsMap(a1) -- Line: 54
    local v1
    local v2 = {}

    for k, v in pairs(a1) do
        v1 = tostring(k)
        v2[v1] = v.isSignalActive == true
    end

    return v2
end

return {
    useVoiceSpeakingStore = function()
        -- Line: 62
        -- upvalues: React (val), u14 (val), createVoiceSpeakingStore (val), buildParticipantsMap (val)
        local u3 = React.useContext(u14)
        local v1 = React.useRef(nil)

        if not v1.current then
            v1.current = createVoiceSpeakingStore()
        end

        local current = v1.current
        local useEffect = React.useEffect
        local v2 = {u3, current.setParticipants}

        useEffect(
            function() -- Line: 71; upvalues: u3 (val), current (val), buildParticipantsMap (upval)
                if not u3 then
                    return
                end

                if u3.participants then
                    current.setParticipants((buildParticipantsMap(u3.participants)))
                end

                local u16 = u3.participantsUpdate.Event:Connect(function(a1)
                    -- Line: 80
                    -- upvalues: current (upval), buildParticipantsMap (upval)
                    current.setParticipants((buildParticipantsMap(a1)))
                end)

                return function() -- Line: 84; upvalues: u16 (val)
                    u16:Disconnect()
                end
            end,
            v2
        )

        return current
    end,
    createVoiceSpeakingStore = createVoiceSpeakingStore,
    VoiceChatServiceManagerContext = u14,
}