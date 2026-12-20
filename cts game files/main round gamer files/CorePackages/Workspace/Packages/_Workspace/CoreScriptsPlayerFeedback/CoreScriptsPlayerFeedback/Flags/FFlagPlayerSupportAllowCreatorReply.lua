-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Flags.FFlagPlayerSupportAllowCreatorReply
-- Decompile time: 0.66 ms

local FFlagPlayerSupportSharedFormFields = require(script.Parent.FFlagPlayerSupportSharedFormFields)
return game:DefineFastFlag("PlayerSupportAllowCreatorReply", false)
    and FFlagPlayerSupportSharedFormFields and game:GetEngineFeature("PlayerSupportReplyChoice")