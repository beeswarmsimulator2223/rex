-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.FetchGameMedia
-- Decompile time: 1.36 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Promise = require(Parent.Promise)
local GetGameMedia = require(AuthCommon.Http.Requests.GetGameMedia)

function FetchGameMedia(a1, a2) -- Line: 8; upvalues: GetGameMedia (val), Promise (val); types: a2: string
    assert(typeof(a2) == "string", "universeId must be a string")
    assert(#a2 > 0, "universeId must be a non-empty string")

    return (GetGameMedia(a1, a2)):andThen(function(a1) -- Line: 12; upvalues: Promise (upval)
        if a1 and a1.responseBody then
            local data = a1.responseBody.data

            if data == nil then
                return Promise.reject()
            end

            local v1 = {}

            for i, v in ipairs(data) do
                table.insert(
                    v1,
                    {id = v.id, assetTypeId = v.assetTypeId, imageId = v.imageId}
                )
            end

            return Promise.resolve(v1)
        end

        return Promise.reject()
    end)
end

return FetchGameMedia