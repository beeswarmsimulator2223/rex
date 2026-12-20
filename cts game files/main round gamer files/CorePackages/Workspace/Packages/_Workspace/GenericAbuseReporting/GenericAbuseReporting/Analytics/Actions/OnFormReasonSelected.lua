-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Analytics.Actions.OnFormReasonSelected
-- Decompile time: 0.55 ms

return require((script:FindFirstAncestor("GenericAbuseReporting")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 13; types: a1: table
        return {reason_selection = a1.reason_selection}
    end
)