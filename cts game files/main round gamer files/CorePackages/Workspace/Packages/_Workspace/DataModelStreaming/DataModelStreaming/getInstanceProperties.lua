-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataModelStreaming.DataModelStreaming.getInstanceProperties
-- Decompile time: 11.16 ms

local u0 = {
    GuiBase2d = {
        "AbsolutePosition",
        "AbsoluteRotation",
        "AbsoluteSize",
        "AutoLocalize",
        "ClippedRect",
        "IsNotOccluded",
        "RawRect2D",
        "ReplicatedInsertionOrder",
        "RootLocalizationTable",
        "SelectionBehaviorDown",
        "SelectionBehaviorLeft",
        "SelectionBehaviorRight",
        "SelectionBehaviorUp",
        "SelectionGroup",
        "TotalGroupScale",
    },
    GuiObject = {
        "Active",
        "AnchorPoint",
        "AutomaticSize",
        "BackgroundColor",
        "BackgroundColor3",
        "BackgroundTransparency",
        "BorderColor",
        "BorderColor3",
        "BorderMode",
        "BorderSizePixel",
        "ClipsDescendants",
        "Draggable",
        "GuiState",
        "Interactable",
        "LayoutOrder",
        "NextSelectionDown",
        "NextSelectionLeft",
        "NextSelectionRight",
        "NextSelectionUp",
        "Position",
        "Rotation",
        "Selectable",
        "SelectionImageObject",
        "SelectionOrder",
        "SelectionRect2D",
        "Size",
        "SizeConstraint",
        "Transparency",
        "Visible",
        "ZIndex",
    },
    TextLabel = {
        "Confidential",
        "ContentText",
        "Font",
        "FontFace",
        "LineHeight",
        "LocalizationMatchIdentifier",
        "LocalizationMatchedSourceText",
        "LocalizedText",
        "MaxVisibleGraphemes",
        "OpenTypeFeatures",
        "OpenTypeFeaturesError",
        "RichText",
        "Text",
        "TextBounds",
        "TextColor3",
        "TextDirection",
        "TextFits",
        "TextScaled",
        "TextSize",
        "TextStrokeColor3",
        "TextStrokeTransparency",
        "TextTransparency",
        "TextTruncate",
        "TextWrapped",
        "TextXAlignment",
        "TextYAlignment",
    },
    TextButton = {
        "Confidential",
        "ContentText",
        "Font",
        "FontFace",
        "LineHeight",
        "LocalizationMatchIdentifier",
        "LocalizationMatchedSourceText",
        "LocalizedText",
        "MaxVisibleGraphemes",
        "OpenTypeFeatures",
        "OpenTypeFeaturesError",
        "RichText",
        "Text",
        "TextBounds",
        "TextColor3",
        "TextDirection",
        "TextFits",
        "TextScaled",
        "TextSize",
        "TextStrokeColor3",
        "TextStrokeTransparency",
        "TextTransparency",
        "TextTruncate",
        "TextWrapped",
        "TextXAlignment",
        "TextYAlignment",
    },
    TextBox = {
        "ClearTextOnFocus",
        "Confidential",
        "ContentText",
        "CursorPosition",
        "Font",
        "FontFace",
        "LineHeight",
        "LocalizationMatchIdentifier",
        "LocalizationMatchedSourceText",
        "LocalizedText",
        "ManualFocusRelease",
        "MaxVisibleGraphemes",
        "MultiLine",
        "OpenTypeFeatures",
        "OpenTypeFeaturesError",
        "OverlayNativeInput",
        "PlaceholderColor3",
        "PlaceholderText",
        "ReturnKeyType",
        "RichText",
        "SelectionStart",
        "ShouldEmitReturnEvents",
        "ShouldEmitUpAndDownArrowEvents",
        "ShowNativeInput",
        "Text",
        "TextBounds",
        "TextColor3",
        "TextDirection",
        "TextEditable",
        "TextFits",
        "TextInputType",
        "TextScaled",
        "TextSize",
        "TextStrokeColor3",
        "TextStrokeTransparency",
        "TextTransparency",
        "TextTruncate",
        "TextWrapped",
        "TextXAlignment",
        "TextYAlignment",
    },
    ImageLabel = {
        "BackgroundTransparency",
        "ContentImageSize",
        "Image",
        "ImageColor3",
        "ImageRectOffset",
        "ImageRectSize",
        "ImageTransparency",
        "IsLoaded",
        "ResampleMode",
        "ScaleType",
        "SliceCenter",
        "SliceScale",
        "TileSize",
    },
    ImageButton = {
        "BackgroundTransparency",
        "ContentImageSize",
        "HoverImage",
        "Image",
        "ImageColor3",
        "ImageRectOffset",
        "ImageRectSize",
        "ImageTransparency",
        "IsLoaded",
        "PressedImage",
        "ResampleMode",
        "ScaleType",
        "SliceCenter",
        "SliceScale",
        "TileSize",
    },
    Frame = {"BackgroundTransparency", "Style"},
    ScrollingFrame = {
        "AbsoluteCanvasSize",
        "AbsoluteWindowSize",
        "AutomaticCanvasSize",
        "BottomImage",
        "CanvasPosition",
        "CanvasSize",
        "DraggingScrollBar",
        "ElasticBehavior",
        "HorizontalScrollBarInset",
        "HorizontalScrollBarPosition",
        "MidImage",
        "ScrollBarImageColor3",
        "ScrollBarImageTransparency",
        "ScrollBarThickness",
        "ScrollRate",
        "ScrollVelocity",
        "ScrollingDirection",
        "ScrollingEnabled",
        "SmoothScroll",
        "TopImage",
        "VerticalScrollBarInset",
        "VerticalScrollBarPosition",
    },
    LayerCollector = {"Enabled", "ResetOnSpawn", "ZIndexBehavior"},
}

