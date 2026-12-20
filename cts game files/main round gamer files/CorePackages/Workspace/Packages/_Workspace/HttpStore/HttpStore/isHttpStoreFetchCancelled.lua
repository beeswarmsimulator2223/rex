-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HttpStore.HttpStore.isHttpStoreFetchCancelled
-- Decompile time: 0.73 ms

local Parent = script.Parent.Parent
local HttpResponseStatus = require(Parent.InternalHttpStore).HttpResponseStatus

return function(a1) -- Line: 9; upvalues: HttpResponseStatus (val)
    if a1.status ~= HttpResponseStatus.Failed then
        return false
    end

    if a1.cancelled == true then
        return true
    end

    local response = a1.response

    if response and response.HttpError == Enum.HttpError.Aborted then
        return true
    end

    return false
end