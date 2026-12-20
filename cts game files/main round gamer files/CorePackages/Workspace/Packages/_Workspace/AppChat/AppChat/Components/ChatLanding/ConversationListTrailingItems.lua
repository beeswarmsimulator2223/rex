-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.ConversationListTrailingItems
-- Decompile time: 2.09 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
require(Parent.DataHydration.FriendsRequests)
require(Parent.React)

local ConversationListItemKind = require(script.Parent.ConversationListItemKind)

return table.freeze({
    sectionHeader = function(a1, a2) -- Line: 51; upvalues: ConversationListItemKind (val); types: a1: string, a2: string
        return {id = "trailing:" .. a1, kind = ConversationListItemKind.SectionHeader, text = a2}
    end,
    statusText = function(a1, a2) -- Line: 59; upvalues: ConversationListItemKind (val); types: a1: string, a2: string
        return {id = "trailing:" .. a1, kind = ConversationListItemKind.StatusText, text = a2}
    end,
    suggestedUser = function(a1) -- Line: 67; upvalues: ConversationListItemKind (val); types: a1: table
        return {
            id = ("trailing:suggestedUser:%*"):format(a1.userId),
            kind = ConversationListItemKind.SuggestedUser,
            userId = a1.userId,
            source = a1.source,
            request = a1.request,
        }
    end,
    suggestedUserPlaceholder = function(a1) -- Line: 81; upvalues: ConversationListItemKind (val); types: a1: number
        return {
            id = ("trailing:suggestedUserPlaceholder:%*"):format(a1),
            kind = ConversationListItemKind.SuggestedUserPlaceholder,
        }
    end,
})