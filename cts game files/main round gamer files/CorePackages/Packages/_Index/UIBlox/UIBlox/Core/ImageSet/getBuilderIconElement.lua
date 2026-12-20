-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.ImageSet.getBuilderIconElement
-- Decompile time: 9.65 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent.Parent
local Roact = require(Parent.Roact)

require(Parent.React)

local BuilderIcons = require(Parent.BuilderIcons)
local migrationSizeExceptions = require(Parent_2.migrationSizeExceptions)
local u17 = {ImageLabel = "TextLabel", ImageButton = "TextButton"}
local u18 = {}
u18["icons/common/goldrobux"] = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(0.97, 0.93, 0.72)),
    ColorSequenceKeypoint.new(0.6, Color3.new(0.67, 0.58, 0.36)),
    (ColorSequenceKeypoint.new(1, Color3.new(0.99, 0.88, 0.64))),
})
u18["icons/common/goldrobux_small"] = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(0.78, 0.71, 0.43)),
    ColorSequenceKeypoint.new(0.5, Color3.new(0.65, 0.55, 0.32)),
    (ColorSequenceKeypoint.new(1, Color3.new(0.83, 0.71, 0.44))),
})

local function v1(a1) -- Line: 28; types: a1: userdata
    local v1

    if not a1 then
        return true
    end

    if a1.X.Offset == 0 then
        v1 = false

        if a1.Y.Offset ~= 0 then
            v1 = a1.X.Scale ~= 0
        end
    else
        v1 = true

        if a1.Y.Scale == 0 then
            v1 = false

            if a1.Y.Offset ~= 0 then
                v1 = a1.X.Scale ~= 0
            end
        end
    end

    return v1
end

local function u74(a1) -- Line: 35; types: a1: userdata
    local v1

    if not a1 then
        v1 = true
    elseif a1.X.Offset == 0 then
        v1 = false

        if a1.Y.Offset ~= 0 then
            v1 = a1.X.Scale ~= 0
        end
    else
        v1 = true

        if a1.Y.Scale == 0 then
            v1 = false

            if a1.Y.Offset ~= 0 then
                v1 = a1.X.Scale ~= 0
            end
        end
    end

    if not v1 then
        if a1.X.Offset == a1.Y.Offset and a1.X.Scale == a1.Y.Scale then
            return a1
        end

        if a1.X.Offset ~= 0 then
            local v2 = math.min(a1.X.Offset, a1.Y.Offset)
            return (UDim2.fromOffset(v2, v2))
        end
    end

    return a1
end

local function u75(a1) -- Line: 48; types: a1: userdata
    local v1

    if not a1 then
        v1 = true
    elseif a1.X.Offset == 0 then
        v1 = false

        if a1.Y.Offset ~= 0 then
            v1 = a1.X.Scale ~= 0
        end
    else
        v1 = true

        if a1.Y.Scale == 0 then
            v1 = false

            if a1.Y.Offset ~= 0 then
                v1 = a1.X.Scale ~= 0
            end
        end
    end

    if not v1 and a1.X.Offset == 0 then
        v1 = true
    end

    return v1
end

