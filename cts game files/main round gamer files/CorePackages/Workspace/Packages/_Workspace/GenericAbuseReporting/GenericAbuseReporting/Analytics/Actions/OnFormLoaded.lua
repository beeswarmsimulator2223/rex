-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Analytics.Actions.OnFormLoaded
-- Decompile time: 0.81 ms

return require((script:FindFirstAncestor("GenericAbuseReporting")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 15; types: a1: table
        return {
            context = a1.context,
            place_id = a1.place_id,
            accumulated_time_ms = a1.accumulated_time_ms,
        }
    end
)