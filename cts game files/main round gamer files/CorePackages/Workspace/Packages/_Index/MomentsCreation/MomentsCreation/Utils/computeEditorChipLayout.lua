-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.computeEditorChipLayout
-- Decompile time: 6.11 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local TextService = game:GetService("TextService")
local Constants = require(MomentsCreation.Constants)
local fitTextOverlayFontSize = require(MomentsCreation.Utils.fitTextOverlayFontSize)
local FFlagMomentsTextOverlayNativeTextFit = require(MomentsCreation.Flags.FFlagMomentsTextOverlayNativeTextFit)

local function measureNativeTextGrowth(a1, a2)
    -- Line: 34
    -- upvalues: Constants (val), TextService (val)
    -- types: a1: string
    local X, v1
    local DefaultFontSize = Constants.TextOverlay.DefaultFontSize
    local v2 = string.gsub(a1, "\n", "")

    if v2 == "" or utf8.len(v2) == nil then
        v2 = "abcdefghijklmnopqrstuvwxyz"
    end

    local v3 = Vector2.new(1000000, 1000000)
    local v4 = {}
    local v5 = 0
    local v6 = 0
    local v7 = 0

    for i, j in utf8.codes(v2) do
        v1 = utf8.char(j)
        X = v4[v1]

        if X == nil then
            X = TextService:GetTextSize(v1, DefaultFontSize, a2, v3).X
            v4[v1] = X
        end

        if not (X > 0) then
            v7 = v7 + 1
        else
            if v6 > 0 then
                v5 = math.max(v5, v7 / v6)
            end

            v6 = X
            v7 = 1
        end
    end

    if v6 > 0 then
        v5 = math.max(v5, v7 / v6)
    end

    local Y = TextService:GetTextSize("A", DefaultFontSize, a2, v3).Y

    if not (v5 <= 0) and not (Y <= 0) then
        return 1 + 0.009 * DefaultFontSize * v5, 1 + 0.1 * DefaultFontSize / Y
    end

    return 1, 1
end

return function(a1)
    -- Line: 113
    -- upvalues: Constants (val), FFlagMomentsTextOverlayNativeTextFit (val), measureNativeTextGrowth (val)
    -- upvalues: fitTextOverlayFontSize (val), TextService (val)
    -- types: a1: table
    local v1, v2
    local v3 = math.min(a1.itemWidth / 2, a1.maxChipWidth - a1.chipPadding * 2)
    local MinFontSize = Constants.TextOverlay.MinFontSize
    local keyboardTop = a1.keyboardTop or a1.viewportHeight - a1.keyboardHeight
    local v4 = FFlagMomentsTextOverlayNativeTextFit and a1.nativeTextFit == true
    local v5 = 1
    local v6 = 1
    local v7 = v3

    if v4 then
        v1, v2 = measureNativeTextGrowth(a1.text, a1.font)
        v6 = v2
        v7 = math.floor(v3 / v1)
    end

    v1 = math.max(MinFontSize, keyboardTop - a1.keyboardGap - a1.topMargin - a1.chipPadding * 2)
    v2 = fitTextOverlayFontSize(a1.text, a1.font, Constants.TextOverlay.DefaultFontSize, v7, if not v4 then v1 else math.max(MinFontSize, v1 / v6), MinFontSize)
    local TextSize = TextService:GetTextSize(a1.text, v2, a1.font, (Vector2.new(v7, a1.viewportHeight)))
    local Y_2 = if not v4 then TextSize.Y else math.ceil(TextSize.Y * v6)
    local v8 = v3

    if a1.growWidthWithText
        and (TextService:GetTextSize(a1.text, v2, a1.font, (Vector2.new(v7, 1000000)))).Y
            <= TextService:GetTextSize(a1.text, v2, a1.font, (Vector2.new(1000000, 1000000))).Y then
        local v9 = (math.ceil((TextService:GetTextSize(" ", v2, a1.font, (Vector2.new(1000000, 1000000)))).X))
            + math.ceil(v2 * (a1.overhangFraction or 0))

        if v4 then
            v9 = (math.ceil((math.max((TextService:GetTextSize("W", v2, a1.font, (Vector2.new(1000000, 1000000)))).X, (TextService:GetTextSize("😀", v2, a1.font, (Vector2.new(1000000, 1000000)))).X)) * 2 * v5))
                + math.ceil(v2 * (a1.overhangFraction or 0))
        end

        v8 = math.clamp(math.ceil(TextSize.X * v5) + v9, math.min(v2, v3), v3)
    end

    local v10 = keyboardTop - a1.layerTopY - a1.keyboardGap
    local v11 = Y_2 + a1.chipPadding * 2

    return {
        fontSize = v2,
        size = UDim2.fromOffset(v8, Y_2),
        position = UDim2.new(0.5, 0, 0, v10 - v11 / 2),
    }
end