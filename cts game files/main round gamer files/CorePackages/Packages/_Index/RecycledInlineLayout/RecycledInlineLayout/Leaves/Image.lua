-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Leaves.Image
-- Decompile time: 4.58 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local React = require(Parent.React)
local Toolkit = require(RecycledInlineLayout.Toolkit)

local function withDefault(a1, a2) -- Line: 13
    return a1:map(function(a1) -- Line: 14; upvalues: a2 (val)
        if a1 ~= nil then
            return a1
        end

        return a2
    end)
end

local v1, v2 = Toolkit.defineLeaf({
    name = "Image",
    view = React.memo(function(a1) -- Line: 19; upvalues: React (val), Toolkit (val)
        local v1 = React.useRef(nil)
        Toolkit.Utils.useTestId(
            a1.testId,
            {v1}
        )

        local createElement = React.createElement
        local v2 = {
            BorderSizePixel = 0,
            ref = v1,
            Size = UDim2.fromScale(1, 1),
            Image = a1.Image,
        }
        local ImageColor3 = a1.ImageColor3
        local u26 = Color3.new(1, 1, 1)
        v2.ImageColor3 = ImageColor3:map(function(a1) -- Line: 14; upvalues: u26 (val)
            if a1 ~= nil then
                return a1
            end

            return u26
        end)
        local ImageTransparency = a1.ImageTransparency
        local u33 = 0
        v2.ImageTransparency = ImageTransparency:map(function(a1) -- Line: 14; upvalues: u33 (val)
            if a1 ~= nil then
                return a1
            end

            return u33
        end)
        local BackgroundColor3 = a1.BackgroundColor3
        local u44 = Color3.new(1, 1, 1)
        v2.BackgroundColor3 = BackgroundColor3:map(function(a1) -- Line: 14; upvalues: u44 (val)
            if a1 ~= nil then
                return a1
            end

            return u44
        end)
        local BackgroundTransparency = a1.BackgroundTransparency
        local u51 = 1
        v2.BackgroundTransparency = BackgroundTransparency:map(function(a1) -- Line: 14; upvalues: u51 (val)
            if a1 ~= nil then
                return a1
            end

            return u51
        end)
        local ScaleType = a1.ScaleType
        local Stretch = Enum.ScaleType.Stretch
        v2.ScaleType = ScaleType:map(function(a1) -- Line: 14; upvalues: Stretch (val)
            if a1 ~= nil then
                return a1
            end

            return Stretch
        end)
        local ResampleMode = a1.ResampleMode
        local Default = Enum.ResamplerMode.Default
        v2.ResampleMode = ResampleMode:map(function(a1) -- Line: 14; upvalues: Default (val)
            if a1 ~= nil then
                return a1
            end

            return Default
        end)

        return createElement("ImageLabel", v2)
    end),
    props = {
        Width = {layout = "measure", delivery = "binding"},
        Height = {layout = "measure", delivery = "binding"},
        Image = {layout = "none", delivery = "binding"},
        ImageColor3 = {layout = "none", delivery = "binding"},
        ImageTransparency = {layout = "none", delivery = "binding"},
        BackgroundColor3 = {layout = "none", delivery = "binding"},
        BackgroundTransparency = {layout = "none", delivery = "binding"},
        ScaleType = {layout = "none", delivery = "binding"},
        ResampleMode = {layout = "none", delivery = "binding"},
    },
    measure = function(a1) -- Line: 9
        return Vector2.new(a1.Width or 0, a1.Height or 0)
    end,
})

return {Image = v1, definition = v2}