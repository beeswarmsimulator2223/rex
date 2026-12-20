-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.ImageSet.createImageSetComponent
-- Decompile time: 4.61 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local uiblox = require(Parent_2.BuilderIcons).Migration.uiblox
local Foundation = require(Parent_2.Foundation)
local useTokens = Foundation.Hooks.useTokens
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset
local scaleSliceToResolution = require(Parent.App.ImageSet.scaleSliceToResolution)
local ImagesInverse = require(Parent.App.ImageSet.ImagesInverse)
local getBuilderIconElement = require(Parent_3.getBuilderIconElement)

return function(a1, a2)
    -- Line: 16
    -- upvalues: Roact (val), uiblox (val), useTokens (val), useTextSizeOffset (val), ImagesInverse (val)
    -- upvalues: getBuilderIconElement (val), scaleSliceToResolution (val)
    local v1 = "resolutionScale for ImageSet must be greater than 0! got " .. (tostring(a2))
    assert(a2 > 0, v1)

    return Roact.forwardRef(function(a1_2, a2_2)
        -- Line: 22
        -- upvalues: Roact (upval), uiblox (upval), useTokens (upval), useTextSizeOffset (upval), ImagesInverse (upval)
        -- upvalues: getBuilderIconElement (upval), a1 (val), a2 (val), scaleSliceToResolution (upval)
        local v1 = {[Roact.Ref] = a2_2}
        v1[Roact.Children] = a1_2[Roact.Children]
        local v2 = nil
        local Image = nil
        local v3 = false
        local v4 = false

        for k, v in pairs(a1_2) do
            if k ~= "Image" or typeof(v) ~= "table" then
                v1[k] = v
            elseif not uiblox[v.Image] then
                v3 = true
                v2 = v
            else
                v4 = true
                Image = v.Image
            end
        end

        local v5 = useTokens()
        local v6 = useTextSizeOffset()

        if not v3 and not v4 then
            if v3 then
                for k2, i in pairs(v2) do
                    if not v1[k2] then
                        v1[k2] = i
                    elseif k2 == "ImageRectOffset" then
                        v1[k2] = i + v1[k2] * a2
                    elseif k2 == "ImageRectSize" then
                        v1[k2] = v1[k2] * a2
                    end
                end
            end

            if v3 then
                v1 = scaleSliceToResolution(v1, a2)
            end

            return Roact.createElement(a1, v1)
        end

        local v7 = if not v4 then ImagesInverse[v2] else Image

        if v7 and uiblox[v7] then
            if not v5.Stroke then
                error((("No StyleProvider in tree for migrated icon ImageSetComponent.\n UIBlox Icon: %*, BuilderIcon: %*"):format(v7, uiblox[v7])))
            end

            return getBuilderIconElement(v1, a1, uiblox[v7], v7, v5, v6, v5.Stroke.Standard)
        end

        if v3 then
            for k3, j in pairs(v2) do
                if not v1[k3] then
                    v1[k3] = j
                elseif k3 == "ImageRectOffset" then
                    v1[k3] = j + v1[k3] * a2
                elseif k3 == "ImageRectSize" then
                    v1[k3] = v1[k3] * a2
                end
            end
        end

        if v3 then
            v1 = scaleSliceToResolution(v1, a2)
        end

        return Roact.createElement(a1, v1)
    end)
end