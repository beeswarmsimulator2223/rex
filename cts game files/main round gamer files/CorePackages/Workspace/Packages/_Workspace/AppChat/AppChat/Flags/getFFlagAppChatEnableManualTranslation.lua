-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Flags.getFFlagAppChatEnableManualTranslation
-- Decompile time: 0.67 ms

local FFlagAppChatEnableAutotranslation = require(script.Parent.FFlagAppChatEnableAutotranslation)
game:DefineFastFlag("AppChatEnableManualTranslation", false)

return function() -- Line: 5; upvalues: FFlagAppChatEnableAutotranslation (val)
    return game:GetFastFlag("AppChatEnableManualTranslation") and FFlagAppChatEnableAutotranslation
end