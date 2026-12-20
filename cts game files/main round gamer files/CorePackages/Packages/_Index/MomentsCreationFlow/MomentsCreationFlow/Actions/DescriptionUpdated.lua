-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Actions.DescriptionUpdated
-- Decompile time: 0.35 ms

return require((script:FindFirstAncestor("MomentsCreationFlow")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10; types: a1: string
        return {description = a1}
    end
)