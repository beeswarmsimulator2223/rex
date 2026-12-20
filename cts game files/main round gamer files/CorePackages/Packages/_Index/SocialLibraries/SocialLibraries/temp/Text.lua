-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.temp.Text
-- Decompile time: 1.21 ms

local EngineFeature = game:GetEngineFeature("TextBoundsRoundUp")
local TextService = game:GetService("TextService")
local u10 = {}
u10._TEMP_PATCHED_PADDING = Vector2.new(0, 0)

if not EngineFeature then
    u10._TEMP_PATCHED_PADDING = Vector2.new(2, 2)
end

function u10.GetTextBounds(a1, a2, a3, a4) -- Line: 18; upvalues: TextService (val), u10 (val)
    return (TextService:GetTextSize(a1, a3, a2, a4)) + u10._TEMP_PATCHED_PADDING
end

function u10.GetTextWidth(a1, a2, a3) -- Line: 22; upvalues: u10 (val)
    return u10.GetTextBounds(a1, a2, a3, Vector2.new(10000, 10000)).X
end

function u10.GetTextHeight(a1, a2, a3, a4) -- Line: 26; upvalues: u10 (val)
    return u10.GetTextBounds(a1, a2, a3, Vector2.new(a4, 10000)).Y
end

return u10