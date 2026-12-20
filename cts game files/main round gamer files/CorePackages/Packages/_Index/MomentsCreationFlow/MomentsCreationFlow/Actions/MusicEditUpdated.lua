-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Actions.MusicEditUpdated
-- Decompile time: 0.42 ms

local Parent = script:FindFirstAncestor("MomentsCreationFlow").Parent
require(Parent.MomentsCommon)

return require(Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 13
        return {musicEdit = a1}
    end
)