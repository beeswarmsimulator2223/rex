-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Image.Image
-- Decompile time: 20.07 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local FoundationCloudAssets = require(Parent.FoundationCloudAssets)
local FoundationImages = require(Parent.FoundationImages)
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)
local useOnLoaded = require(script.Parent.useOnLoaded)
local Assets = FoundationCloudAssets.Assets
local Interactable = require(Foundation.Components.Interactable)
local Images = FoundationImages.Images
local IconImages_DEPRECATED = FoundationImages.IconImages_DEPRECATED
local getScaledSlice = require(script.Parent.ImageSet.getScaledSlice)
local isCloudAsset = require(script.Parent.CloudAsset.isCloudAsset)
local isFoundationImage = require(script.Parent.ImageSet.isFoundationImage)
local GuiObjectChildren = require(Foundation.Utility.GuiObjectChildren)

require(Foundation.Components.Types)

local indexBindable = require(Foundation.Utility.indexBindable)
local useDefaultTags = require(Foundation.Utility.useDefaultTags)
local withDefaults = require(Foundation.Utility.withDefaults)
local withGuiObjectProps = require(Foundation.Utility.withGuiObjectProps)
local useStyleTags = require(Foundation.Providers.Style.useStyleTags)
local u77 = {AutoLocalize = false, AutoButtonColor = false, BorderSizePixel = 0, isDisabled = false}

local function getAspectRatio(a1) -- Line: 71; types: a1: userdata
    return a1.X / a1.Y
end

local u82 = _G.__DEV__ == true

local function getFoundationImageAsset(a1)
    -- Line: 77
    -- upvalues: IconImages_DEPRECATED (val), u82 (val), Images (val)
    -- types: a1: string
    local v1 = IconImages_DEPRECATED[a1]

    if v1 then
        return v1
    end

    if u82 then
        return Images[a1]
    end

    return (rawget(Images, a1))
end

