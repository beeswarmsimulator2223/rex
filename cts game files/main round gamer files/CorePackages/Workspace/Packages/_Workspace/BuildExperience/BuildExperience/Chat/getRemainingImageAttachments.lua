-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.getRemainingImageAttachments
-- Decompile time: 0.67 ms

require(script.Parent.chatTypes)

local chatConstants = require(script.Parent.chatConstants)

return function(a1) -- Line: 6; upvalues: chatConstants (val); types: a1: table
    return (math.max(0, chatConstants.MAX_IMAGE_ATTACHMENTS - #a1))
end