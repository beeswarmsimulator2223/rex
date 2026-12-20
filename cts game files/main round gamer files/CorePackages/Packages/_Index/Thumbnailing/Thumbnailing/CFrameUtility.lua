-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.CFrameUtility
-- Decompile time: 0.68 ms

local u0 = {}

function u0.CalculateTargetCFrame(a1) -- Line: 9; types: a1: userdata
    local UpVector = if not (0.9 < (math.abs(a1.LookVector.Y))) then
        a1.LookVector
    else
        a1.UpVector
    return CFrame.lookAt(a1.Position, a1.Position + Vector3.new(UpVector.X, 0, UpVector.Z).Unit)
end

function u0.AdjustTargetCFrameWithExtents(a1, a2, a3) -- Line: 24; types: a1: userdata, a2: vector, a3: vector
    local v1 = (a2 + a3) / 2
    return a1 + (a1 - a1.Position) * v1
end

function u0.CalculateTargetCFrameWithExtents(a1, a2, a3)
    -- Line: 47
    -- upvalues: u0 (val)
    -- types: a1: userdata, a2: vector, a3: vector
    return u0.AdjustTargetCFrameWithExtents(u0.CalculateTargetCFrame(a1), a2, a3)
end

return u0