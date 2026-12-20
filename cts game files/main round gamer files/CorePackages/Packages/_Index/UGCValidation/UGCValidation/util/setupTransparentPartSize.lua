-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.setupTransparentPartSize
-- Decompile time: 3.81 ms

local Parent = script.Parent.Parent
require(Parent.util.Types)

local AssetTraversalUtils = require(Parent.util.AssetTraversalUtils)
local ConstantsInterface = require(Parent.ConstantsInterface)
local R15plusUtils = require(Parent.util.R15plusUtils)
local getAttachmentCFrameInPartSpace = require(Parent.util.getAttachmentCFrameInPartSpace)

return function(a1, a2, a3, a4, a5)
    -- Line: 15
    -- upvalues: AssetTraversalUtils (val), ConstantsInterface (val), R15plusUtils (val)
    -- upvalues: getAttachmentCFrameInPartSpace (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    local moveParts
    local v1 = {}

    if Enum.AssetType.DynamicHead == a4 then
        AssetTraversalUtils.calculateBounds(a4, a3, CFrame.new(), v1, a5)

        a1.CFrame = CFrame.new()
        a2.CFrame = CFrame.new()
        a1.Size = a2.Size

        return true
    end

    local v2 = AssetTraversalUtils.assetHierarchy[a4]
    AssetTraversalUtils.traverseHierarchy(nil, a3, a4, nil, CFrame.new(), v2.root, v2, v1, a5)

    function moveParts(a1, a2, a3, a4_2, a5)
        -- Line: 48
        -- upvalues: ConstantsInterface (upval), a4 (val), R15plusUtils (upval), getAttachmentCFrameInPartSpace (upval)
        -- upvalues: moveParts (val)
        -- types: a1: userdata?, a2: string?, a3: userdata, a4_2: string
        local v1 = a1:FindFirstChild(a4_2)
        local v2 = a3

        if a2 then
            local v3 = a1:FindFirstChild(a2)
            local v4 = ConstantsInterface.getRigAttachmentToParent(a4, a4_2)
            local v5 = v3:FindFirstChild(v4, (R15plusUtils.checkFlagEnabledForAllowHrd()))
            local v6 = v1:FindFirstChild(v4, (R15plusUtils.checkFlagEnabledForAllowHrd()))
            v2 = v2 * getAttachmentCFrameInPartSpace(v5)
                * getAttachmentCFrameInPartSpace(v6):Inverse()
        end

        v1.CFrame = v2

        if a5.children then
            for i, j in a5.children do
                moveParts(a1, a4_2, v2, i, j)
            end
        end
    end

    local v3 = CFrame.new()
    local root = v2.root
    local v4 = a2:FindFirstChild(root)
    local v5 = v3
    v4.CFrame = v5

    if v2.children then
        for i, j in v2.children do
            moveParts(a2, root, v5, i, j)
        end
    end

    Vector3.new()
    Vector3.new()

    local maxOverall = if not v1.maxOverall then Vector3.new() else v1.maxOverall
    local minOverall = if not v1.minOverall then Vector3.new() else v1.minOverall

    if v1.minOverall ~= nil and v1.maxOverall ~= nil then
        a1.Size = Vector3.new(maxOverall.X - minOverall.X, maxOverall.Y - minOverall.Y, maxOverall.Z - minOverall.Z)
        a1.Position = Vector3.new(minOverall.X + a1.Size.X / 2, minOverall.Y + a1.Size.Y / 2, minOverall.Z + a1.Size.Z / 2)

        return true
    end

    return false
end