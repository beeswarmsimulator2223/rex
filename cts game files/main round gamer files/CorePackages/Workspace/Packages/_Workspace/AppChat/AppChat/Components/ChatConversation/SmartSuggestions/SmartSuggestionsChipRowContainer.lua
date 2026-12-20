-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.SmartSuggestions.SmartSuggestionsChipRowContainer
-- Decompile time: 1.29 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)

require(script.Parent.Types)

local SmartSuggestionsChipRow = require(script.Parent.SmartSuggestionsChipRow)
local useSmartSuggestions = require(script.Parent.useSmartSuggestions)

return React.memo(function(a1)
    -- Line: 27
    -- upvalues: useSmartSuggestions (val), React (val), SmartSuggestionsChipRow (val)
    -- types: a1: table
    local v1 = useSmartSuggestions(a1.conversationId, a1.sendMessage, a1.sendGameLinkChatMessage)
    local suggestions = a1.suggestions or v1.suggestions

    if #suggestions ~= 0 and not v1.areSuggestionsDismissed then
        return React.createElement(
            SmartSuggestionsChipRow,
            {
                LayoutOrder = a1.LayoutOrder,
                suggestions = suggestions,
                onActivated = v1.onActivated,
            }
        )
    end

    return nil
end)