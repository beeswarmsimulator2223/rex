-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.CreationController.useCreationController
-- Decompile time: 0.48 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local CreationControllerContext = require(MomentsCreation.CreationController.CreationControllerContext)

require(MomentsCreation.Types.CreationFlowTypes)

return function() -- Line: 14; upvalues: React (val), CreationControllerContext (val)
    local v1 = React.useContext(CreationControllerContext)
    assert(v1 ~= nil, "useCreationController must be used within a CreationControllerProvider")

    return v1
end