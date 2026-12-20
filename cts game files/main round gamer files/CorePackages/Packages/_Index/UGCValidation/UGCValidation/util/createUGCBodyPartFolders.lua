-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createUGCBodyPartFolders
-- Decompile time: 2.79 ms

local Parent = script.Parent.Parent
require(Parent.util.BundlesMetadata)

local Constants = require(Parent.Constants)

local function getUGCBodyPartsAssetTypeMap(a1, a2, a3)
    -- Line: 43
    -- upvalues: Constants (val)
    -- types: a1: userdata, a3: string
    local v1, v2
    assert((a1:IsA("Model")))

    local v3 = a2[a3]

    if v3 == nil then
        return {}
    end

    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in Constants.UGC_BODY_PARTS, v5, v6 do
        v1 = a1:FindFirstChild(j)

        if v1 ~= nil then
            v2 = Constants.UGC_BODY_PART_NAMES_TO_ASSET_TYPE[j]
            assert(v2 ~= nil, "Body part doesn't map to an asset type")

            if v3.allowedAssetTypeSettings[v2.Name] ~= nil then
                if v4[v2] ~= nil then
                    table.insert(v4[v2], v1)
                else
                    v4[v2] = {v1}
                end
            end
        end
    end

    return v4
end

return function(a1, a2, a3, a4)
    -- Line: 97
    -- upvalues: getUGCBodyPartsAssetTypeMap (val), Constants (val)
    -- types: a1: userdata, a3: string, a4: boolean?
    local Folder, Folder_2, v1
    assert(a1:IsA("Model"), "Invalid root instance, must be a model")

    local v2 = {}
    local v3 = (getUGCBodyPartsAssetTypeMap(a1, a2, a3))
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        if table.find(Constants.ASSET_TYPES_THAT_SKIP_FOLDER, i) == nil then
            Folder = Instance.new("Folder")
            Folder.Name = Constants.FOLDER_NAMES.R15ArtistIntent

            for k, n in j do
                n.Parent = Folder
            end

            v1 = {Folder}
            v2[i] = v1

            if v6 then
                v1 = Folder:Clone()
                v1.Name = Constants.FOLDER_NAMES.R15Fixed

                table.insert(v2[i], v1)

                Folder_2 = Instance.new("Folder")
                Folder_2.Name = Constants.FOLDER_NAMES.R6

                table.insert(v2[i], Folder_2)
            end
        else
            v2[i] = j
        end
    end

    return v2
end