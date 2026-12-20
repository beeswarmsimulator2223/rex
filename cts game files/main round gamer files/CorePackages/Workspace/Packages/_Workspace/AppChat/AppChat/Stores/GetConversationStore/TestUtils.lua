-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetConversationStore.TestUtils
-- Decompile time: 6.26 ms

return {
    seedConversationStore = function(a1, a2, a3) -- Line: 2; types: a2: table?
        a1.clear()

        local _pairs = pairs

        for k, v in _pairs(
            a2 or {}
        ) do
            a1.upsertConversation(v)
        end

        if a3 ~= nil then
            a1.setListStatus(a3)
        end
    end,
}