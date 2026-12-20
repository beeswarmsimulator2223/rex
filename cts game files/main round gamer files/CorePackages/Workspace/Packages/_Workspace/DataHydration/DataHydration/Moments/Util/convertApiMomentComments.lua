-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.convertApiMomentComments
-- Decompile time: 1.40 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
require(Parent.MomentsTypes)

return function(a1) -- Line: 12
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.creatorEnabled) == "boolean"
        and type(a1.viewerCanRead) == "boolean"
        and type(a1.viewerCanWrite) == "boolean" then
        return {
            count = if type(a1.count) ~= "number" then nil else a1.count,
            countIsCapped = if type(a1.countIsCapped) ~= "boolean" then nil else a1.countIsCapped,
            creatorEnabled = a1.creatorEnabled,
            viewerCanRead = a1.viewerCanRead,
            viewerCanWrite = a1.viewerCanWrite,
        }
    end

    return nil
end