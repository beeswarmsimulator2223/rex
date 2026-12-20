-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Actions.TextOverlayEditsUpdated
-- Decompile time: 0.36 ms

local Parent = script:FindFirstAncestor("MomentsCreationFlow").Parent
require(Parent.MomentsCommon)

return require(Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 13; types: a1: table
        return {textOverlayEdits = a1}
    end
)