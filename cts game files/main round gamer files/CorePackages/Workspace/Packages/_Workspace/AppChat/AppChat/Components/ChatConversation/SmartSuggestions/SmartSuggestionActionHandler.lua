-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.SmartSuggestions.SmartSuggestionActionHandler
-- Decompile time: 2.76 ms

local SuggestionType = require(script.Parent.Types).SuggestionType
return {
    createSmartSuggestionActionHandler = function(a1) -- Line: 21; upvalues: SuggestionType (val); types: a1: table
        local u1 = {}

        u1[SuggestionType.Message] = function(a1_2, a2) -- Line: 25; upvalues: a1 (val); types: a2: string
            return a1.sendMessage(a2, a1_2.message.text)
        end

        u1[SuggestionType.GameCard] = function(a1_2, a2) -- Line: 28; upvalues: a1 (val); types: a2: string
            return a1.sendGameLinkChatMessage(a2, a1_2.game_card.universe_id)
        end

        u1[SuggestionType.StartParty] = function(a1_2, a2) -- Line: 31; upvalues: a1 (val); types: a2: string
            return a1.startParty(a2)
        end

        return function(a1, a2) -- Line: 36; upvalues: u1 (val); types: a2: string
            local v1 = u1[a1.type]

            if not v1 then
                error((("SmartSuggestionActionHandler: unknown suggestion type \"%*\""):format((tostring(a1.type)))))
            end

            return v1(a1, a2)
        end
    end,
}