-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.RegisterAdditionalAuditContent
-- Decompile time: 0.55 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local useAdditionalAuditContent = (require(AuthCommon.Stores.AuditContentContext.AuditContentContext)).useAdditionalAuditContent
local GetFFlagEnableAuditSystem = require(AuthCommon.Flags.GetFFlagEnableAuditSystem)

return function(a1)
    -- Line: 21
    -- upvalues: GetFFlagEnableAuditSystem (val), useAdditionalAuditContent (val)
    -- types: a1: table
    if not GetFFlagEnableAuditSystem() then
        return nil
    end

    useAdditionalAuditContent(a1.contentKey, a1.value)

    return nil
end