local function v2(a1, a2, a3, a4, a5)
    -- Line: 58
    -- upvalues: migrationSizeExceptions (val)
    -- types: a1: userdata, a2: boolean, a5: number
    local Offset = a1.Y.Offset

    if Offset ~= 0 and not a2 and not migrationSizeExceptions[a4.name] then
        local Size_100 = a3.Size.Size_100
        local Size_600 = a3.Size.Size_600
        local v1 = a5 * 38

        if Size_600 <= Offset and Offset <= v1 then
            return Size_600
        end

        Offset = math.round(Offset / Size_100) * Size_100
    end

    return Offset
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 74
    -- upvalues: u74 (val), u75 (val), migrationSizeExceptions (val), BuilderIcons (val), u17 (val), Roact (val)
    -- upvalues: u18 (val)
    -- types: a2: string, a4: string, a6: number, a7: number?
    local v1
    local v2 = false

    if a1.ImageRectOffset == nil then
        v2 = a1.ImageRectSize == nil
    end

    assert(v2, "ImageRect props not supported for migration icons")

    v2 = false

    if a1.SliceCenter == nil then
        v2 = a1.SliceScale == nil
    end

    assert(v2, "Image slices not supported for migration icons")

    local v3 = table.clone(a1)

    if typeof(v3.Size) ~= "table" then
        local Size_3 = v3.Size
        v3.Size = u74(Size_3)

        if not Size_3 then
            v1 = true
        elseif Size_3.X.Offset == 0 then
            v1 = false

            if Size_3.Y.Offset ~= 0 then
                v1 = Size_3.X.Scale ~= 0
            end
        else
            v1 = true

            if Size_3.Y.Scale == 0 then
                v1 = false

                if Size_3.Y.Offset ~= 0 then
                    v1 = Size_3.X.Scale ~= 0
                end
            end
        end

        if not v1 and Size_3.X.Offset == 0 then
            v1 = true
        end

        v3.TextScaled = v1
        local Offset = Size_3.Y.Offset

        if Offset ~= 0 and not v1 and not migrationSizeExceptions[a3.name] then
            local Size_100 = a5.Size.Size_100
            local Size_600 = a5.Size.Size_600
            local v4 = (a7 or 1) * 38
            Offset = if not (Size_600 <= Offset) or not (Offset <= v4) then
                math.round(Offset / Size_100) * Size_100
            else
                Size_600
        end

        v3.TextSize = Offset
    else
        local Size_2 = v3.Size
        v3.Size = Size_2:map(u74)
        v3.TextScaled = Size_2:map(u75)
        v3.TextSize = Size_2:map(function(a1)
            -- Line: 97
            -- upvalues: a5 (val), a3 (val), a7 (val), migrationSizeExceptions (upval)
            local v1

            if not a1 then
                v1 = true
            elseif a1.X.Offset == 0 then
                v1 = false

                if a1.Y.Offset ~= 0 then
                    v1 = a1.X.Scale ~= 0
                end
            else
                v1 = true

                if a1.Y.Scale == 0 then
                    v1 = false

                    if a1.Y.Offset ~= 0 then
                        v1 = a1.X.Scale ~= 0
                    end
                end
            end

            if not v1 and a1.X.Offset == 0 then
                v1 = true
            end

            local v2 = a7 or 1
            local Offset = a1.Y.Offset

            if Offset ~= 0 and not v1 and not migrationSizeExceptions[a3.name] then
                local Size_100 = a5.Size.Size_100
                local Size_600 = a5.Size.Size_600
                local v3 = v2 * 38

                if Size_600 <= Offset and Offset <= v3 then
                    return Size_600
                end

                Offset = math.round(Offset / Size_100) * Size_100
            end

            return Offset
        end)
    end

    v3.Text = a3.name
    v3.FontFace = BuilderIcons.Font[a3.variant]
    local ImageColor3 = v3.ImageColor3 or a5.Color.Content.Emphasis.Color3
    v3.TextColor3 = ImageColor3
    local ImageTransparency = v3.ImageTransparency
        or a5.Color.Content.Emphasis.Transparency
    v3.TextTransparency = ImageTransparency
    v3.ImageColor3 = nil
    v3.ImageTransparency = nil
    v3.ResampleMode = nil
    v3.ScaleType = nil
    v3.TileSize = nil
    v3.Image = nil
    v2 = u17[a2]

    if v2 == nil then
        error("Unsupported inner component for image set icon migration: " .. a2)
    end

    v1 = nil

    if a6 > 0 then
        if v1 == nil then
            v1 = {}
        end

        v1.UITextSizeConstraint = Roact.createElement(
            "UITextSizeConstraint",
            {MaxTextSize = v3.TextSize}
        )
    end

    local v5 = u18[a4]

    if v5 then
        if v1 == nil then
            v1 = {}
        end

        v3.TextColor3 = Color3.new(1, 1, 1)
        v1.UIGradient = Roact.createElement(
            "UIGradient",
            {Rotation = 90, Color = v5}
        )
    end

    if v1 == nil then
        return Roact.createElement(v2, v3)
    end

    v1.Children = Roact.createFragment(a1[Roact.Children])

    return Roact.createElement(v2, v3, v1)
end