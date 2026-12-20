-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.getShouldRefetchMessages
-- Decompile time: 0.62 ms

return function(a1) -- Line: 1
    if not a1.existing then
        return false
    end

    if a1.new.lastUpdated
        and a1.existing.lastUpdated
        and (math.floor((a1.existing.lastUpdated:GetUnixTimestamp())))
            < math.floor((a1.new.lastUpdated:GetUnixTimestamp())) then
        return true
    end

    if a1.new.hasUnreadMessages and not a1.existing.hasUnreadMessages then
        return true
    end

    return false
end