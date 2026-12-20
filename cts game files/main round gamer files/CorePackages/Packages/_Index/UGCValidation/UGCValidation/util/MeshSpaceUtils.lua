-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.MeshSpaceUtils
-- Decompile time: 3.70 ms

local Parent = script.Parent.Parent
local BoundsDataUtils = require(Parent.util.BoundsDataUtils)
local getAttachmentCFrameInPartSpace = require(Parent.util.getAttachmentCFrameInPartSpace)
local v1 = {}

local function toWorldSpace(a1, a2) -- Line: 18; types: a1: vector, a2: vector
    return a1 * (a2 / 2)
end

local function calculateLocalSpaceTransform(a1, a2) -- Line: 24; types: a1: userdata, a2: userdata
    local v1 = (a1.Rotation:Inverse()) * a2.Rotation
    return CFrame.new((a1.Rotation:Inverse()) * (a2.Position - a1.Position)) * v1
end

function v1.clampAttachmentToBounds(a1, a2, a3, a4)
    -- Line: 32
    -- upvalues: getAttachmentCFrameInPartSpace (val), BoundsDataUtils (val)
    -- types: a1: userdata, a4: number?
    local min_4, v1, v2, v3, v4
    local v5 = a4 or 0.001
    local v6 = a2.cframe * getAttachmentCFrameInPartSpace(a1)
    local v7 = BoundsDataUtils.calculateBoundsCenters(a2.boundsData)
    local v8 = BoundsDataUtils.calculateBoundsDimensions(a2.boundsData)

    assert(v7, "meshCenterPos is nil")
    assert(v8, "meshDimensions is nil")

    local v9 = v6.Position - v7
    local v10 = a3.min * (v8 / 2)
    local v11 = a3.max * (v8 / 2)
    local v12 = {}

    for i, j in {"X", "Y", "Z"} do
        v12[j] = {}
        v1 = v12[j]
        v2 = v12[j]
        v3 = v10[j] + v5
        v4 = v11[j] - v5
        v1.min = v3
        v2.max = v4
        min_4 = v12[j].min

        if v12[j].max < min_4 then
            v1 = (v10[j] + v11[j]) * 0.5
            v2 = v12[j]
            v3 = v12[j]
            v2.min = v1
            v3.max = v1
        end
    end

    local v13 = v6.Rotation
        + (v7
            + (Vector3.new(math.clamp(v9.X, v12.X.min, v12.X.max), math.clamp(v9.Y, v12.Y.min, v12.Y.max), (math.clamp(v9.Z, v12.Z.min, v12.Z.max)))))
    local cframe = a2.cframe
    v1 = (cframe.Rotation:Inverse()) * v13.Rotation

    return CFrame.new((cframe.Rotation:Inverse()) * (v13.Position - cframe.Position))
        * v1
end

return v1