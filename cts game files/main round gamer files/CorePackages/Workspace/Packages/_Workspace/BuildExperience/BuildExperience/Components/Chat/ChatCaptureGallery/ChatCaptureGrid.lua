-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCaptureGallery.ChatCaptureGrid
-- Decompile time: 6.77 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local CaptureGridItem = require(BuildExperience.Components.MediaSelectionPage.CaptureGridItem)
local Button = Foundation.Button
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local u31 = UDim2.new(0.25, -3, 0, 1)

local function renderTile(a1, a2) -- Line: 33; upvalues: React (val), View (val), u31 (val); types: a1: number
    return React.createElement(
        View,
        {
            LayoutOrder = a1,
            Size = u31,
            testId = ("ChatCaptureGrid.Tile.%*"):format(a1),
            aspectRatio = {
                AspectRatio = 1,
                AspectType = Enum.AspectType.ScaleWithParentSize,
                DominantAxis = Enum.DominantAxis.Width,
            },
        },
        {Content = a2}
    )
end

local function renderEmptyState(a1) -- Line: 48; upvalues: React (val), Text (val); types: a1: string
    return React.createElement(
        Text,
        {
            LayoutOrder = 1,
            tag = "size-full-0 auto-y text-body-medium text-align-x-center content-muted",
            Text = a1,
        }
    )
end

return React.memo(function(a1)
    -- Line: 56
    -- upvalues: React (val), renderTile (val), View (val), CaptureGridItem (val), Text (val), Button (val)
    -- upvalues: FillBehavior (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1
    local v2, u5 = React.useState(function() -- Line: 57; upvalues: a1 (val)
        if a1.shouldProgressivelyLoad then
            return 0
        end

        return #a1.captures
    end)
    local u9 = React.useRef(v2)
    local useEffect = React.useEffect
    local v3 = {a1.isLoading, a1.shouldProgressivelyLoad, #a1.captures}

    useEffect(
        function() -- Line: 62; upvalues: a1 (val), u9 (val), u5 (val)
            if a1.isLoading then
                u9.current = 0
                u5(0)

                return
            end

            if not a1.shouldProgressivelyLoad then
                u9.current = #a1.captures
                u5(#a1.captures)

                return
            end

            local u18 = false
            task.spawn(function() -- Line: 75; upvalues: u9 (upval), a1 (upval), u18 (ref), u5 (upval)
                task.wait(0.3)

                local v1 = u9.current + 1
                local v2 = #a1.captures

                for i = v1, v2 do
                    task.wait()

                    if u18 then
                        return
                    end

                    u9.current = i
                    u5(i)
                end
            end)

            return function() -- Line: 87; upvalues: u18 (ref)
                u18 = true
            end
        end,
        v3
    )

    local v4 = {}

    if not a1.isLoading then
        local createElement_6, v5, v6
        v3 = nil
        local v7 = nil

        for i, j in a1.captures, v3, v7 do
            v5 = ("Capture-%*"):format(i)
            createElement_6 = React.createElement
            v6 = {
                capture = j,
                imageContentEnabled = i <= v2,
                isSelected = a1.isSelected(j),
                onActivated = a1.onCaptureToggled,
                testId = ("ChatCaptureGrid.Capture.%*"):format(i),
            }
            v4[v5] = (renderTile(i, createElement_6(CaptureGridItem, v6)))
        end
    else
        local createElement, v8

        for k = 1, 8 do
            v1 = ("Placeholder-%*"):format(k)
            createElement = React.createElement
            v8 = {
                tag = "size-full radius-medium bg-shift-200",
                testId = ("ChatCaptureGrid.Placeholder.%*"):format(k),
            }
            v4[v1] = (renderTile(k, createElement(View, v8)))
        end
    end

    local createElement_2 = React.createElement
    v1 = {}
    v1.EmptyState = if #a1.captures ~= 0 or a1.isLoading then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-body-medium text-align-x-center content-muted",
                Text = a1.emptyText,
            }
        )
    v1.Grid = if #a1.captures > 0 then
        React.createElement(
            View,
            {LayoutOrder = 1, tag = "row wrap gap-xsmall size-full-0 auto-y"},
            {Captures = React.createElement(React.Fragment, nil, v4)}
        )
    else
        if not a1.isLoading then
            nil
        else
            React.createElement(
                View,
                {LayoutOrder = 1, tag = "row wrap gap-xsmall size-full-0 auto-y"},
                {Captures = React.createElement(React.Fragment, nil, v4)}
            )
    v1.ShowMore = if a1.isFinished or a1.isLoading then
        nil
    else
        React.createElement(
            Button,
            {
                LayoutOrder = 2,
                testId = "ChatCaptureGrid.ShowMore",
                fillBehavior = FillBehavior.Fill,
                onActivated = a1.onShowMore,
                size = InputSize.Medium,
                text = a1.showMoreText,
                variant = ButtonVariant.Standard,
            }
        )

    return createElement_2(
        View,
        {tag = "col gap-medium size-full-0 auto-y"},
        v1
    )
end)