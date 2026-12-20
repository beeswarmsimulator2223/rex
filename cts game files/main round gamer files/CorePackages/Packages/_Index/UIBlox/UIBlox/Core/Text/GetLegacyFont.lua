-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Text.GetLegacyFont
-- Decompile time: 3.69 ms

local Family_2, Value, Value_2, err, success
local Parent_3 = script.Parent.Parent.Parent
local Constants = require(Parent_3.App.Style.Constants)
local u9 = {}
local Family = Font.fromEnum(Enum.Font.Cartoon).Family
local ComicNeueFontFamily = Constants.ComicNeueFontFamily

local function getFaceKey(a1) -- Line: 8; types: a1: userdata
    return (("%*|%*|%*"):format(a1.Family, a1.Weight.Value, a1.Style.Value))
end

for i, j in Enum.Font:GetEnumItems() do
    if j ~= Enum.Font.Unknown then
        success, err = pcall(Font.fromEnum, j)

        if success then
            Family_2 = err.Family
            Value = err.Weight.Value
            Value_2 = err.Style.Value
            u9[("%*|%*|%*"):format(Family_2, Value, Value_2)] = j
        end
    end
end

local function getBuilderSansFallback(a1) -- Line: 21
    if Enum.FontWeight.ExtraBold.Value <= a1.Value then
        return Enum.Font.BuilderSansExtraBold
    end

    if Enum.FontWeight.SemiBold.Value <= a1.Value then
        return Enum.Font.BuilderSansBold
    end

    if Enum.FontWeight.Medium.Value <= a1.Value then
        return Enum.Font.BuilderSansMedium
    end

    return Enum.Font.BuilderSans
end

local function getComicNeueFallback(a1)
    -- Line: 32
    -- upvalues: ComicNeueFontFamily (val), Family (val)
    -- types: a1: userdata
    if a1.Family ~= ComicNeueFontFamily and a1.Family ~= Family then
        return nil
    end

    return Enum.Font.Cartoon
end

return function(a1)
    -- Line: 42
    -- upvalues: u9 (val), ComicNeueFontFamily (val), Family (val), getBuilderSansFallback (val)
    if typeof(a1) == "EnumItem" then
        if a1 == Enum.Font.Unknown then
            return nil, false
        end

        return a1, false
    end

    local v1 = u9[("%*|%*|%*"):format(a1.Family, a1.Weight.Value, a1.Style.Value)]

    if v1 then
        return v1, false
    end

    local Cartoon = if a1.Family == ComicNeueFontFamily then
        Enum.Font.Cartoon
    else
        if a1.Family ~= Family then nil else Enum.Font.Cartoon

    if Cartoon then
        return Cartoon, true
    end

    return (getBuilderSansFallback(a1.Weight)), true
end