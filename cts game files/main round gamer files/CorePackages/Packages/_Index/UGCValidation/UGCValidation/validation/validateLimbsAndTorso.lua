-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validation.validateLimbsAndTorso
-- Decompile time: 8.80 ms

local Parent = script.Parent.Parent
local Analytics = require(Parent.Analytics)
local Constants = require(Parent.Constants)
local validateMeshPartBodyPart = require(Parent.validation.validateMeshPartBodyPart)
local validateTags = require(Parent.validation.validateTags)
local FailureReasonsAccumulator = require(Parent.util.FailureReasonsAccumulator)
local createLimbsAndTorsoSchema = require(Parent.util.createLimbsAndTorsoSchema)

require(Parent.util.Types)

local function getInstance(a1, a2) -- Line: 13; types: a1: table, a2: string
    for k, v in pairs(a1) do
        if v.Name == a2 then
            return v
        end
    end

    return nil
end

local function areTopLevelFoldersCorrect(a1, a2) -- Line: 22; types: a1: table, a2: table
    local v1

    if not (#a1 == #a2) then
        return false
    end

    local v2 = nil
    local v3 = nil

    for i, j in a2, v2, v3 do
        for k, v in pairs(a1) do
            if v.Name == j then
                v1 = v

                if v1 and v1.ClassName == "Folder" then
                    break
                end

                return false
            end
        end

        v1 = nil

        if v1 and v1.ClassName == "Folder" then
            continue
        end

        return false
    end

    return true
end

local function getFullNameWithoutRootFolder(a1, a2) -- Line: 36; types: a1: userdata, a2: string
    local FullName = a1:GetFullName()
    local v1, v2 = string.find(FullName, a2 .. "%.")

    assert(v1 and v2)

    return (string.sub(FullName, v2 + 1, #FullName))
end

local function compareFolderInfo(a1, a2, a3) -- Line: 43; upvalues: FailureReasonsAccumulator (val), Analytics (val)
    local v1 = FailureReasonsAccumulator.new()
    local v2 = nil
    local v3 = nil
    local v4, v5 = a2, a3

    for i, j in a1, v2, v3 do
        if v4[i] == nil or v4[i] ~= j then
            Analytics.reportFailure(Analytics.ErrorType.validateLimbsAndTorso_FolderInfoMismatch, nil, v5)

            v1:updateReasons(
                false,
                {
                    (("Attribute %* has different values in different children folders. You need to use the same value in all folders."):format(i)),
                }
            )
        end
    end

    return v1:getFinalResults()
end

local function validateFolderAssetIdsMatch(a1, a2, a3)
    -- Line: 65
    -- upvalues: FailureReasonsAccumulator (val), Constants (val), compareFolderInfo (val)
    -- types: a1: table, a2: table
    local FullName, v1, v2, v3, v4, v5, v6

    if #a2 == 1 then
        return true
    end

    local v7 = nil
    local v8 = FailureReasonsAccumulator.new()
    local v9 = nil
    local v10 = nil
    local v11, v12 = a1, a3

    for i, j in a2, v9, v10 do
        if j ~= Constants.FOLDER_NAMES.R6 then
            for k, v in pairs(v11) do
                if v.Name == j then
                    assert(v)

                    v2 = {}

                    for k2, n in v1:GetDescendants() do
                        v3 = Constants.CONTENT_ID_FIELDS[n.ClassName]

                        if v3 then
                            for m, i5 in v3 do
                                FullName = n:GetFullName()
                                v5, v6 = string.find(FullName, j .. "%.")

                                assert(v5 and v6)

                                v4 = string.sub(FullName, v6 + 1, #FullName) .. "." .. i5
                                v2[v4] = n[i5]
                            end
                        end
                    end

                    if v7 then
                        v8:updateReasons((compareFolderInfo(v7, v2, v12)))
                        v8:updateReasons((compareFolderInfo(v2, v7, v12)))
                    else
                        v7 = v2
                    end

                    break
                end
            end

            assert(nil)

            v2 = {}

            for i6, i7 in v1:GetDescendants() do
                v3 = Constants.CONTENT_ID_FIELDS[i7.ClassName]

                if v3 then
                    for i8, i9 in v3 do
                        FullName = i7:GetFullName()
                        v5, v6 = string.find(FullName, j .. "%.")

                        assert(v5 and v6)

                        v4 = string.sub(FullName, v6 + 1, #FullName) .. "." .. i9
                        v2[v4] = i7[i9]
                    end
                end
            end

            if v7 then
                v8:updateReasons((compareFolderInfo(v7, v2, v12)))
                v8:updateReasons((compareFolderInfo(v2, v7, v12)))
            else
                v7 = v2
            end
        end
    end

    return v8:getFinalResults()
end

local function validateR6Folder(a1, a2, a3)
    -- Line: 108
    -- upvalues: FailureReasonsAccumulator (val), Analytics (val), validateTags (val)
    -- types: a1: userdata
    local v1 = FailureReasonsAccumulator.new()

    if #a1:GetChildren() > 0 then
        Analytics.reportFailure(Analytics.ErrorType.validateLimbsAndTorso_R6FolderHasChildren, nil, a3)

        v1:updateReasons(
            false,
            {
                string.format("Deprecated R6 folder for '%s' should be empty. You need to clear that folder and try again.", a2.Name),
            }
        )
    end

    v1:updateReasons((validateTags(a1, a3)))

    return v1:getFinalResults()
end

return function(a1)
    -- Line: 130
    -- upvalues: Constants (val), areTopLevelFoldersCorrect (val), Analytics (val), validateR6Folder (val)
    -- upvalues: validateMeshPartBodyPart (val), createLimbsAndTorsoSchema (val), validateFolderAssetIdsMatch (val)
    local v1, v2, v3, v4
    assert(a1.instances ~= nil, "instances required in validationContext for validateLimbsAndTorso")

    local instances = a1.instances
    assert(a1.assetTypeEnum ~= nil, "assetTypeEnum required in validationContext for validateLimbsAndTorso")

    local requireAllFolders = a1.requireAllFolders
    local assetTypeEnum = a1.assetTypeEnum
    local v5 = {Constants.FOLDER_NAMES.R15ArtistIntent}

    if requireAllFolders then
        table.insert(v5, Constants.FOLDER_NAMES.R15Fixed)
        table.insert(v5, Constants.FOLDER_NAMES.R6)
    end

    if not areTopLevelFoldersCorrect(instances, v5) then
        Analytics.reportFailure(Analytics.ErrorType.validateLimbsAndTorso_TopLevelFolders, nil, a1)
        return false,
            {
                "Incorrect hierarchy for asset with the following missing folders: "
                    .. table.concat(v5, ", "),
            }
    end

    local v6 = nil
    local v7 = nil
    local v8 = a1

    for i, j in v5, v6, v7 do
        for k, v in pairs(instances) do
            if v.Name == j then
                v1 = v

                if j ~= Constants.FOLDER_NAMES.R6 then
                    v3, v4 = validateMeshPartBodyPart(v1, createLimbsAndTorsoSchema(assetTypeEnum, j, v8), v8)
                else
                    v3, v4 = validateR6Folder(v1, assetTypeEnum, v8)
                end

                v2 = v3

                if not v2 then
                    return v2, v4
                end

                break
            end
        end

        v1 = nil

        if j ~= Constants.FOLDER_NAMES.R6 then
            v3, v4 = validateMeshPartBodyPart(v1, createLimbsAndTorsoSchema(assetTypeEnum, j, v8), v8)
        else
            v3, v4 = validateR6Folder(v1, assetTypeEnum, v8)
        end

        v2 = v3

        if not v2 then
            return v2, v4
        end
    end

    return validateFolderAssetIdsMatch(instances, v5, v8)
end