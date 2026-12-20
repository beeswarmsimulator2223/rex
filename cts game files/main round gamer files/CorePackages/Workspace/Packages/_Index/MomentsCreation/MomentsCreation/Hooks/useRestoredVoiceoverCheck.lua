-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useRestoredVoiceoverCheck
-- Decompile time: 1.79 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetCreationFlowStore = require(MomentsCreation.Stores.GetCreationFlowStore)

require(MomentsCreation.Types.CreationFlowTypes)

return function(a1) -- Line: 21; upvalues: GetCreationFlowStore (val), React (val), Signals (val)
    local u3 = GetCreationFlowStore(false)
    local ttsAudio = a1.ttsAudio
    local v1 = {u3, a1, ttsAudio}

    React.useEffect(
        function() -- Line: 25; upvalues: ttsAudio (val), Signals (upval), u3 (val), a1 (val)
            if ttsAudio == nil then
                return
            end

            return Signals.createEffect(function(a1_2) -- Line: 29; upvalues: u3 (upval), ttsAudio (upval), a1 (upval)
                local v1 = u3.getPendingRestoredVoice(a1_2)

                if v1 == nil then
                    return
                end

                local voice = u3.getEditsMap(a1_2).voice

                if voice ~= nil
                    and voice.text == v1.text
                    and voice.voiceId == v1.voiceId then
                    local v2 = ttsAudio.getState(a1_2)

                    if v2 ~= "ready" and v2 ~= "playing" then
                        if v2 == "error" then
                            local v3 = a1.getActiveTool(a1_2)

                            if v3 ~= nil and v3.kind == "voice" then
                                return
                            end

                            u3.setPendingRestoredVoice(nil)
                            u3.setCommittedEdit("voice", nil)
                            ttsAudio.reset()
                        end

                        return
                    end

                    if (ttsAudio.getLoadedText(a1_2)) == v1.text
                        and (ttsAudio.getLoadedVoiceId(a1_2)) == v1.voiceId then
                        u3.setPendingRestoredVoice(nil)
                        return
                    end

                    return
                end

                u3.setPendingRestoredVoice(nil)
            end)
        end,
        v1
    )
end