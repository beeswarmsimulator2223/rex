-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Actions.MomentsEligibilityReceived
-- Decompile time: 0.63 ms

return require(script.Parent.Parent.Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 11; types: a1: number, a2: boolean
        return {universeId = a1, isEligible = a2}
    end
)