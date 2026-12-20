-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.ValidationHints
-- Decompile time: 13.72 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

require(Parent.util.Types)

local BoundsCalculator = require(Parent.util.BoundsCalculator)
local BoundsDataUtils = require(Parent.util.BoundsDataUtils)
local ParseContentIds = require(Parent.util.ParseContentIds)
local getMeshInfo = require(Parent.util.getMeshInfo)
local getMeshVerts = require(Parent.util.getMeshVerts)
local v1 = {}
local u31 = {MeshPart = {"MeshId"}}
local u34 = {MeshPart = {MeshId = true}}

local function validateMeshIds(a1, a2)
    -- Line: 34
    -- upvalues: ParseContentIds (val), u31 (val), u34 (val)
    -- types: a1: userdata
    if not ParseContentIds.parseWithErrorCheck(
        {},
        {},
        a1,
        u31,
        u34,
        a2
    ) then
        return false, {a1.Name .. " does not have a MeshId"}
    end

    return true
end

local function validateAllMeshParts(a1, a2) -- Line: 52; upvalues: Constants (val), validateMeshIds (val)
    local v1, v2, v3, v4, v5, v6, v7, v8
    local ASSET_TYPE_INFO = Constants.ASSET_TYPE_INFO
    local v9 = nil
    local v10 = nil
    local v11, v12 = a1, a2

    for i, j in ASSET_TYPE_INFO, v9, v10 do
        if j.isBodyPart then
            for k, v in pairs(j.subParts) do
                v1 = v11[k]

                if v1 and v1.ClassName == "MeshPart" then
                    if v1.Name ~= k then
                        return false, {k .. " input data is incorrectly set-up"}
                    end

                    v2, v3 = validateMeshIds(v1, v12)

                    if not v2 then
                        return false, v3
                    end

                    v4 = {[v.rigAttachmentToParent.name] = 0}
                    v5 = 1
                    v7 = nil
                    v8 = nil

                    for k2 in v.otherAttachments, v7, v8 do
                        if string.find(k2, "RigAttachment$") ~= nil then
                            v4[k2] = 0
                            v5 = v5 + 1
                        end
                    end

                    v6 = 0

                    for n, m in v1:GetChildren() do
                        if m.ClassName == "Attachment" and v4[m.Name] then
                            if v4[m.Name] == 1 then
                                return false, {k .. " has duplicate rig attachments: " .. m.Name}
                            end

                            v4[m.Name] = v4[m.Name] + 1
                            v6 = v6 + 1
                        end
                    end

                    if v6 == v5 then
                        continue
                    end

                    return false, {"Missing rig attachments"}
                end

                return false, {k .. " missing"}
            end
        end
    end

    return true
end

local function isWindowValid(a1, a2) -- Line: 107; types: a1: number, a2: number
    return a1 <= a2
end

local u39 = {"X", "Y", "Z"}

local function calculateScalingWindow(a1, a2) -- Line: 116; upvalues: BoundsDataUtils (val), u39 (val)
    local v1, v2, v3, v4, v5, v6
    local v7 = {}
    v5, _, v6 = BoundsDataUtils.calculateBoundsDimensions(a1)
    v7.meshSize = v5
    v7.overallSize = v6
    v7.scaleTypes = {}
    local v8 = nil
    local v9 = nil

    for i, j in a2, v8, v9 do
        v1 = {max = (1 / 0), min = (-1 / 0)}
        v2 = nil
        v3 = nil

        for k, n in u39, v2, v3 do
            v4 = {
                min = 5e-05 + j.minSize[n] / v5[n],
                max = j.maxSize[n] / v6[n] - 5e-05,
            }
            v1[n] = v4
            v4 = v1[n]
            v4.ok = v1[n].min <= v1[n].max
            v1.max = math.min(v1.max, v1[n].max)
            v1.min = math.max(v1.min, v1[n].min)
        end

        v1.ok = v1.min <= v1.max
        v7.scaleTypes[i] = v1
    end

    return v7
end

local function combineScalingWindows(a1) -- Line: 144
    local v1, v2, v3
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        v2 = nil
        v3 = nil

        for k, n in j.scaleTypes, v2, v3 do
            v1 = v4[k] or {max = (1 / 0), min = (-1 / 0)}
            v4[k] = v1
            v1 = v4[k]
            v1.max = math.min(v4[k].max, n.max)
            v1 = v4[k]
            v1.min = math.max(v4[k].min, n.min)
        end
    end

    return v4
end

