-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SkinColor.SkinColorSliderUtils
-- Decompile time: 5.84 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local DefaultBodyColorRanges = require(AvatarWorkshop.Constants.DefaultBodyColorRanges)
local u9 = {}
local u10 = nil

local function getDistanceAndScaleBetweenColors(a1, a2, a3)
    -- Line: 22
    -- types: a1: userdata, a2: userdata, a3: userdata
    local v1 = Vector3.new(a1.R, a1.G, a1.B)
    local v2 = Vector3.new(a2.R, a2.G, a2.B)
    local v3 = Vector3.new(a3.R, a3.G, a3.B)
    local v4 = v2 - v1
    local v5 = v3 - v1

    if (v5:Dot(v4)) <= 0 then
        return v5.Magnitude, 0
    end

    local v6 = v3 - v2

    if 0 <= (v6:Dot(v4)) then
        return v6.Magnitude, 1
    end

    return v4:Cross(v5).Magnitude / v4.Magnitude, (v4.Unit:Dot(v5)) / v4.Magnitude
end

local function getDistanceAndScaleForRange(a1, a2)
    -- Line: 50
    -- upvalues: getDistanceAndScaleBetweenColors (val)
    -- types: a1: table, a2: userdata
    local v1, v2
    local v3 = 10
    local v4 = 0
    local v5 = #a1 - 1
    local v6, v7 = a1, a2

    for i = 1, v5 do
        v1, v2 = getDistanceAndScaleBetweenColors(v6[i], v6[i + 1], v7)

        if v1 < v3 then
            v3 = v1
            v4 = (i - 1 + v2) / (#v6 - 1)
        end
    end

    return v3, v4
end

function u9.colorAt(a1, a2) -- Line: 65; types: a1: userdata, a2: number
    local v1, v2, v3
    local Keypoints = a1.Keypoints
    local v4 = math.clamp(a2, 0, 1)

    if v4 <= Keypoints[1].Time then
        return Keypoints[1].Value
    end

    if Keypoints[#Keypoints].Time <= v4 then
        return Keypoints[#Keypoints].Value
    end

    local v5 = #Keypoints - 1

    for i = 1, v5 do
        v1 = Keypoints[i]
        v2 = Keypoints[i + 1]

        if v1.Time <= v4 and v4 <= v2.Time then
            v3 = v2.Time - v1.Time
            return v1.Value:Lerp(v2.Value, if not (v3 > 0) then 0 else (v4 - v1.Time) / v3)
        end
    end

    return Keypoints[#Keypoints].Value
end

function u9.valueFromAbsoluteX(a1, a2) -- Line: 86; types: a1: number, a2: userdata
    local X = a2.AbsoluteSize.X

    if X <= 0 then
        return 0
    end

    return (math.clamp((a1 - a2.AbsolutePosition.X) / X, 0, 1))
end

function u9.convertDefaultBodyColorRanges(a1) -- Line: 94; types: a1: table
    local v1 = table.create(#a1)

    for i, j in a1 do
        table.insert(
            v1,
            {rangeId = j[1]:ToHex(), range = j}
        )
    end

    return v1
end

function u9.getDefaultRangeStructs() -- Line: 105; upvalues: u10 (ref), u9 (val), DefaultBodyColorRanges (val)
    if u10 ~= nil then
        return u10
    end

    local v1 = u9.convertDefaultBodyColorRanges(DefaultBodyColorRanges)
    u10 = v1

    return v1
end

function u9.getRangeById(a1, a2) -- Line: 115; types: a1: string, a2: table
    for i, j in a2 do
        if j.rangeId == a1 then
            return j.range
        end
    end

    return nil
end

function u9.rangeToColorSequence(a1) -- Line: 124; types: a1: table
    local v1

    if #a1 == 1 then
        return ColorSequence.new(a1[1])
    end

    local v2 = table.create(#a1)

    for i, j in a1 do
        v1 = (i - 1) / (#a1 - 1)
        v2[i] = (ColorSequenceKeypoint.new(v1, j))
    end

    return ColorSequence.new(v2)
end

function u9.getColorAtValueInRange(a1, a2) -- Line: 137; upvalues: u9 (val); types: a1: table, a2: number
    return u9.colorAt(u9.rangeToColorSequence(a1), a2)
end

function u9.getSwatchDisplayColorForRangeId(a1, a2) -- Line: 141; upvalues: u9 (val); types: a1: string, a2: table?
    local v1 = u9.getRangeById(a1, a2 or u9.getDefaultRangeStructs())

    if v1 == nil then
        return nil
    end

    return u9.getColorAtValueInRange(v1, 0.5)
end

function u9.getFallbackSkinColorSelection(a1) -- Line: 153; upvalues: u9 (val); types: a1: table?
    local v1 = (a1 or u9.getDefaultRangeStructs())[9]

    if v1 == nil then
        return nil, 0.5
    end

    return v1.rangeId, 0.5
end

function u9.findRangeAndSliderValueForColor3(a1, a2)
    -- Line: 162
    -- upvalues: getDistanceAndScaleForRange (val)
    -- types: a1: userdata, a2: table
    local v1, v2
    local v3 = 10
    local v4 = 0
    local rangeId = nil

    for i, j in a2 do
        v1, v2 = getDistanceAndScaleForRange(j.range, a1)

        if v1 < v3 then
            v3 = v1
            v4 = v2
            rangeId = j.rangeId
        end
    end

    return rangeId, v4
end

return u9