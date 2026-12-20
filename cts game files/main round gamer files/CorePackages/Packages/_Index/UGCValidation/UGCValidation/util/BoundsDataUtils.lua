-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.BoundsDataUtils
-- Decompile time: 2.08 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local calculateMinMax = require(Parent.util.calculateMinMax)
local u11 = {}

function u11.combineBounds(a1, a2) -- Line: 23; upvalues: calculateMinMax (val), u11 (val)
    local v1 = {}
    local v2, v3 = calculateMinMax(a1.minMeshCorner, a1.maxMeshCorner, a2.minMeshCorner, a2.maxMeshCorner)
    v1.minMeshCorner = v2
    v1.maxMeshCorner = v3
    v2, v3 = calculateMinMax(a1.minRigAttachment, a1.maxRigAttachment, a2.minRigAttachment, a2.maxRigAttachment)
    v1.minRigAttachment = v2
    v1.maxRigAttachment = v3

    u11.setOverallBounds(v1)

    return v1
end

function u11.expandMeshBounds(a1, a2) -- Line: 36; upvalues: calculateMinMax (val); types: a2: vector
    local v1, v2 = calculateMinMax(a1.minMeshCorner, a1.maxMeshCorner, a2, a2)
    a1.minMeshCorner = v1
    a1.maxMeshCorner = v2
end

function u11.expandRigAttachmentBounds(a1, a2) -- Line: 41; upvalues: calculateMinMax (val); types: a2: vector
    local v1, v2 = calculateMinMax(a1.minRigAttachment, a1.maxRigAttachment, a2, a2)
    a1.minRigAttachment = v1
    a1.maxRigAttachment = v2
end

function u11.setOverallBounds(a1) -- Line: 46; upvalues: calculateMinMax (val)
    local v1, v2 = calculateMinMax(a1.minMeshCorner, a1.maxMeshCorner, a1.minRigAttachment, a1.maxRigAttachment)
    a1.minOverall = v1
    a1.maxOverall = v2
end

function u11.calculateBoundsCenters(a1) -- Line: 52
    local v1 = if not a1.minMeshCorner then
        nil
    else
        if not a1.maxMeshCorner then nil else (a1.minMeshCorner + a1.maxMeshCorner) / 2
    local v2 = if not a1.minRigAttachment then
        nil
    else
        if not a1.maxRigAttachment then
            nil
        else
            (a1.minRigAttachment + a1.maxRigAttachment) / 2

    if a1.minOverall and a1.maxOverall then
        return v1, v2, (a1.minOverall + a1.maxOverall) / 2
    end

    return v1, v2, nil
end

function u11.calculateBoundsDimensions(a1) -- Line: 66
    local v1 = if not a1.minMeshCorner then
        nil
    else
        if not a1.maxMeshCorner then nil else a1.maxMeshCorner - a1.minMeshCorner
    local v2 = if not a1.minRigAttachment then
        nil
    else
        if not a1.maxRigAttachment then nil else a1.maxRigAttachment - a1.minRigAttachment

    if a1.minOverall and a1.maxOverall then
        return v1, v2, a1.maxOverall - a1.minOverall
    end

    return v1, v2, nil
end

return u11