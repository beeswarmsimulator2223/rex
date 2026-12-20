-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.SmartSuggestions.Constants
-- Decompile time: 0.76 ms

local SuggestionType = require(script.Parent.Types).SuggestionType
return {
    MAX_SUGGESTIONS = 4,
    SUGGESTION_TYPES = {SuggestionType.Message, SuggestionType.GameCard, SuggestionType.StartParty},
}