local function shouldUseFoundationSlice(a1)
    -- Line: 93
    -- upvalues: isFoundationImage (val), isCloudAsset (val), IconImages_DEPRECATED (val), u82 (val), Images (val)
    -- types: a1: string
    if not isFoundationImage(a1) then
        return false
    end

    local v1 = isCloudAsset(a1)

    if not v1 then
        local v2 = IconImages_DEPRECATED[a1]
        v1 = (if not v2 then if not u82 then rawget(Images, a1) else Images[a1] else v2)
            ~= nil
    end

    return v1
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 104
        -- upvalues: withDefaults (val), u77 (val), React (val), ReactIs (val), isCloudAsset (val)
        -- upvalues: isFoundationImage (val), Assets (val), IconImages_DEPRECATED (val), u82 (val), Images (val)
        -- upvalues: getScaledSlice (val), useDefaultTags (val), useStyleTags (val), useOnLoaded (val)
        -- upvalues: withGuiObjectProps (val), indexBindable (val), Interactable (val), GuiObjectChildren (val)
        local v1, v2, v3, v4, v5, v6, v7
        local u5 = withDefaults(a1, u77)
        local v8 = true

        if u5.onStateChanged == nil then
            v8 = true

            if u5.onActivated == nil then
                v8 = u5.onSecondaryActivated ~= nil
            end
        end

        local aspectRatio = u5.aspectRatio
        local u18, u19 = React.useState(false)
        local useEffect = React.useEffect
        local v9 = {u5.Image, aspectRatio}

        useEffect(
            function()
                -- Line: 112
                -- upvalues: ReactIs (upval), u5 (val), u19 (val), isCloudAsset (upval), React (upval)
                if not ReactIs.isBinding(u5.Image) then
                    return
                end

                local Image = u5.Image
                u19(isCloudAsset(Image:getValue()))

                local u18 = React.__subscribeToBinding(
                    Image,
                    function(a1) -- Line: 120; upvalues: u19 (upval), isCloudAsset (upval); types: a1: string
                        u19(isCloudAsset(a1))
                    end
                )

                return function() -- Line: 124; upvalues: u18 (val)
                    u18()
                end
            end,
            v9
        )

        local useMemo = React.useMemo
        v9 = {u5.Image, u5.imageRect, u18, aspectRatio, Images}
        v6, v7, v9, v1 = useMemo(
            function()
                -- Line: 130
                -- upvalues: u5 (val), aspectRatio (val), ReactIs (upval), isFoundationImage (upval)
                -- upvalues: isCloudAsset (upval), Assets (upval), IconImages_DEPRECATED (upval), u82 (upval)
                -- upvalues: Images (upval), u18 (val)
                local Image = u5.Image
                local offset = if not u5.imageRect then nil else u5.imageRect.offset
                local size = if not u5.imageRect then nil else u5.imageRect.size
                local v1 = aspectRatio

                if ReactIs.isBinding(u5.Image) then
                    local function getImageBindingValue(a1)
                        -- Line: 141
                        -- upvalues: u5 (upval), isFoundationImage (upval), isCloudAsset (upval), Assets (upval)
                        -- upvalues: IconImages_DEPRECATED (upval), u82 (upval), Images (upval), aspectRatio (upval)
                        return u5.Image:map(function(a1_2)
                            -- Line: 142
                            -- upvalues: isFoundationImage (upval), isCloudAsset (upval), Assets (upval), a1 (val)
                            -- upvalues: IconImages_DEPRECATED (upval), u82 (upval), Images (upval), aspectRatio (upval)
                            -- upvalues: u5 (upval)
                            -- types: a1_2: string
                            local v1

                            if not isFoundationImage(a1_2) then
                                if a1 == "Image" then
                                    return a1_2
                                end

                                if a1 == "ImageRectOffset" and u5.imageRect then
                                    return u5.imageRect.offset
                                end

                                if a1 == "ImageRectSize" and u5.imageRect then
                                    return u5.imageRect.size
                                end

                                return nil
                            end

                            if isCloudAsset(a1_2) then
                                v1 = Assets[a1_2]

                                if a1 == "Image" then
                                    return v1.assetId
                                end

                                if a1 ~= "AspectRatio" then
                                    return nil
                                end

                                local size = v1.size

                                return size.X / size.Y
                            end

                            local v2 = IconImages_DEPRECATED[a1_2]

                            if v2 then
                                v1 = v2
                            elseif not u82 then
                                local v3 = Images
                                v1 = rawget(v3, a1_2)
                            else
                                v1 = Images[a1_2]
                            end

                            if a1 == "AspectRatio" then
                                return aspectRatio
                            end

                            if v1 then
                                return v1[a1]
                            end

                            if a1 == "Image" then
                                return a1_2
                            end

                            return nil
                        end)
                    end

                    if not u18 then
                        v1 = aspectRatio
                    else
                        local Image_2 = u5.Image
                        local u24 = "AspectRatio"
                        v1 = Image_2:map(function(a1)
                            -- Line: 142
                            -- upvalues: isFoundationImage (upval), isCloudAsset (upval), Assets (upval), u24 (val)
                            -- upvalues: IconImages_DEPRECATED (upval), u82 (upval), Images (upval), aspectRatio (upval)
                            -- upvalues: u5 (upval)
                            -- types: a1: string
                            local v1

                            if not isFoundationImage(a1) then
                                if u24 == "Image" then
                                    return a1
                                end

                                if u24 == "ImageRectOffset" and u5.imageRect then
                                    return u5.imageRect.offset
                                end

                                if u24 == "ImageRectSize" and u5.imageRect then
                                    return u5.imageRect.size
                                end

                                return nil
                            end

                            if isCloudAsset(a1) then
                                v1 = Assets[a1]

                                if u24 == "Image" then
                                    return v1.assetId
                                end

                                if u24 ~= "AspectRatio" then
                                    return nil
                                end

                                local size = v1.size

                                return size.X / size.Y
                            end

                            local v2 = IconImages_DEPRECATED[a1]

                            if v2 then
                                v1 = v2
                            elseif not u82 then
                                local v3 = Images
                                v1 = rawget(v3, a1)
                            else
                                v1 = Images[a1]
                            end

                            if u24 == "AspectRatio" then
                                return aspectRatio
                            end

                            if v1 then
                                return v1[u24]
                            end

                            if u24 == "Image" then
                                return a1
                            end

                            return nil
                        end)
                    end

                    local Image_3 = u5.Image
                    local u33 = "Image"
                    local v2 = Image_3:map(function(a1)
                        -- Line: 142
                        -- upvalues: isFoundationImage (upval), isCloudAsset (upval), Assets (upval), u33 (val)
                        -- upvalues: IconImages_DEPRECATED (upval), u82 (upval), Images (upval), aspectRatio (upval)
                        -- upvalues: u5 (upval)
                        -- types: a1: string
                        local v1

                        if not isFoundationImage(a1) then
                            if u33 == "Image" then
                                return a1
                            end

                            if u33 == "ImageRectOffset" and u5.imageRect then
                                return u5.imageRect.offset
                            end

                            if u33 == "ImageRectSize" and u5.imageRect then
                                return u5.imageRect.size
                            end

                            return nil
                        end

                        if isCloudAsset(a1) then
                            v1 = Assets[a1]

                            if u33 == "Image" then
                                return v1.assetId
                            end

                            if u33 ~= "AspectRatio" then
                                return nil
                            end

                            local size = v1.size

                            return size.X / size.Y
                        end

                        local v2 = IconImages_DEPRECATED[a1]

                        if v2 then
                            v1 = v2
                        elseif not u82 then
                            local v3 = Images
                            v1 = rawget(v3, a1)
                        else
                            v1 = Images[a1]
                        end

                        if u33 == "AspectRatio" then
                            return aspectRatio
                        end

                        if v1 then
                            return v1[u33]
                        end

                        if u33 == "Image" then
                            return a1
                        end

                        return nil
                    end)
                    local Image_4 = u5.Image
                    local u41 = "ImageRectOffset"
                    local v3 = Image_4:map(function(a1)
                        -- Line: 142
                        -- upvalues: isFoundationImage (upval), isCloudAsset (upval), Assets (upval), u41 (val)
                        -- upvalues: IconImages_DEPRECATED (upval), u82 (upval), Images (upval), aspectRatio (upval)
                        -- upvalues: u5 (upval)
                        -- types: a1: string
                        local v1

                        if not isFoundationImage(a1) then
                            if u41 == "Image" then
                                return a1
                            end

                            if u41 == "ImageRectOffset" and u5.imageRect then
                                return u5.imageRect.offset
                            end

                            if u41 == "ImageRectSize" and u5.imageRect then
                                return u5.imageRect.size
                            end

                            return nil
                        end

                        if isCloudAsset(a1) then
                            v1 = Assets[a1]

                            if u41 == "Image" then
                                return v1.assetId
                            end

                            if u41 ~= "AspectRatio" then
                                return nil
                            end

                            local size = v1.size

                            return size.X / size.Y
                        end

                        local v2 = IconImages_DEPRECATED[a1]

                        if v2 then
                            v1 = v2
                        elseif not u82 then
                            local v3 = Images
                            v1 = rawget(v3, a1)
                        else
                            v1 = Images[a1]
                        end

                        if u41 == "AspectRatio" then
                            return aspectRatio
                        end

                        if v1 then
                            return v1[u41]
                        end

                        if u41 == "Image" then
                            return a1
                        end

                        return nil
                    end)
                    local Image_5 = u5.Image
                    local u49 = "ImageRectSize"

                    return v2, v3,
                        Image_5:map(function(a1)
                            -- Line: 142
                            -- upvalues: isFoundationImage (upval), isCloudAsset (upval), Assets (upval), u49 (val)
                            -- upvalues: IconImages_DEPRECATED (upval), u82 (upval), Images (upval), aspectRatio (upval)
                            -- upvalues: u5 (upval)
                            -- types: a1: string
                            local v1

                            if not isFoundationImage(a1) then
                                if u49 == "Image" then
                                    return a1
                                end

                                if u49 == "ImageRectOffset" and u5.imageRect then
                                    return u5.imageRect.offset
                                end

                                if u49 == "ImageRectSize" and u5.imageRect then
                                    return u5.imageRect.size
                                end

                                return nil
                            end

                            if isCloudAsset(a1) then
                                v1 = Assets[a1]

                                if u49 == "Image" then
                                    return v1.assetId
                                end

                                if u49 ~= "AspectRatio" then
                                    return nil
                                end

                                local size = v1.size

                                return size.X / size.Y
                            end

                            local v2 = IconImages_DEPRECATED[a1]

                            if v2 then
                                v1 = v2
                            elseif not u82 then
                                local v3 = Images
                                v1 = rawget(v3, a1)
                            else
                                v1 = Images[a1]
                            end

                            if u49 == "AspectRatio" then
                                return aspectRatio
                            end

                            if v1 then
                                return v1[u49]
                            end

                            if u49 == "Image" then
                                return a1
                            end

                            return nil
                        end), v1
                end

                if typeof(u5.Image) == "string" and isFoundationImage(u5.Image) then
                    local v4

                    if isCloudAsset(u5.Image) then
                        v4 = Assets[u5.Image]
                        local assetId = v4.assetId
                        local size_2 = v4.size

                        return assetId, offset, size, size_2.X / size_2.Y
                    end

                    local Image_7 = u5.Image
                    local v5 = IconImages_DEPRECATED[Image_7]

                    if v5 then
                        v4 = v5
                    elseif not u82 then
                        local v6 = Images
                        v4 = rawget(v6, Image_7)
                    else
                        v4 = Images[Image_7]
                    end

                    if v4 then
                        Image = v4.Image
                        offset = v4.ImageRectOffset
                        size = v4.ImageRectSize
                    end
                end

                return Image, offset, size, v1
            end,
            v9
        )
        local center = nil
        local scale = nil
        local ScaleType = u5.ScaleType

        if u5.slice then
            local v10

            if ReactIs.isBinding(u5.Image) then
                v10 = u5.Image:map(function(a1)
                    -- Line: 207
                    -- upvalues: isFoundationImage (upval), isCloudAsset (upval), IconImages_DEPRECATED (upval)
                    -- upvalues: u82 (upval), Images (upval), getScaledSlice (upval), u5 (val)
                    -- types: a1: string
                    local v1

                    if isFoundationImage(a1) then
                        v1 = isCloudAsset(a1)

                        if not v1 then
                            local v2
                            local v3 = IconImages_DEPRECATED[a1]

                            if v3 then
                                v2 = v3
                            elseif not u82 then
                                local v4 = Images
                                v2 = rawget(v4, a1)
                            else
                                v2 = Images[a1]
                            end

                            v1 = v2 ~= nil
                        end
                    else
                        v1 = false
                    end

                    if v1 then
                        return getScaledSlice(u5.slice.center, u5.slice.scale)
                    end

                    return u5.slice
                end)
                center = v10:map(function(a1) -- Line: 214
                    return a1.center
                end)
                scale = v10:map(function(a1) -- Line: 217
                    return a1.scale
                end)
            elseif typeof(u5.Image) == "string" then
                local Image_3 = u5.Image

                if isFoundationImage(Image_3) then
                    v10 = isCloudAsset(Image_3)

                    if not v10 then
                        v3 = IconImages_DEPRECATED[Image_3]

                        if v3 then
                            v2 = v3
                        elseif not u82 then
                            v5 = Images
                            v2 = rawget(v5, Image_3)
                        else
                            v2 = Images[Image_3]
                        end

                        v10 = v2 ~= nil
                    end
                else
                    v10 = false
                end

                if not v10 then
                    center = u5.slice.center
                    scale = u5.slice.scale
                else
                    v10 = getScaledSlice(u5.slice.center, u5.slice.scale)
                    center = v10.center
                    scale = v10.scale
                end
            end

            ScaleType = Enum.ScaleType.Slice
        end

        u5.aspectRatio = v1
        v2 = useStyleTags((useDefaultTags(u5.tag, if u5.backgroundStyle == nil then "gui-object-defaults" else "gui-object-defaults x-default-transparency")))

        useOnLoaded(v6, u5.onLoaded)

        local useMemo_2 = React.useMemo
        v5 = {u5.ImageContent}
        v3 = useMemo_2(
            function() -- Line: 240; upvalues: ReactIs (upval), u5 (val)
                if ReactIs.isBinding(u5.ImageContent) then
                    return u5.ImageContent:map(function(a1) -- Line: 243
                        if typeof(a1) == "string" then
                            return Content.fromUri(a1)
                        end

                        return a1
                    end)
                end

                if typeof(u5.ImageContent) == "string" then
                    return Content.fromUri(u5.ImageContent)
                end

                return u5.ImageContent
            end,
            v5
        )
        v5 = withGuiObjectProps(
            u5,
            {
                AutoButtonColor = if (if not v8 then "ImageLabel" else "ImageButton") ~= "ImageButton" then
                    nil
                else
                    u5.AutoButtonColor,
                Image = v6,
                ImageContent = v3,
                ImageColor3 = if not u5.imageStyle then nil else indexBindable(u5.imageStyle, "Color3"),
                ImageTransparency = if not u5.imageStyle then nil else indexBindable(u5.imageStyle, "Transparency"),
                ImageRectOffset = v7,
                ImageRectSize = v9,
                ResampleMode = u5.ResampleMode,
                ScaleType = ScaleType,
                SliceCenter = center,
                SliceScale = scale,
                TileSize = u5.TileSize,
                ref = a2,
                [React.Tag] = v2,
            }
        )
        local v11 = v4

        if v8 then
            v11 = Interactable
            v5.component = v4
            v5.onActivated = u5.onActivated
            v5.onSecondaryActivated = u5.onSecondaryActivated
            v5.onStateChanged = u5.onStateChanged
            v5.stateLayer = u5.stateLayer
            v5.isDisabled = u5.isDisabled
            v5.cursor = u5.cursor
        end

        return React.createElement(v11, v5, GuiObjectChildren(u5))
    end)
)