-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Thunks.InviteToParentChannel
-- Decompile time: 1.86 ms

local Parent = (script:FindFirstAncestor("Squads")).Parent
local HttpService = game:GetService("HttpService")
local SquadPromptType = (require(Parent.SquadsCore.Enums)).SquadPromptType

return function(a1) -- Line: 8; upvalues: HttpService (val), SquadPromptType (val); types: a1: table
    return function(a1_2) -- Line: 16; upvalues: a1 (val), HttpService (upval), SquadPromptType (upval)
        return ((a1.squadExternalContext.inviteToParentChannel(a1.dispatch, a1.parentChannel, a1.userIds)):andThen(function(a1_2)
            -- Line: 19
            -- upvalues: a1 (upval)
            if a1.onSuccessCallback then
                a1.onSuccessCallback(a1_2)
            end
        end)):catch(function(a1_3)
            -- Line: 24
            -- upvalues: HttpService (upval), a1 (upval), a1_2 (val), SquadPromptType (upval)
            local success, err = pcall(function() -- Line: 25; upvalues: HttpService (upval), a1_3 (val)
                return HttpService:JSONDecode(a1_3.Body)
            end)
            local setSquadPrompt = a1.squadExternalContext.setSquadPrompt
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