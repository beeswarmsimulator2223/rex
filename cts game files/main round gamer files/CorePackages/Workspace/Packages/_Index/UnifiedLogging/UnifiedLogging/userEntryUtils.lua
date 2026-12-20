-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.userEntryUtils
-- Decompile time: 0.78 ms

return {
    extractFieldsFromUserEntry = function(a1) -- Line: 7
        if not a1 then
            return {}
        end

        return {
            presence = a1.presence and a1.presence.userPresenceType or "",
            friendStatus = if not a1.isFriend then "notFriend" else "friend",
            presenceUniverseId = if not a1.presence then
                "-1"
            else
                if not a1.presence.universeId then
                    "-1"
                else
                    if a1.presence.universeId == "" then "-1" else a1.presence.universeId,
        }
    end,
}