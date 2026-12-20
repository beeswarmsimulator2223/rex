-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetPlayButtonStore.createPlayButtonStore
-- Decompile time: 3.08 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(BuildExperience.Chat.chatTypes)
require(BuildExperience.PromptQueue.PromptQueueUiTypes)

local FFlagBuildExperienceInGameShellComposer = require(Parent.SharedFlags).FFlagBuildExperienceInGameShellComposer
local FFlagBuildExperienceComposerDictation = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictation)

return function()
    -- Line: 42
    -- upvalues: Signals (val), FFlagBuildExperienceInGameShellComposer (val)
    -- upvalues: FFlagBuildExperienceComposerDictation (val), SignalsReact (val)
    local v1, v2
    local u3, v3 = Signals.createSignal(false)
    local u8, v4 = Signals.createSignal(nil)
    local v5, v6 = Signals.createSignal(nil)
    local v7 = nil
    local v8 = nil
    local v9 = nil
    local v10 = nil
    local v11 = nil
    local v12 = nil

    if FFlagBuildExperienceInGameShellComposer then
        v1, v2 = Signals.createSignal("")
        v7 = v1
        v8 = v2
        v1, v2 = Signals.createSignal(0)
        v9 = v1
        v10 = v2
        v1, v2 = Signals.createSignal(nil)
        v11 = v1
        v12 = v2
    end

    v1 = nil
    v2 = nil

    if FFlagBuildExperienceComposerDictation then
        local v13, v14 = Signals.createSignal(false)
        v1 = v13
        local u53 = v14
        local u54 = 0

        function v2(a1) -- Line: 66; upvalues: u54 (ref), u53 (ref); types: a1: boolean
            u54 = u54 + 1
            u53(a1)

            if a1 then
                local u6 = u54
                task.delay(
                    3,
                    function() -- Line: 71; upvalues: u54 (upval), u6 (val), u53 (upval)
                        if u54 == u6 then
                            u53(false)
                        end
                    end
                )
            end
        end
    end

    return {
        getIsActive = u3,
        useIsActive = function() -- Line: 80; upvalues: SignalsReact (upval), u3 (val)
            return SignalsReact.useSignalState(u3)
        end,
        setIsActive = v3,
        getResumeTarget = u8,
        useResumeTarget = function() -- Line: 84; upvalues: SignalsReact (upval), u8 (val)
            return SignalsReact.useSignalState(u8)
        end,
        setResumeTarget = v4,
        getPendingResourceAttachment = v5,
        setPendingResourceAttachment = v6,
        getComposerDraftText = v7,
        setComposerDraftText = v8,
        getComposerAttachmentCount = v9,
        setComposerAttachmentCount = v10,
        getPromptQueue = v11,
        setPromptQueue = v12,
        getIsDictationRequested = v1,
        setIsDictationRequested = v2,
    }
end