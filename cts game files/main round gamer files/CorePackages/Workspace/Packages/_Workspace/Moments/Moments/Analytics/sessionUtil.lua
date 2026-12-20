-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.sessionUtil
-- Decompile time: 0.62 ms

local SessionService = game:GetService("SessionService")
return {
    setPlayIntent = function(a1) -- Line: 30; upvalues: SessionService (val); types: a1: string
        if not SessionService:SessionExists("level2a") then
            return
        end

        SessionService:SetMetadata("level2a", "playIntentId", a1)
    end,
}