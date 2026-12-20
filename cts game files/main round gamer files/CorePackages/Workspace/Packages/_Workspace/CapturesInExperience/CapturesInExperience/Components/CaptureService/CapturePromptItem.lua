-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CaptureService.CapturePromptItem
-- Decompile time: 5.88 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local CapturesCommon = require(Parent.CapturesCommon)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Checkbox = Foundation.Checkbox
local View = Foundation.View
local getCropSize = CapturesCommon.Utils.getCropSize
local getFitSize = CapturesCommon.Utils.getFitSize
local FFlagCapturePromptItemUseFit = require(Parent_2.Flags.FFlagCapturePromptItemUseFit)

return function(a1)
    -- Line: 23
    -- upvalues: React (val), View (val), Foundation (val), Checkbox (val), FFlagCapturePromptItemUseFit (val)
    -- upvalues: getFitSize (val), getCropSize (val)
    -- types: a1: table
    local v1
    local v2, u8 = React.useState(Vector2.new(0, 0))
    local u12 = React.useRef(nil)
    local v3, u20 = React.useState(Vector2.new(0, 0))
    local useCallback = React.useCallback
    local v4 = {a1.isSelected, a1.updateSelected}
    local v5 = useCallback(
        function() -- Line: 28; upvalues: a1 (val)
            a1.updateSelected(not a1.isSelected)
        end,
        v4
    )
    local v6 = React.useCallback(
        function(a1) -- Line: 32; upvalues: u8 (val); types: a1: userdata
            u8(a1.AbsoluteSize)
        end,
        {}
    )
    v4 = React.useCallback(
        function(a1) -- Line: 36; upvalues: u12 (val), u20 (val); types: a1: userdata
            u12.current = a1
            u20(a1.Resolution)
        end,
        {}
    )

    React.useEffect(
        function() -- Line: 41; upvalues: u12 (val)
            return function() -- Line: 42; upvalues: u12 (upval)
                if u12.current then
                    u12.current.Video = ""
                end
            end
        end,
        {}
    )

    local v7 = false

    if typeof(a1.content) == "Content" then
        v7 = false

        if a1.content.Object ~= nil then
            v7 = a1.content.Object:IsA("VideoCapture")
        end
    end

    local createElement = React.createElement
    local v8 = {
        CheckboxOverlay = if not a1.showCheckbox then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "size-full padding-small",
                    ZIndex = 2,
                    onActivated = v5,
                    stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                },
                {
                    Checkbox = React.createElement(
                        Checkbox,
                        {
                            label = "",
                            AnchorPoint = Vector2.new(1, 0),
                            isChecked = a1.isSelected,
                            onActivated = v5,
                            Position = UDim2.fromScale(1, 0),
                        }
                    ),
                }
            ),
    }
    v8.Image = if v7 then
        nil
    else
        React.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                ImageContent = a1.content,
                Position = UDim2.fromScale(0.5, 0.5),
                ScaleType = if not FFlagCapturePromptItemUseFit then
                    Enum.ScaleType.Crop
                else
                    Enum.ScaleType.Fit,
                Size = UDim2.fromScale(1, 1),
            }
        )

    if not v7 then
        v1 = nil
    else
        local createElement_5 = React.createElement
        local v9 = {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            Looped = true,
            Playing = true,
            Position = UDim2.fromScale(0.5, 0.5),
        }
        local v10 = if not FFlagCapturePromptItemUseFit then
            getCropSize(v2, v3)
        else
            getFitSize(v2, v3)
        v9.Size = v10
        v9.VideoContent = a1.content
        v9.Volume = 0
        v9[React.Event.Loaded] = v4
        v1 = createElement_5("VideoFrame", v9)
    end

    v8.Video = v1

    return createElement(
        View,
        {tag = "clip size-full", onAbsoluteSizeChanged = v6},
        v8
    )
end