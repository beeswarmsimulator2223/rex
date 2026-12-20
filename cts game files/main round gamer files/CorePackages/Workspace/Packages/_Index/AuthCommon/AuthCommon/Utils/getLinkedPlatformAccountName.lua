-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.getLinkedPlatformAccountName
-- Decompile time: 0.29 ms

return function(a1) -- Line: 8
    local v1 = a1.getPlatformAccountName()

    if v1 and a1.getUseSingleSignOn() then
        return v1
    end

    return nil
end