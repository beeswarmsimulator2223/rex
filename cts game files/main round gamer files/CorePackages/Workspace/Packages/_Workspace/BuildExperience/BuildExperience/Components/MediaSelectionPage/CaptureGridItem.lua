-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MediaSelectionPage.CaptureGridItem
-- Decompile time: 4.20 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Checkbox = Foundation.Checkbox
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function getCaptureContent(a1) -- Line: 21
    if typeof(a1) == "Object" then
        return Content.fromObject(a1)
    end

    return Content.none
end

return React.memo(function(a1)
    -- Line: 28
    -- upvalues: useTokens (val), React (val), View (val), Checkbox (val), Foundation (val)
    -- types: a1: table
    local none
    local v1 = useTokens()
    local useCallback = React.useCallback
    local v2 = {a1.capture, a1.onActivated}
    local u9 = useCallback(
        function() -- Line: 31; upvalues: a1 (val)
            a1.onActivated(a1.capture)
        end,
        v2
    )

    if a1.imageContentEnabled == false then
        none = Content.none
    else
        local capture = a1.capture
        none = if typeof(capture) ~= "Object" then
            Content.none
        else
            Content.fromObject(capture)
    end

    local createElement = React.createElement
    local v3 = {
        AutoButtonColor = false,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Image = "",
        ImageContent = none,
        LayoutOrder = a1.LayoutOrder,
        ScaleType = Enum.ScaleType.Crop,
        Size = UDim2.fromScale(1, 1),
        [React.Event.Activated] = u9,
    }
    local Tag = React.Tag
    v3[Tag] = if a1.testId == nil then
        "bg-shift-200"
    else
        ("bg-shift-200 data-testid=%*"):format(a1.testId)

    return createElement(
        "ImageButton",
        v3,
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v1.Size.Size_200)}
            ),
            SelectedStroke = if not a1.isSelected then
                nil
            else
                React.createElement(
                    "UIStroke",
                    {
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        BorderStrokePosition = Enum.BorderStrokePosition.Inner,
                        Color = v1.Color.Content.Emphasis.Color3,
                        Thickness = v1.Stroke.Thick,
                    }
                ),
            SelectionOverlay = if not a1.isSelected then
                nil
            else
                React.createElement(
                    View,
                    {tag = "size-full padding-small", ZIndex = 3},
                    {
                        SelectedIndicator = React.createElement(
                            Checkbox,
                            {
                                isChecked = true,
                                label = "",
                                AnchorPoint = Vector2.new(1, 0),
                                onActivated = function() -- Line: 71; upvalues: u9 (val)
                                    u9()
                                end,
                                Position = UDim2.fromScale(1, 0),
                                size = Foundation.Enums.InputSize.Small,
                            }
                        ),
                    }
                ),
        }
    )
end)