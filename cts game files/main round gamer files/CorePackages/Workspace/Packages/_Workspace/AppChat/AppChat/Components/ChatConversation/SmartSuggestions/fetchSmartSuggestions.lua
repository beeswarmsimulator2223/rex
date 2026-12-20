-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.SmartSuggestions.fetchSmartSuggestions
-- Decompile time: 2.12 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Constants = require(script.Parent.Constants)

require(script.Parent.Types)

return function(a1) -- Line: 11; upvalues: AppChatNetworking (val), Constants (val); types: a1: string
    return (AppChatNetworking.http.GetSuggestions(nil, a1, Constants.SUGGESTION_TYPES, Constants.MAX_SUGGESTIONS)):andThen(function(a1)
        -- Line: 14
        local responseBody = a1 and a1.responseBody

        if not responseBody then
            return {}
        end

        local suggestions = responseBody.suggestions

        if not suggestions then
            return {}
        end

        return suggestions
    end)
end