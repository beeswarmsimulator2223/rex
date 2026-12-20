-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.dataFetchModules.FetchCurveAnimBoneData
-- Decompile time: 1.23 ms

local Parent_3 = script.Parent.Parent.Parent
local CurveAnimBoneHierarchyUtils = require(Parent_3.util.CurveAnimBoneHierarchyUtils)

return {
    getData = function(a1) -- Line: 6; upvalues: CurveAnimBoneHierarchyUtils (val); types: a1: table?
        if not a1 then
            return nil
        end

        if typeof(a1) == "table" and #a1 ~= 0 then
            local v1 = false
            local v2 = nil
            local v3 = nil

            for i, j in a1, v2, v3 do
                for k, n in j:GetDescendants() do
                    if n:IsA("Folder") and CurveAnimBoneHierarchyUtils.isBoneFolderName(n.Name) then
                        v1 = true
                        break
                    end
                end

                if v1 then
                    break
                end
            end

            if not v1 then
                return nil
            end

            return {hasBones = true}
        end

        return nil
    end,
}