local function getProperty(a1, a2) -- Line: 217; types: a1: userdata, a2: string
    local success, err = pcall(function() -- Line: 218; upvalues: a1 (val), a2 (val)
        return a1[a2]
    end)

    if success and err ~= nil then
        local v1, v2, v3, v4, v5

        local function handleInf(a1) -- Line: 226; types: a1: number
            if a1 == (1 / 0) then
                return "inf"
            end

            if a1 == (-1 / 0) then
                return "-inf"
            end

            return a1
        end

        if typeof(err) == "Vector2" then
            v1 = {}
            local X = err.X
            v2 = if X ~= (1 / 0) then if X ~= (-1 / 0) then X else "-inf" else "inf"
            local Y = err.Y
            v3 = if Y ~= (1 / 0) then if Y ~= (-1 / 0) then Y else "-inf" else "inf"
            v1[1] = v2
            v1[2] = v3

            return v1
        end

        if typeof(err) == "Vector3" then
            v1 = {}
            local X_2 = err.X
            v2 = if X_2 ~= (1 / 0) then if X_2 ~= (-1 / 0) then X_2 else "-inf" else "inf"
            local Y_2 = err.Y
            v3 = if Y_2 ~= (1 / 0) then if Y_2 ~= (-1 / 0) then Y_2 else "-inf" else "inf"
            local Z = err.Z
            v4 = if Z ~= (1 / 0) then if Z ~= (-1 / 0) then Z else "-inf" else "inf"
            v1[1] = v2
            v1[2] = v3
            v1[3] = v4

            return v1
        end

        if typeof(err) == "Color3" then
            return {err.R, err.G, err.B}
        end

        if typeof(err) == "UDim2" then
            v1 = {}
            local Scale = err.X.Scale
            v2 = if Scale ~= (1 / 0) then if Scale ~= (-1 / 0) then Scale else "-inf" else "inf"
            local Offset = err.X.Offset
            v3 = if Offset ~= (1 / 0) then if Offset ~= (-1 / 0) then Offset else "-inf" else "inf"
            local Scale_2 = err.Y.Scale
            v4 = if Scale_2 ~= (1 / 0) then if Scale_2 ~= (-1 / 0) then Scale_2 else "-inf" else "inf"
            local Offset_2 = err.Y.Offset
            v5 = if Offset_2 ~= (1 / 0) then if Offset_2 ~= (-1 / 0) then Offset_2 else "-inf" else "inf"
            v1[1] = v2
            v1[2] = v3
            v1[3] = v4
            v1[4] = v5

            return v1
        end

        if typeof(err) ~= "Rect" then
            if typeof(err) ~= "number" and typeof(err) ~= "boolean" then
                return (tostring(err))
            end

            return err
        end

        v1 = {}
        local X_3 = err.Min.X
        v2 = if X_3 ~= (1 / 0) then if X_3 ~= (-1 / 0) then X_3 else "-inf" else "inf"
        local Y_3 = err.Min.Y
        v3 = if Y_3 ~= (1 / 0) then if Y_3 ~= (-1 / 0) then Y_3 else "-inf" else "inf"
        local X_4 = err.Max.X
        v4 = if X_4 ~= (1 / 0) then if X_4 ~= (-1 / 0) then X_4 else "-inf" else "inf"
        local Y_4 = err.Max.Y
        v5 = if Y_4 ~= (1 / 0) then if Y_4 ~= (-1 / 0) then Y_4 else "-inf" else "inf"
        v1[1] = v2
        v1[2] = v3
        v1[3] = v4
        v1[4] = v5

        return v1
    end

    return nil
end

return function(a1, a2) -- Line: 273; upvalues: u0 (val), getProperty (val); types: a1: userdata, a2: table?
    local v1, v2, v3

    if not a1 then
        return {}
    end

    local v4 = {ClassName = a1.ClassName, Name = a1.Name}
    local v5 = nil
    local v6 = nil
    local v7, v8 = a1, a2

    for i, j in u0, v5, v6 do
        if v7:IsA(i) then
            v3 = nil
            v1 = nil

            for k, n in j, v3, v1 do
                if v8 == nil or table.find(v8, n) then
                    v2 = getProperty(v7, n)

                    if v2 ~= nil then
                        v4[n] = v2
                    end
                end
            end
        end
    end

    for m, i5 in (v7:GetTags()) do
        if string.sub(i5, 1, 12) == "data-testid=" then
            v4.TestId = string.sub(i5, 13)
        end
    end

    return v4
end