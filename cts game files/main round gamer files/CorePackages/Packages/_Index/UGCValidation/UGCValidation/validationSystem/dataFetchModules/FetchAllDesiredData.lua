-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.dataFetchModules.FetchAllDesiredData
-- Decompile time: 5.47 ms

local Parent = script.Parent.Parent.Parent
local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local FetchEditables = require(Parent.validationSystem.dataFetchModules.FetchEditables)
local FetchCurveAnimations = require(Parent.validationSystem.dataFetchModules.FetchCurveAnimations)
local FetchCurveAnimComputedFrames = require(Parent.validationSystem.dataFetchModules.FetchCurveAnimComputedFrames)
local FetchContentIds = require(Parent.validationSystem.dataFetchModules.FetchContentIds)
local FetchHSRAssets = require(Parent.validationSystem.dataFetchModules.FetchHSRAssets)
local FetchCurveAnimBoneData = require(Parent.validationSystem.dataFetchModules.FetchCurveAnimBoneData)
local FetchFullBodyPartsMetrics = require(Parent.validationSystem.dataFetchModules.FetchFullBodyPartsMetrics)

require(Parent.util.Types)

local SharedDataMember = ValidationEnums.SharedDataMember
local getFFlagUGCValidationAllowFullVaas = require(Parent.flags.getFFlagUGCValidationAllowFullVaas)
local getFFlagUGCValidateHeadAboveTorso = require(Parent.flags.getFFlagUGCValidateHeadAboveTorso)
local resetPhysicsData = require(Parent.util.resetPhysicsData)
local u60 = {
    SharedDataMember.renderMeshesData,
    SharedDataMember.innerCagesData,
    SharedDataMember.outerCagesData,
    SharedDataMember.meshTextures,
}
local u65 = {DATA_FETCH_FAILURE = {}}

function u65.storeDesiredData(a1, a2)
    -- Line: 32
    -- upvalues: getFFlagUGCValidationAllowFullVaas (val), ValidationEnums (val), resetPhysicsData (val), u60 (val)
    -- upvalues: FetchEditables (val), u65 (val), SharedDataMember (val), FetchCurveAnimations (val)
    -- upvalues: FetchCurveAnimComputedFrames (val), FetchContentIds (val), FetchHSRAssets (val)
    -- upvalues: FetchCurveAnimBoneData (val), getFFlagUGCValidateHeadAboveTorso (val), FetchFullBodyPartsMetrics (val)
    -- types: a2: table
    local err_2, success_3
    local rootInstance = a1.rootInstance
    local preloadedEditableMeshes = a1.consumerConfig.preloadedEditableMeshes

    if not preloadedEditableMeshes then
        preloadedEditableMeshes = {}
    end

    local preloadedEditableImages = a1.consumerConfig.preloadedEditableImages

    if not preloadedEditableImages then
        preloadedEditableImages = {}
    end

    if not getFFlagUGCValidationAllowFullVaas()
        and a1.consumerConfig.consumerEnv ~= ValidationEnums.ConsumerEnv.IEC then
        pcall(
            resetPhysicsData,
            {rootInstance},
            {
                isServer = a1.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.Backend,
                bypassFlags = {},
            }
        )
    end

    local u44 = a1.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.IEC
    local v1 = nil
    local v2 = nil
    local v3, v4 = a2, a1

    for i, j in u60, v1, v2 do
        if v3[j] then
            success_3, err_2 = pcall(function()
                -- Line: 49
                -- upvalues: FetchEditables (upval), rootInstance (val), j (val), u44 (val)
                -- upvalues: preloadedEditableMeshes (val), preloadedEditableImages (val)
                return (FetchEditables.getDatas(rootInstance, j, u44, preloadedEditableMeshes, preloadedEditableImages))
            end)

            if not success_3 or not err_2 then
                v4[j] = u65.DATA_FETCH_FAILURE
            else
                v4[j] = err_2
            end
        end
    end

    local v5 = nil

    if v3[SharedDataMember.curveAnimations] then
        local v6
        v2, v6 = FetchCurveAnimations.getData(rootInstance, v4.consumerConfig)
        v5 = v6
        v4.curveAnimations = v2 or u65.DATA_FETCH_FAILURE
    end

    if v3[SharedDataMember.curveAnimComputedFrames] then
        if not v4.curveAnimations or v4.curveAnimations == u65.DATA_FETCH_FAILURE then
            v4.curveAnimComputedFrames = u65.DATA_FETCH_FAILURE
        else
            v4.curveAnimComputedFrames = FetchCurveAnimComputedFrames.getData(v4.curveAnimations, v5)
                or u65.DATA_FETCH_FAILURE
        end
    end

    if v3[SharedDataMember.contentIds] then
        v4.contentIds = FetchContentIds.getData(v4)
    end

    if v3[SharedDataMember.hsrAssets] then
        v4.hsrAssets = FetchHSRAssets.getData(rootInstance, v4.consumerConfig)
            or u65.DATA_FETCH_FAILURE
    end

    if v3[SharedDataMember.curveAnimBoneData] then
        v1 = FetchCurveAnimBoneData.getData(v4[SharedDataMember.curveAnimations])
        v4[SharedDataMember.curveAnimBoneData] = v1
    end

    if getFFlagUGCValidateHeadAboveTorso() and v3[SharedDataMember.fullBodyPartsMetrics] then
        if v4.uploadCategory == ValidationEnums.UploadCategory.FULL_BODY
            and v4.renderMeshesData
            and v4.renderMeshesData ~= u65.DATA_FETCH_FAILURE then
            local success_2, err = pcall(FetchFullBodyPartsMetrics.getData, v4)

            if success_2 and err then
                v4.fullBodyPartsMetrics = err
                return
            end

            v4.fullBodyPartsMetrics = {}

            return
        end

        v4.fullBodyPartsMetrics = {}
    end
end

return u65