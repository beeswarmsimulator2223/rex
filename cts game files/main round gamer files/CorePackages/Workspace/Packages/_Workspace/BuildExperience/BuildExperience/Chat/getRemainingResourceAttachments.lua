-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.getRemainingResourceAttachments
-- Decompile time: 1.49 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildChatMaxResourceAttachments = require(BuildExperience.Flags.FIntBuildChatMaxResourceAttachments)

require(script.Parent.chatTypes)

return function(a1) -- Line: 8; upvalues: FIntBuildChatMaxResourceAttachments (val); types: a1: table
    return (math.max(0, FIntBuildChatMaxResourceAttachments - #a1))
end