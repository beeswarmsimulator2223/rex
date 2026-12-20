-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.dataFetchModules.FetchCurveAnimations
-- Decompile time: 2.61 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local getAllInstancesIsA = require(Parent.util.getAllInstancesIsA)
local getFFlagUGCValidateCurveAnimSingleRoot = require(Parent.flags.getFFlagUGCValidateCurveAnimSingleRoot)

return {
    getData = function(a1, a2)
        -- Line: 24
        -- upvalues: getAllInstancesIsA (val), getFFlagUGCValidateCurveAnimSingleRoot (val)
        -- types: a1: userdata
        local err, success, v1
        local v2 = {}
        local v3 = {}
        local v4 = a2

        for i, j in getAllInstancesIsA(a1, "Animation") do
            local AnimationId = j.AnimationId

            if AnimationId ~= "" then
                v1 = v4 and v4.preloadedCurveAnimations[AnimationId]

                if not v1 then
                    success, err = pcall(function() -- Line: 44; upvalues: AnimationId (val)
                        return game:GetObjectsAllOrNone(AnimationId)
                    end)

                    if success and err ~= nil then
                        if not getFFlagUGCValidateCurveAnimSingleRoot() then
                            for k, n in err do
                                if n:IsA("CurveAnimation") then
                                    table.insert(v2, n)
                                    table.insert(v3, j)
                                end
                            end

                            continue
                        end

                        if #err == 1 and err[1]:IsA("CurveAnimation") then
                            table.insert(v2, err[1])
                            table.insert(v3, j)
                            continue
                        end

                        return nil
                    end

                    return nil
                else
                    table.insert(v2, v1)
                    table.insert(v3, j)
                end
            end
        end

        return v2, v3
    end,
}