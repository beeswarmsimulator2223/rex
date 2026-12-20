-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.setHomePageSessionInfo
-- Decompile time: 0.87 ms

local Parent = (script:FindFirstAncestor("Home")).Parent
local SessionType = require(Parent.RobloxAppSessionization).SessionType

return function(a1, a2, a3) -- Line: 6; upvalues: SessionType (val); types: a2: string?, a3: string?
    if a1 == nil then
        return
    end

    a1:SetSession(SessionType.StructuralIdentifier.Level1, SessionType.StructuralIdentifier.HomePageSessionInfo, SessionType.StructuralIdentifier.HomePageSessionInfo)

    if a2 then
        a1:SetMetadata(SessionType.StructuralIdentifier.HomePageSessionInfo, SessionType.Metadata.HomePageSessionInfo.RequestId, a2)
    end

    if a3 then
        a1:SetMetadata(SessionType.StructuralIdentifier.HomePageSessionInfo, SessionType.Metadata.HomePageSessionInfo.OmniSessionId, a3)
    end
end