-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Actions.CreationFlowMusicInfoRetrieved
-- Decompile time: 0.32 ms

local Parent = script:FindFirstAncestor("MomentsCreationFlow").Parent
require(Parent.MomentsCommon)

return require(Parent.Rodux).makeActionCreator(
    script.Name,
    function(a1) -- Line: 13
        return {musicInfos = a1}
    end
)