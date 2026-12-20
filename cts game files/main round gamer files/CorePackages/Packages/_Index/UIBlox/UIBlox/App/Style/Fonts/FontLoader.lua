-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Style.Fonts.FontLoader
-- Decompile time: 2.67 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent.Parent.Parent
local Cryo = require(Parent_2.Cryo)
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local Constants = require(Parent.Constants)

require(Parent.StyleTypes)

local function getOverrideFontFace(a1, a2) -- Line: 17; upvalues: Constants (val); types: a2: userdata
    if typeof(a1) == "Font" then
        return a1
    end

    if a1 == Enum.Font.Cartoon then
        return Font.new(Constants.ComicNeueFontFamily, a2.Weight, a2.Style)
    end

    return Font.fromEnum(a1)
end

local u22 = {}
u22.__index = u22

function u22.new(a1) -- Line: 30; upvalues: u22 (val)
    local v1 = {_tokens = a1}
    setmetatable(v1, u22)

    return v1
end

function u22.loadFont(a1, a2) -- Line: 38; upvalues: normalizeFontFace (val), Constants (val), Cryo (val)
    local _tokens = a1._tokens
    local v1 = {
        BaseSize = 20.16,
        HeadingLarge = {
            Font = Enum.Font.BuilderSansBold,
            FontFace = normalizeFontFace(_tokens.Typography.HeadingLarge.Font),
            RelativeSize = _tokens.Size.Size_700 / 16,
            RelativeMinSize = _tokens.Size.Size_600 / 16,
        },
    }
    v1.HeadingSmall = {
        Font = Enum.Font.BuilderSansBold,
        FontFace = normalizeFontFace(_tokens.Typography.HeadingSmall.Font),
        RelativeSize = _tokens.Size.Size_500 / 16,
        RelativeMinSize = _tokens.Size.Size_400 / 16,
    }
    v1.TitleLarge = {
        Font = Enum.Font.BuilderSansBold,
        FontFace = normalizeFontFace(_tokens.Typography.TitleLarge.Font),
        RelativeSize = _tokens.Size.Size_400 / 16,
        RelativeMinSize = _tokens.Size.Size_300 / 16,
    }
    v1.BodyLarge = {
        Font = Enum.Font.BuilderSans,
        FontFace = normalizeFontFace(_tokens.Typography.BodyLarge.Font),
        RelativeSize = _tokens.Size.Size_400 / 16,
        RelativeMinSize = _tokens.Size.Size_300 / 16,
    }
    v1.CaptionLarge = {
        Font = Enum.Font.BuilderSansMedium,
        FontFace = normalizeFontFace(_tokens.Typography.CaptionLarge.Font),
        RelativeSize = _tokens.Size.Size_300 / 16,
        RelativeMinSize = _tokens.Size.Size_200 / 16,
    }
    v1.BodySmall = {
        Font = Enum.Font.BuilderSans,
        FontFace = normalizeFontFace(_tokens.Typography.BodySmall.Font),
        RelativeSize = _tokens.Size.Size_300 / 16,
        RelativeMinSize = _tokens.Size.Size_200 / 16,
    }
    v1.CaptionSmall = {
        Font = Enum.Font.BuilderSansMedium,
        FontFace = normalizeFontFace(_tokens.Typography.CaptionSmall.Font),
        RelativeSize = _tokens.Size.Size_250 / 16,
        RelativeMinSize = _tokens.Size.Size_200 / 16,
    }

    if a2 ~= nil then
        local FontFace, v2
        local v3 = nil
        local v4 = nil
        local v5 = a2

        for i, j in v1, v3, v4 do
            if type(j) == "table" and j.Font ~= nil then
                j.Font = v5
                FontFace = j.FontFace
                v2 = if typeof(v5) ~= "Font" then
                    if v5 ~= Enum.Font.Cartoon then
                        Font.fromEnum(v5)
                    else
                        Font.new(Constants.ComicNeueFontFamily, FontFace.Weight, FontFace.Style)
                else
                    v5
                j.FontFace = v2
            end
        end
    end

    return Cryo.Dictionary.join(a1:mapLegacyFont(v1, 16), v1)
end

function u22.mapLegacyFont(a1, a2, a3) -- Line: 109
    return {
        Title = a2.HeadingLarge,
        Header1 = a2.HeadingSmall,
        Header2 = a2.TitleLarge,
        SubHeader1 = a2.TitleLarge,
        Body = a2.BodyLarge,
        CaptionHeader = a2.CaptionLarge,
        CaptionSubHeader = a2.CaptionLarge,
        CaptionBody = a2.BodySmall,
        Footer = a2.CaptionSmall,
    }
end

return u22