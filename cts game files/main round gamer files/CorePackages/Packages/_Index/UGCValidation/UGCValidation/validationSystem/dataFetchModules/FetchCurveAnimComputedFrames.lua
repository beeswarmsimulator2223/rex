-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.validationSystem.dataFetchModules.FetchCurveAnimComputedFrames
-- Decompile time: 1.72 ms

local Parent = script.Parent.Parent.Parent
require(Parent.util.Types)

local CurveAnimationFrameCalculator = require(Parent.util.CurveAnimationFrameCalculator)
local getFFlagUGCValidateRunValidationsOnSecondaryCurveAnimations = require(Parent.flags.getFFlagUGCValidateRunValidationsOnSecondaryCurveAnimations)

return {
    getData = function(a1, a2)
        -- Line: 16
        -- upvalues: getFFlagUGCValidateRunValidationsOnSecondaryCurveAnimations (val)
        -- upvalues: CurveAnimationFrameCalculator (val)
        -- types: a2: table?
        local err, success, v1, v2, v3

        if #a1 == 0 then
            return nil
        end

        local v4 = {}
        local v5 = getFFlagUGCValidateRunValidationsOnSecondaryCurveAnimations()
        local v6 = if not v5 then 1 else #a1
        local v7, v8 = a1, a2

        for i = 1, v6 do
            local u17 = v7[i]
            success, err, v1, v2, v3 = pcall(function()
                -- Line: 29
                -- upvalues: CurveAnimationFrameCalculator (upval), u17 (val)
                return CurveAnimationFrameCalculator.calculateAnimFramesAtOrigin(u17)
            end)

            if not success then
                return nil
            end

            table.insert(
                v4,
                {
                    animation = if not v5 then nil else if not v8 then nil else v8[i],
                    animFrames = err,
                    animLength = v1,
                    positionMagnitudeFrames = v2,
                    tracks = v3,
                }
            )
        end

        return v4
    end,
}