-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.GetDxBlob
-- Decompile time: 0.59 ms

return function(a1) -- Line: 1
    if a1 ~= nil and a1.errors ~= nil and a1.errors[1] and a1.errors[1].fieldData then
        return a1.errors[1].fieldData
    end

    return ""
end