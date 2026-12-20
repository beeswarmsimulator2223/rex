-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.cancelledTurnResume
-- Decompile time: 0.92 ms

return {
    isCancelConfirmed = function(a1, a2) -- Line: 18; types: a1: table, a2: table
        if a1.startSequenceId ~= nil then
            return a2.cancelledTurnEnded
        end

        local latestDoneTurnStartSequenceId = a2.latestDoneTurnStartSequenceId
        local v1 = false

        if latestDoneTurnStartSequenceId ~= nil then
            v1 = (a1.baselineSequenceId or -1) < latestDoneTurnStartSequenceId
        end

        return v1
    end,
}