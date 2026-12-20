-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getContainsChatSetting
-- Decompile time: 0.57 ms

return function(a1) -- Line: 1; types: a1: table?
    if not a1 then
        return false
    end

    local v1 = table.find(a1, "WhoCanChatWithMeInApp")
        or table.find(a1, "WhoCanGroupChatWithMeInApp")
            or table.find(a1, "WhoCanOneOnOnePartyWithMe")
                or table.find(a1, "WhoCanGroupPartyWithMe")

    return v1 ~= nil
end