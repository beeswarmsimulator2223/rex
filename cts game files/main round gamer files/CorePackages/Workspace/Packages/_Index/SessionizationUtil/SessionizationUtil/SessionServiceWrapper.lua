-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SessionizationUtil.SessionizationUtil.SessionServiceWrapper
-- Decompile time: 3.42 ms

local Parent = (script:FindFirstAncestor("SessionizationUtil")).Parent
local SessionService = game:GetService("SessionService")

return {
    SessionChangedSignal = require(Parent.AppCommonLib).Signal.new(),
    GetRootSID = function(a1) -- Line: 15; upvalues: SessionService (val)
        return SessionService:GetRootSID()
    end,
    SetSession = function(self, a2, a3, a4) -- Line: 19; upvalues: SessionService (val)
        local SessionTag = SessionService:GetSessionTag(a3)
        SessionService:SetSession(a2, a3, a4)

        local SessionTag_2 = SessionService:GetSessionTag(a3)

        if SessionTag_2 ~= SessionTag then
            self.SessionChangedSignal:fire(a3, SessionTag_2)
        end
    end,
    ReplaceSession = function(self, a2, a3) -- Line: 31; upvalues: SessionService (val)
        local SessionTag = SessionService:GetSessionTag(a2)
        SessionService:ReplaceSession(a2, a3)

        local SessionTag_2 = SessionService:GetSessionTag(a2)

        if SessionTag_2 ~= SessionTag then
            self.SessionChangedSignal:fire(a2, SessionTag_2)
        end
    end,
    RemoveSession = function(a1, a2) -- Line: 43; upvalues: SessionService (val)
        SessionService:RemoveSession(a2)
    end,
    RemoveSessionsWithMetadataKey = function(a1, a2) -- Line: 47; upvalues: SessionService (val)
        SessionService:RemoveSessionsWithMetadataKey(a2)
    end,
    GetMetadata = function(a1, a2, a3) -- Line: 51; upvalues: SessionService (val)
        return SessionService:GetMetadata(a2, a3)
    end,
    SetMetadata = function(a1, a2, a3, a4) -- Line: 55; upvalues: SessionService (val)
        SessionService:SetMetadata(a2, a3, a4)
    end,
    RemoveMetadata = function(a1, a2, a3) -- Line: 59; upvalues: SessionService (val)
        SessionService:RemoveMetadata(a2, a3)
    end,
    SessionExists = function(a1, a2) -- Line: 63; upvalues: SessionService (val)
        return SessionService:SessionExists(a2)
    end,
    GetSessionTag = function(a1, a2) -- Line: 67; upvalues: SessionService (val)
        return SessionService:GetSessionTag(a2)
    end,
    generateSessionInfoString = function(a1, a2, a3, a4, a5) -- Line: 71; upvalues: SessionService (val)
        return SessionService:GenerateSessionInfoString(a2, a3, a4, a5)
    end,
}