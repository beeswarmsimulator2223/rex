-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.AssetTraversalUtils
-- Decompile time: 6.70 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local calculateMinMax = require(Parent.util.calculateMinMax)
local getExpectedPartSize = require(Parent.util.getExpectedPartSize)
local ConstantsInterface = require(Parent.ConstantsInterface)
local getPartNamesInHierarchyOrder = require(Parent.util.getPartNamesInHierarchyOrder)
local R15plusUtils = require(Parent.util.R15plusUtils)
local getAttachmentCFrameInPartSpace = require(Parent.util.getAttachmentCFrameInPartSpace)
local u30 = {}

function u30.calculateBounds(a1, a2, a3, a4, a5)
    -- Line: 25
    -- upvalues: getExpectedPartSize (val), calculateMinMax (val), ConstantsInterface (val), R15plusUtils (val)
    -- upvalues: getAttachmentCFrameInPartSpace (val)
    -- types: a2: userdata, a3: userdata
    local v1, v2, v3, v4, v5, v6

    if not a5 then
        v5, v6 = calculateMinMax(a4.minMeshCorner, a4.maxMeshCorner, a3:PointToWorldSpace(-(a2.Size / 2)), a3:PointToWorldSpace(-(a2.Size / 2)))
        a4.minMeshCorner = v5
        a4.maxMeshCorner = v6
        v5, v6 = calculateMinMax(a4.minMeshCorner, a4.maxMeshCorner, a3:PointToWorldSpace(a2.Size / 2), a3:PointToWorldSpace(a2.Size / 2))
        a4.minMeshCorner = v5
        a4.maxMeshCorner = v6
    else
        local v7
        v5 = getExpectedPartSize(a2, a5)
        v6, v7 = calculateMinMax(a4.minMeshCorner, a4.maxMeshCorner, a3:PointToWorldSpace(-(v5 / 2)), a3:PointToWorldSpace(-(v5 / 2)))
        a4.minMeshCorner = v6
        a4.maxMeshCorner = v7
        v6, v7 = calculateMinMax(a4.minMeshCorner, a4.maxMeshCorner, a3:PointToWorldSpace(v5 / 2), a3:PointToWorldSpace(v5 / 2))
        a4.minMeshCorner = v6
        a4.maxMeshCorner = v7
    end

    local v8, v9 = a4, a2

    for i, j in ConstantsInterface.getAttachments(a1, a2.Name) do
        v3 = R15plusUtils.checkFlagEnabledForAllowHrd()
        v1 = v9:FindFirstChild(j, v3)

        assert(v1)

        if string.match(v1.Name, "RigAttachment$") ~= nil then
            v2 = v10 * getAttachmentCFrameInPartSpace(v1)
            v3, v4 = calculateMinMax(v8.minRigAttachment, v8.maxRigAttachment, v2.Position, v2.Position)
            v8.minRigAttachment = v3
            v8.maxRigAttachment = v4
        end
    end

    v5, v6 = calculateMinMax(v8.minOverall, v8.maxOverall, v8.minMeshCorner, v8.maxMeshCorner)
    v8.minOverall = v5
    v8.maxOverall = v6
    v5, v6 = calculateMinMax(v8.minOverall, v8.maxOverall, v8.minRigAttachment, v8.maxRigAttachment)
    v8.minOverall = v5
    v8.maxOverall = v6
end

function u30.traverseHierarchy(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 98
    -- upvalues: ConstantsInterface (val), R15plusUtils (val), getAttachmentCFrameInPartSpace (val), u30 (val)
    -- types: a2: userdata?, a4: string?, a5: userdata, a6: string
    local v1, v2
    assert(a1 ~= nil ~= ((a2 and a3) ~= nil))
    assert(if not a1 then a2:FindFirstChild(a6) else a1[a6])

    if not a4 then
        v2 = CFrame.new()
    else
        local v3
        assert(if not a1 then a2:FindFirstChild(a4) else a1[a4])

        local v4 = ConstantsInterface.getRigAttachmentToParent(a3, a6)
        local v5 = v3:FindFirstChild(v4, (R15plusUtils.checkFlagEnabledForAllowHrd()))

        assert(v5)

        local v6 = v1:FindFirstChild(v4, (R15plusUtils.checkFlagEnabledForAllowHrd()))
        assert(v6)

        v2 = a5 * getAttachmentCFrameInPartSpace(v5) * getAttachmentCFrameInPartSpace(v6):Inverse()
    end

    u30.calculateBounds(a3, v1, v2, a8, a9)

    if a7.children then
        for i, j in a7.children do
            u30.traverseHierarchy(a1, a2, a3, a6, v2, i, j, a8, a9)
        end
    end
end

local u33 = nil

local function initRigParentToChild() -- Line: 163; upvalues: u33 (ref), getPartNamesInHierarchyOrder (val)
    local v1, v2, v3

    if u33 then
        return
    end

    u33 = {}
    local v4 = {
        Enum.AssetType.LeftArm,
        Enum.AssetType.RightArm,
        Enum.AssetType.LeftLeg,
        Enum.AssetType.RightLeg,
    }
    local v5 = nil
    local v6 = nil

    for i, j in v4, v5, v6 do
        v1 = getPartNamesInHierarchyOrder(j)
        u33[j] = {}
        v2 = #v1 - 1

        for k = 1, v2 do
            v3 = u33[j]
            v3[v1[k]] = v1[k + 1]
        end
    end
end

function u30.getAssetRigChild(a1, a2)
    -- Line: 179
    -- upvalues: initRigParentToChild (val), u33 (ref)
    -- types: a2: string
    initRigParentToChild()
    return assert(u33[a1], "Invalid asset type")[a2]
end

u30.assetHierarchy = {
    [Enum.AssetType.DynamicHead] = {root = "Head"},
    [Enum.AssetType.Torso] = {root = "LowerTorso", children = {UpperTorso = {}}},
    [Enum.AssetType.LeftArm] = {root = "LeftUpperArm", children = {LeftLowerArm = {children = {LeftHand = {}}}}},
    [Enum.AssetType.RightArm] = {root = "RightUpperArm", children = {RightLowerArm = {children = {RightHand = {}}}}},
    [Enum.AssetType.LeftLeg] = {root = "LeftUpperLeg", children = {LeftLowerLeg = {children = {LeftFoot = {}}}}},
    [Enum.AssetType.RightLeg] = {root = "RightUpperLeg", children = {RightLowerLeg = {children = {RightFoot = {}}}}},
}

return u30