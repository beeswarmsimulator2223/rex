-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEnableChatNewMessage
-- Decompile time: 4.47 ms

local u5 = game:DefineFastFlag("EnableChatNewMessage", false)
local GetFFlagEnableAppChatInExperience = require(script.Parent.GetFFlagEnableAppChatInExperience)

return function() -- Line: 5; upvalues: u5 (val), GetFFlagEnableAppChatInExperience (val)
    return u5 and GetFFlagEnableAppChatInExperience()
end