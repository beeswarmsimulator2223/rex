-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Upload.setPublishedMomentOnUploadStore
-- Decompile time: 0.50 ms

local refreshOwnMomentsAfterPublish = require(script.Parent.refreshOwnMomentsAfterPublish)
return function(a1, a2, a3) -- Line: 22; upvalues: refreshOwnMomentsAfterPublish (val); types: a1: number, a2: table
    local v1 = refreshOwnMomentsAfterPublish(a1, a3)

    if v1 ~= nil then
        a2.setSuccess(v1)
        return
    end

    a2.setSuccess(a1)
end