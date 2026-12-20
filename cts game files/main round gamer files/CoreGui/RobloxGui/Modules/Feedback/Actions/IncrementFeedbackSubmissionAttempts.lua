-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Actions.IncrementFeedbackSubmissionAttempts
-- Decompile time: 0.30 ms

return require((game:GetService("CorePackages")).Packages.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 8
        return {numFeedbackSubmissionAttempts = a1}
    end
)