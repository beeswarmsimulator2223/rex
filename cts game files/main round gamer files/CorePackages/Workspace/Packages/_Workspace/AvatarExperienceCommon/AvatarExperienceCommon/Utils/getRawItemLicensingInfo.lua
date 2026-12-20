-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getRawItemLicensingInfo
-- Decompile time: 0.60 ms

return function(a1) -- Line: 1
    if type(a1) ~= "table" then
        return nil
    end

    if a1.itemLicensingInfo ~= nil then
        return a1.itemLicensingInfo
    end

    return a1.license
end