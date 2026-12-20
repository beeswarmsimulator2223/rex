-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.MessageDisplayStore.NameInfo
-- Decompile time: 0.58 ms

return {
    isNameLoading = function(a1) -- Line: 9; types: a1: table?
        local name = if a1 == nil then nil else a1.name
        local v1 = true

        if name ~= nil then
            v1 = name == ""
        end

        return v1
    end,
}