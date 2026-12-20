-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SquadsCore.SquadsCore.Thunks.createConversation
-- Decompile time: 4.61 ms

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local HttpService = game:GetService("HttpService")
local SquadPromptType = require(SquadsCore.Enums.SquadPromptType)

return function(a1) -- Line: 7; upvalues: HttpService (val), SquadPromptType (val); types: a1: table
    return function(a1_2) -- Line: 15; upvalues: a1 (val), HttpService (upval), SquadPromptType (upval)
        ((a1_2:dispatch((a1.squadContext.createConversation(a1.conversationType, a1.userIds, nil, a1.source)))):andThen(function(a1_2)
            -- Line: 20
            -- upvalues: a1 (upval)
            if a1.onSuccessCallback then
                a1.onSuccessCallback(a1_2.id)
            end
        end)):catch(function(a1_3)
            -- Line: 25
            -- upvalues: HttpService (upval), a1 (upval), a1_2 (val), SquadPromptType (upval)
            local success, err = pcall(function() -- Line: 26; upvalues: HttpService (upval), a1_3 (val)
                return HttpService:JSONDecode(a1_3.Body)
            end)
            local setSquadPrompt = a1.squadContext.setSquadPrompt
            local v1 = {hideCancelButton = true}
            local ParticipantChatDisabled = if not success then
                SquadPromptType.Error
            else
                if not err then
                    SquadPromptType.Error
                else
                    if err.reason_code ~= "participant_chat_disabled" then
                        SquadPromptType.Error
                    else
                        SquadPromptType.ParticipantChatDisabled
            v1.promptType = ParticipantChatDisabled

            setSquadPrompt(a1_2, v1)

            if a1.onErrorCallback then
                a1.onErrorCallback()
            end
        end)
    end
end