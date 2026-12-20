-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.ClientChat.CurveUtil
-- Decompile time: 2.72 ms

local u0 = {}

function u0.Expt(a1, a2, a3, a4, a5) -- Line: 5; upvalues: u0 (val)
    if (math.abs(a3 - a2)) < 0.01 then
        return a3
    end

    local v1 = u0:Expty(a2, a3, a4, a5)

    return a2 + (a3 - a2) * v1
end

function u0.Expty(a1, a2, a3, a4, a5) -- Line: 17
    return 1 - math.exp(- -(math.log(1 - a4)) * a5)
end

function u0.Sign(a1, a2) -- Line: 24
    if a2 > 0 then
        return 1
    end

    if a2 < 0 then
        return -1
    end

    return 0
end

function u0.BezierValForT(a1, a2, a3, a4, a5, a6) -- Line: 34
    local v1 = (1 - a6) * (1 - a6) * (1 - a6)
    local v2 = 3 * a6 * (1 - a6) * (1 - a6)
    local v3 = 3 * a6 * a6 * (1 - a6)
    local v4 = a6 * a6 * a6

    return v1 * a2 + v2 * a3 + v3 * a4 + v4 * a5
end

u0._BezierPt2ForT = {x = 0, y = 0}

function u0.BezierPt2ForT(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10) -- Line: 43; upvalues: u0 (val)
    u0._BezierPt2ForT.x = u0:BezierValForT(a2, a4, a6, a8, a10)
    u0._BezierPt2ForT.y = u0:BezierValForT(a3, a5, a7, a9, a10)

    return u0._BezierPt2ForT
end

function u0.YForPointOf2PtLine(a1, a2, a3, a4) -- Line: 55
    local v1 = (a2.y - a3.y) / (a2.x - a3.x)
    local v2 = a2.y - v1 * a2.x

    return v1 * a4 + v2
end

function u0.DeltaTimeToTimescale(a1, a2) -- Line: 63
    return a2 / 0.016666666666666666
end

function u0.SecondsToTick(a1, a2) -- Line: 67
    return 0.016666666666666666 / a2
end

function u0.ExptValueInSeconds(a1, a2, a3, a4) -- Line: 71
    return 1 - math.pow(a2 / a3, 1 / (60 * a4))
end

function u0.NormalizedDefaultExptValueInSeconds(a1, a2) -- Line: 75
    return a1:ExptValueInSeconds(0.01, 1, a2)
end

return u0