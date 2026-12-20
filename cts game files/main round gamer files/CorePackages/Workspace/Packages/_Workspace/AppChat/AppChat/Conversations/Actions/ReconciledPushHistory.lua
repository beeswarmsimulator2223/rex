-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Actions.ReconciledPushHistory
-- Decompile time: 1.76 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
require(Parent.AppChatNetworking)

return require(Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 14; types: a1: string, a2: table, a3: string?
        local v1 = {}
        local v2 = {}

        for i, j in a2 do
            if j.id and not v2[j.id] then
                v2[j.id] = true
                table.insert(v1, j)
            end
        end

        return {conversationId = a1, messages = v1, newerBoundaryId = a3}
    end
)