-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.GetFFlagEdpPlayerFeedbackCommentsOnly
-- Decompile time: 0.49 ms

game:DefineFastFlag("EdpPlayerFeedbackCommentsOnly", false)
return function() -- Line: 3
    return game:GetFastFlag("EdpPlayerFeedbackCommentsOnly")
end