-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Common.tryLoadRbxthumbAsync
-- Decompile time: 1.19 ms

local ContentProvider = game:GetService("ContentProvider")
return function(a1, a2) -- Line: 3; upvalues: ContentProvider (val); types: a1: string, a2: number?
    local v1 = a2 or 5

    if (ContentProvider:GetAssetFetchStatus(a1)) == Enum.AssetFetchStatus.Success then
        return a1
    end

    ContentProvider:PreloadAsync({a1})

    local v2 = 0
    local v3 = a1

    while true do
        if (ContentProvider:GetAssetFetchStatus(v3)) == Enum.AssetFetchStatus.Success then
            break
        end

        v2 = v2 + task.wait()

        if v1 < v2 then
            error((("timed out after %* seconds when loading %*"):format(v1, v3)))
        end
    end

    return v3
end