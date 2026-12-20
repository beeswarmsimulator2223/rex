-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.hasConversationChanged
-- Decompile time: 1.51 ms

local hasSameParticipants = require(script.Parent.hasSameParticipants)
return function(a1) -- Line: 3; upvalues: hasSameParticipants (val)
    if not a1.existing then
        return true
    end

    if a1.new.lastUpdated
        and a1.existing.lastUpdated
        and (math.floor((a1.existing.lastUpdated:GetUnixTimestamp())))
            ~= math.floor((a1.new.lastUpdated:GetUnixTimestamp())) then
        return true
    end

    if a1.existing.title ~= a1.new.title
        or not hasSameParticipants({existing = a1.existing.participants, new = a1.new.participants}) then
        return true
    end

    if a1.new.hasUnreadMessages and not a1.existing.hasUnreadMessages then
        return true
    end

    return false
end