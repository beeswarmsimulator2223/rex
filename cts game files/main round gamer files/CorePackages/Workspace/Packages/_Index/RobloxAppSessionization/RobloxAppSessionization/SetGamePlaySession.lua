-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppSessionization.RobloxAppSessionization.SetGamePlaySession
-- Decompile time: 0.70 ms

local SessionType = require(script.Parent.SessionType)
return function(a1, a2, a3) -- Line: 8; upvalues: SessionType (val)
    assert(a1, "sessionManager can't be nil")
    a1:RemoveSessionsWithMetadataKey(SessionType.Metadata.GamePlay.GamePlaySession)
    a1:SetSession(SessionType.StructuralIdentifier.Level1, a2, a2)
    a1:SetMetadata(a2, SessionType.Metadata.GamePlay.GamePlaySession, "True")

    if a3 then
        a1:SetMetadata(a2, SessionType.Metadata.GamePlay.DeleteOnGameLeave, "True")
    end
end