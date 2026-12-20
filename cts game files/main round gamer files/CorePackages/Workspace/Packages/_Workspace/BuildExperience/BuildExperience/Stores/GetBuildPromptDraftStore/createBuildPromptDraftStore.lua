-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildPromptDraftStore.createBuildPromptDraftStore
-- Decompile time: 2.38 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Signals = require(Parent.Signals)

require(BuildExperience.Chat.chatTypes)

local function targetsMatch(a1, a2, a3) -- Line: 22; types: a1: table, a2: number?, a3: string?
    if a1.universeId ~= a2 then
        return false
    end

    local v1 = true

    if a1.sessionId ~= nil then
        v1 = a1.sessionId == a3
    end

    return v1
end

return function() -- Line: 29; upvalues: Signals (val)
    local u3, u4 = Signals.createSignal(nil)
    return {
        getPendingDraft = u3,
        queueDraft = function(a1) -- Line: 33; upvalues: u4 (val); types: a1: table
            u4(a1)
        end,
        consumeDraft = function(a1, a2) -- Line: 37; upvalues: u3 (val), u4 (val); types: a1: number?, a2: string?
            local v1 = u3()

            if v1 ~= nil then
                local v2

                if v1.universeId == a1 then
                    v2 = true

                    if v1.sessionId ~= nil then
                        v2 = v1.sessionId == a2
                    end
                else
                    v2 = false
                end

                if v2 then
                    u4(nil)
                    return v1.text
                end
            end

            return nil
        end,
        reset = function() -- Line: 46; upvalues: u4 (val)
            u4(nil)
        end,
    }
end