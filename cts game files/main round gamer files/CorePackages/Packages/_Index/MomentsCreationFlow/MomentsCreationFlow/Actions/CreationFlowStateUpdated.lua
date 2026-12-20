-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Actions.CreationFlowStateUpdated
-- Decompile time: 0.45 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local Rodux = require(Parent.Rodux)

require(MomentsCreationFlow.Enums.CreationFlowState)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 12
        return {currentState = a1}
    end
)