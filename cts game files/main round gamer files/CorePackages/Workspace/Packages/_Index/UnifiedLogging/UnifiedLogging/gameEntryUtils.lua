-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.gameEntryUtils
-- Decompile time: 0.86 ms

return {
    extractFieldsFromGameEntry = function(a1) -- Line: 6
        if not a1 then
            return {}
        end

        return {universeId = a1.universeId, placeId = a1.placeId}
    end,
}