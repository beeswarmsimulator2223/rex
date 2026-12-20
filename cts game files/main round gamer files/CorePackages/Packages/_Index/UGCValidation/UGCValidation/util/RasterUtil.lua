-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.RasterUtil
-- Decompile time: 4.74 ms

local AssetService = game:GetService("AssetService")
local Parent = script.Parent.Parent

require(Parent.util.Types)

local tryYield = require(Parent.util.tryYield)
local v1 = {}

local function orthoProjectCoordinate(a1, a2, a3) -- Line: 29; types: a1: vector, a2: vector, a3: vector
    return Vector2.new(a1:Dot(a3), (a2:Dot(a3)))
end

local function shouldRenderTriangle(a1, a2) -- Line: 36; types: a1: vector, a2: vector
    return (a1:Dot(a2)) < 0
end

function v1.shouldRenderTriangle_UNIT_TEST(a1, a2) -- Line: 40; types: a1: vector, a2: vector
    return (a1:Dot(a2)) < 0
end

local function getScreenCoordinatesForTriangle(a1, a2, a3, a4, a5)
    -- Line: 44
    -- types: a1: table, a2: userdata, a3: table, a4: vector, a5: vector
    local v1 = a1[1]
    local v2 = a1[2]
    local v3 = a1[3]
    local v4 = CFrame.new(a4):Inverse() * v1
    local v5 = CFrame.new(a4):Inverse() * v2
    local v6 = CFrame.new(a4):Inverse() * v3
    local v7 = a5 / 2
    local v8 = (v4 + v7) / a5
    local v9 = (v5 + v7) / a5
    local v10 = (v6 + v7) / a5
    local axis1 = a3.axis1
    local axis2 = a3.axis2
    local v11 = Vector2.new(axis1:Dot(v8), (axis2:Dot(v8))) * (a2 - Vector2.new(1, 1))
    local axis1_2 = a3.axis1
    local axis2_2 = a3.axis2
    local v12 = Vector2.new(axis1_2:Dot(v9), (axis2_2:Dot(v9)))
        * (a2 - Vector2.new(1, 1))
    local axis1_3 = a3.axis1
    local axis2_3 = a3.axis2

    return v11, v12,
        Vector2.new(axis1_3:Dot(v10), (axis2_3:Dot(v10))) * (a2 - Vector2.new(1, 1))
end

function v1.rasterMesh(a1, a2, a3, a4, a5, a6)
    -- Line: 71
    -- upvalues: AssetService (val), getScreenCoordinatesForTriangle (val), tryYield (val)
    -- types: a1: table, a2: userdata, a3: table, a4: vector, a5: vector
    local v1, v2, v3
    local v4 = AssetService:CreateEditableImage({Size = a2})
    local v5 = nil
    local v6 = nil
    local v7 = a3

    for i, j in a1, v5, v6 do
        v1 = (j.normal:Dot(v7.normal)) < 0

        if v1 then
            v1, v2, v3 = getScreenCoordinatesForTriangle(j.orderedVerts, v4.Size, v7, v8, v9)
            v4:DrawTriangle(v1, v2, v3, Color3.new(1, 1, 1), 0)
            tryYield(v10)
        end
    end

    return v4
end

return v1