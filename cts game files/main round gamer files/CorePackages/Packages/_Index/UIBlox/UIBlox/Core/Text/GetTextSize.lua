-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Text.GetTextSize
-- Decompile time: 2.90 ms

local TextService = game:GetService("TextService")
local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local Logger = require(Parent.Logger)
local GetLegacyFont = require(script.Parent.GetLegacyFont)
local u26 = Vector2.new(2, 2)

return function(a1, a2, a3, a4, a5)
    -- Line: 22
    -- upvalues: GetLegacyFont (val), TextService (val), normalizeFontFace (val), u26 (val), Logger (val)
    -- types: a1: string, a2: number, a4: userdata, a5: boolean?
    local success, err, v1 = pcall(function()
        -- Line: 29
        -- upvalues: a5 (val), GetLegacyFont (upval), a3 (val), a4 (val), TextService (upval), a1 (val), a2 (val)
        -- upvalues: normalizeFontFace (upval)
        if a5 then
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
            GetTextBoundsParams.Font = normalizeFontFace(a3)
            GetTextBoundsParams.Size = a2
            GetTextBoundsParams.Text = a1
            GetTextBoundsParams.Width = a4.X
            GetTextBoundsParams.RichText = a5 or false

            return (TextService:GetTextBoundsAsync(GetTextBoundsParams)), false
        end

        local v1, v2 = GetLegacyFont(a3)

        if v1 == nil then
            return nil, v2
        end

        local v3 = v2 and v1 == Enum.Font.Cartoon
        local X = a4.X
        local v4 = false

        if X > 0 then
            v4 = X < (1 / 0)
        end

        if not v4 then
            X = (1 / 0)
        elseif v3 then
            X = X / 1.01
        end

        local v5 = Vector2.new(X, (1 / 0))

        return (TextService:GetTextSize(a1, a2, v1, v5)), v3
    end)

    if success and err then
        local v2 = Vector2.new(err.X, (math.min(err.Y, a4.Y)))

        if v1 then
            local v3 = math.ceil(v2.X * 1.01)

            if 0 < a4.X and a4.X < (1 / 0) then
                v3 = math.min(v3, a4.X)
            end

            v2 = Vector2.new(v3, v2.Y)
        end

        return v2 + u26
    end

    if success then
        Logger:warning("Font cannot be measured, falling back to frame size")
        return a4
    end

    Logger:warning((("Text measurement failed, falling back to frame size. Error: %*"):format(err)))

    return a4
end