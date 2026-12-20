-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Actions.SelectedCaptureUpdated
-- Decompile time: 0.45 ms

return require((script:FindFirstAncestor("MomentsCreationFlow")).Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 10; types: a1: userdata
        return {capture = a1}
    end
)