local function createFinalResults(a1) -- Line: 160; upvalues: u39 (val)
    local v1
    local v2 = {meshSize = a1.meshSize, overallSize = a1.overallSize}
    local v3 = nil
    local v4 = nil

    for i, j in a1.scaleTypes, v3, v4 do
        v1 = {}

        for k, n in u39 do
            v1[n] = j[n]
        end

        v1.ok = j.ok
        v1.min = j.min
        v1.max = j.max
        v2[i] = v1
    end

    return v2
end

function v1.preprocessDataAsync(a1, a2)
    -- Line: 180
    -- upvalues: validateAllMeshParts (val), Constants (val), getMeshInfo (val), getMeshVerts (val)
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10, v11 = validateAllMeshParts(a1, a2)

    if not v10 then
        return {ok = false, errors = v11}
    end

    local v12 = {}
    local ASSET_TYPE_INFO = Constants.ASSET_TYPE_INFO
    local v13 = nil
    local v14 = nil
    local v15, v16 = a1, a2

    for i, j in ASSET_TYPE_INFO, v13, v14 do
        if j.isBodyPart then
            v1 = nil
            v2 = nil

            for k in j.subParts, v1, v2 do
                assert(v15[k].ClassName == "MeshPart")

                v3 = v15[k]
                v4, v5, v6 = getMeshInfo(v3, Constants.MESH_CONTENT_TYPE.RENDER_MESH, v16)

                if not v4 then
                    return {ok = false, errors = v5}
                end

                v12[v3.MeshId] = {}
                v5 = v12[v3.MeshId]
                v7, v8, v9 = getMeshVerts(v6, v16)

                if not v7 then
                    return {ok = false, errors = v8}
                end

                v5.verts = v9
            end
        end
    end

    return {ok = true, cache = {meshData = v12}}
end

function v1.isPreprocessDataCached(a1, a2) -- Line: 232; upvalues: Constants (val)
    local v1, v2
    local meshData = a2.meshData
    local v3 = nil
    local v4 = nil

    for i, j in Constants.ASSET_TYPE_INFO, v3, v4 do
        if j.isBodyPart then
            for k in pairs(j.subParts) do
                v1 = a1[k]

                if v1 and v1.ClassName == "MeshPart" and v1.MeshId ~= "" then
                    if not meshData then
                        return false
                    end

                    v2 = meshData[v1.MeshId]

                    if not v2 or not v2.verts then
                        return false
                    end
                end
            end
        end
    end

    return true
end

function v1.calculateScaleToValidateBoundsAsync(a1, a2, a3)
    -- Line: 268
    -- upvalues: validateAllMeshParts (val), BoundsCalculator (val), BoundsDataUtils (val), calculateScalingWindow (val)
    -- upvalues: Constants (val), combineScalingWindows (val), createFinalResults (val)
    local min_2, v1
    local v2, v3 = validateAllMeshParts(a1, a2)

    if not v2 then
        return {ok = false, errors = v3}
    end

    local v4, v5, v6 = BoundsCalculator.calculateIndividualFullBodyPartsData(a1, a2, a3, true)

    if not v4 then
        return {ok = false, errors = v5 or {"Errors calculating parts metrics"}}
    end

    local v7 = {}

    for i, j in v6 do
        v7 = BoundsDataUtils.combineBounds(v7, j.boundsData)
    end

    local v8 = {FullBody = calculateScalingWindow(v7, Constants.FULL_BODY_BOUNDS)}
    local v9 = nil
    local v10 = nil

    for k, n in Constants.ASSET_TYPE_INFO, v9, v10 do
        if n.isBodyPart then
            v1 = {}

            for m in n.subParts do
                v1 = BoundsDataUtils.combineBounds(v1, v6[m].boundsData)
            end

            v8[k.Name] = (calculateScalingWindow(v1, Constants.ASSET_TYPE_INFO[k].bounds))
        end
    end

    local v11 = nil
    v9 = nil

    for i5, i6 in combineScalingWindows(v8) do
        if i6.min <= i6.max then
            if i6.min <= 1 and 1 <= i6.max then
                v11 = 1
                v9 = i5
                break
            end

            min_2 = if not ((math.abs(1 - i6.min)) < math.abs(1 - i6.max)) then
                i6.max
            else
                i6.min

            if not v11 or (math.abs(1 - min_2)) < math.abs(1 - v11) then
                v11 = min_2
                v9 = i5
            end
        end
    end

    v10 = {ok = true, Overall = {ok = v11 ~= nil, scale = v11, scaleType = v9}}

    for i7, i8 in v8 do
        v10[i7] = (createFinalResults(i8))
    end

    return v10
end

return v1