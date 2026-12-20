-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatPage.adUpsellPublishUtils
-- Decompile time: 6.12 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local chatTypes = require(BuildExperience.Chat.chatTypes)

return {
    getMessageKey = function(a1) -- Line: 5; upvalues: chatTypes (val)
        if a1.kind == "assistant_turn" then
            local v1 = chatTypes.makeAssistantTurnAnchorKey(a1.sessionId, a1.endSequenceId)

            if v1 ~= nil then
                return v1
            end

            if a1.turnKey ~= nil then
                return (("turn:%*"):format(a1.turnKey))
            end
        end

        if a1.id ~= nil then
            return (("message:%*"):format(a1.id))
        end

        return nil
    end,
    getMessageIndexByKey = function(a1) -- Line: 21; upvalues: chatTypes (val); types: a1: table
        local v1, v2
        local v3 = {}
        local v4 = nil
        local v5 = nil

        for i, j in a1, v4, v5 do
            if j.kind == "assistant_turn" then
                v2 = chatTypes.makeAssistantTurnAnchorKey(j.sessionId, j.endSequenceId)
                v1 = if v2 ~= nil then
                    v2
                else
                    if j.turnKey ~= nil then
                        ("turn:%*"):format(j.turnKey)
                    else
                        if j.id == nil then nil else ("message:%*"):format(j.id)
            else
                v1 = if j.id == nil then nil else ("message:%*"):format(j.id)
            end

            if v1 ~= nil then
                v3[v1] = i
            end
        end

        return v3
    end,
    getLastMessageKey = function(a1) -- Line: 32; upvalues: chatTypes (val); types: a1: table
        local v1, v2, v3, v4

        for i = #a1, 1, -1 do
            v1 = a1[i]

            if v1.kind ~= "assistant_turn" then
                v2 = false

                if v1.id ~= nil then
                    v2 = (string.sub(v1.id, -#chatTypes.PENDING_USER_MESSAGE_ID_SUFFIX))
                        == chatTypes.PENDING_USER_MESSAGE_ID_SUFFIX
                end
            else
                v2 = not v1.isDone or v1.isOptimisticallyCancelled == true
            end

            if v2 then
                v3 = nil
            elseif v1.kind == "assistant_turn" then
                v4 = chatTypes.makeAssistantTurnAnchorKey(v1.sessionId, v1.endSequenceId)
                v3 = if v4 ~= nil then
                    v4
                else
                    if v1.turnKey ~= nil then
                        ("turn:%*"):format(v1.turnKey)
                    else
                        if v1.id == nil then nil else ("message:%*"):format(v1.id)
            else
                v3 = if v1.id == nil then nil else ("message:%*"):format(v1.id)
            end

            if v3 ~= nil then
                return v3
            end
        end

        return nil
    end,
}