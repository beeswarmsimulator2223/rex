-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.hasPendingLocalToolResponse
-- Decompile time: 2.38 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagBuildExperienceManageDevProduct = require(BuildExperience.Flags.FFlagBuildExperienceManageDevProduct)

require(script.Parent.chatTypes)

return function(a1) -- Line: 11; upvalues: FFlagBuildExperienceManageDevProduct (val)
    for i in a1.askUserByToolCallId do
        if not a1.submittedToolCallIds[i] then
            return true
        end
    end

    for j in a1.planByToolCallId do
        if not a1.submittedToolCallIds[j] then
            return true
        end
    end

    if FFlagBuildExperienceManageDevProduct then
        for k in a1.devProductByToolCallId do
            if not a1.submittedToolCallIds[k] then
                return true
            end
        end
    end

    return false
end