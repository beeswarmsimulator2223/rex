-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.dataFetchModules.FetchFullBodyPartsMetrics
-- Decompile time: 2.12 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local ValidationEnums = require(Parent.validationSystem.ValidationEnums)
local BoundsCalculator = require(Parent.util.BoundsCalculator)

return {
    getData = function(a1) -- Line: 8; upvalues: ValidationEnums (val), BoundsCalculator (val)
        local v1, v2, v3
        local rootInstance = a1.rootInstance
        local renderMeshesData = a1.renderMeshesData

        if not renderMeshesData then
            return {}
        end

        local v4 = {}

        for i, j in rootInstance:GetChildren() do
            if j:IsA("MeshPart") then
                v4[j.Name] = j
            end
        end

        local v5 = {}

        for k, n in renderMeshesData do
            v1 = rootInstance:FindFirstChild(k, true)

            if v1 and n.editable then
                v5[v1] = {MeshId = {created = false, instance = n.editable}}
            end
        end

        v2, _, v3 = BoundsCalculator.calculateIndividualFullBodyPartsData(
            v4,
            {
                isServer = a1.consumerConfig.consumerEnv == ValidationEnums.ConsumerEnv.Backend,
                editableMeshes = v5,
            },
            nil,
            false
        )

        if not v2 then
            return {}
        end

        return v3
    end,
}