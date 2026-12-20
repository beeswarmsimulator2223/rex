-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Button.FoundationButtonUtils
-- Decompile time: 4.12 ms

local Parent_4 = script.Parent
local Parent = Parent_4.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Core = Parent_2.Core
local Foundation = require(Parent_3.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local GetTextSize = require(Core.Text.GetTextSize)
local uiblox = require(Parent_3.BuilderIcons).Migration.uiblox
local ButtonType = require(Parent_4.Enum.ButtonType)
local StandardButtonSize = require(Core.Button.Enum.StandardButtonSize)
local ImagesInverse = require(Parent.ImageSet.ImagesInverse)
local v1 = {}
v1[ButtonType.Alert] = ButtonVariant.Alert
v1[ButtonType.PrimaryContextual] = ButtonVariant.Emphasis
v1[ButtonType.PrimarySystem] = ButtonVariant.SubEmphasis
v1[ButtonType.Secondary] = ButtonVariant.Subtle
local u44 = {}
u44[StandardButtonSize.Regular] = InputSize.Large
u44[StandardButtonSize.Small] = InputSize.Small
u44[StandardButtonSize.XSmall] = InputSize.XSmall
local u51 = {
    [StandardButtonSize.Regular] = false,
    [StandardButtonSize.Small] = false,
    [StandardButtonSize.XSmall] = true,
}
local u58 = {[InputSize.XSmall] = {padding = "Small", typography = "Small", height = "Size_600"}}
u58[InputSize.Small] = {padding = "Small", typography = "Small", height = "Size_800"}
u58[InputSize.Medium] = {padding = "Medium", typography = "Medium", height = "Size_1000"}
u58[InputSize.Large] = {padding = "Medium", typography = "Large", height = "Size_1200"}
local u70 = Vector2.new(10000, 10000)

return {
    buttonMapping = v1,
    sizeMapping = u44,
    findIcon = function(a1) -- Line: 61; upvalues: uiblox (val), ImagesInverse (val)
        if not a1 then
            return nil
        end

        local Image = a1.Image and uiblox[a1.Image] ~= nil
        local Image_2 = if not Image then ImagesInverse[a1] else a1.Image

        if Image_2 == nil then
            warn("Icon not found")
        end

        return Image_2
    end,
    getSizeMapping = function(a1, a2, a3) -- Line: 75; upvalues: u44 (val), InputSize (val); types: a2: userdata?
        if a1 then
            return u44[a1]
        end

        if not a2 then
            return nil
        end

        if a3.Size.Size_1200 <= a2.Y.Offset then
            return InputSize.Large
        end

        if 0 < a2.Y.Scale or a3.Size.Size_1000 <= a2.Y.Offset then
            return InputSize.Medium
        end

        if a3.Size.Size_800 <= a2.Y.Offset then
            return InputSize.Small
        end

        return InputSize.XSmall
    end,
    getWidth = function(a1, a2, a3) -- Line: 94; upvalues: u51 (val); types: a1: string?, a2: userdata?, a3: boolean?
        if not a1 then
            if a2 then
                return a2.X
            end

            if a3 then
                return nil
            end

            return UDim.new(1, 0)
        end

        local v1 = u51[a1]

        if a3 == nil then
            a3 = v1
        end

        if a3 then
            return nil
        end

        return UDim.new(1, 0)
    end,
    getMaxWidth = function(a1, a2) -- Line: 115; types: a1: string?, a2: number?
        if a1 == nil then
            return nil
        end

        if a2 == nil then
            return 640
        end

        return a2
    end,
    getFitContentSize = function(a1, a2, a3)
        -- Line: 124
        -- upvalues: u44 (val), u58 (val), GetTextSize (val), u70 (val)
        -- types: a1: string, a2: string?, a3: table
        local v1
        local v2 = if not a2 then nil else u44[a2]

        if not (if not v2 then nil else u58[v2]) then
            return nil
        end

        local v3 = a3.Typography["Label" .. v1.typography]

        return Vector2.new((math.ceil((GetTextSize(a1, v3.FontSize, v3.Font, u70)).X)) + a3.Padding[v1.padding] * 2, a3.Size[v1.height])
    end,
    getTestId = function(a1) -- Line: 139; types: a1: string?
        if a1 and #a1 ~= 0 then
            return a1:match("data%-testid=([^%s]+)")
        end

        return nil
    end,
}