-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCaptureGallery.ChatCaptureToolbarIllustration
-- Decompile time: 8.02 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local View = Foundation.View
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local useTokens = Foundation.Hooks.useTokens
local u20 = {}
local v1 = {key = "Chat", icon = IconName.Nebula}
local v2 = {key = "Select", icon = IconName.CursorStars}
local v3 = {key = "Capture", isHighlighted = true, icon = IconName.FrameCameraCenter}
local v4 = {key = "Publish", icon = IconName.ArrowUpRightFromSquare}
u20[1] = v1
u20[2] = v2
u20[3] = v3
u20[4] = v4
local u29 = {}
u29.bottomBar = Vector2.new(124, 220)
u29.sideRail = Vector2.new(220, 124)
u29.floating = Vector2.new(240, 170)

local function renderButtons() -- Line: 36; upvalues: u20 (val), React (val), View (val), Icon (val), IconSize (val)
    local key
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in u20, v2, v3 do
        key = j.key
        v1[key] = (React.createElement(
            View,
            {
                LayoutOrder = i,
                tag = {
                    ["row align-x-center align-y-center size-600-600 radius-small"] = true,
                    ["bg-action-emphasis"] = j.isHighlighted == true,
                },
                testId = ("ChatCaptureToolbarIllustration.%*"):format(j.key),
            },
            {
                Icon = React.createElement(
                    Icon,
                    {
                        name = j.icon,
                        size = IconSize.XSmall,
                        tag = {
                            ["auto-xy"] = true,
                            ["content-action-emphasis"] = j.isHighlighted == true,
                            ["content-default"] = j.isHighlighted ~= true,
                        },
                    }
                ),
            }
        ))
    end

    return v1
end

local function renderEdgeBar(a1)
    -- Line: 63
    -- upvalues: React (val), View (val), renderButtons (val)
    -- types: a1: string
    local v1 = a1 == "bottomBar"
    local createElement = React.createElement
    local v2 = {
        RoundedBackground = React.createElement(
            View,
            {tag = "size-full radius-large bg-surface-100"}
        ),
    }
    local createElement_2 = React.createElement
    local v3 = {tag = "position-top-left anchor-top-left bg-surface-100"}
    local v4 = if not v1 then UDim2.fromScale(0.5, 1) else UDim2.fromScale(1, 0.5)
    v3.Size = v4
    v2.SquareBackground = createElement_2(View, v3)
    v2.Buttons = React.createElement(
        View,
        {
            ZIndex = 2,
            tag = {
                ["align-x-center align-y-center gap-xxsmall padding-xsmall"] = true,
                ["row size-full-0 auto-y"] = v1,
                ["col size-0-full auto-x"] = not v1,
            },
        },
        (renderButtons())
    )

    return createElement(
        View,
        {
            tag = {
                ["position-bottom-center anchor-bottom-center size-full-0 auto-y"] = v1,
                ["position-center-right anchor-center-right size-0-full auto-x"] = not v1,
            },
            testId = if not v1 then
                "ChatCaptureToolbarIllustration.SideRail"
            else
                "ChatCaptureToolbarIllustration.BottomBar",
        },
        v2
    )
end

local function renderToolbar(a1)
    -- Line: 92
    -- upvalues: renderEdgeBar (val), React (val), View (val), renderButtons (val)
    -- types: a1: string
    if a1 ~= "floating" then
        return renderEdgeBar(a1)
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-center gap-xxsmall position-center-right anchor-center-right auto-xy padding-xxsmall radius-small bg-surface-100",
            testId = "ChatCaptureToolbarIllustration.Floating",
        },
        (renderButtons())
    )
end

return function(a1)
    -- Line: 102
    -- upvalues: useTokens (val), u29 (val), React (val), View (val), renderEdgeBar (val), renderButtons (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = u29[a1.layout] * v1.Config.UI.Scale
    local createElement = React.createElement
    local v3 = {
        tag = "row align-x-center size-full-0 auto-y",
        testId = "ChatCaptureToolbarIllustration",
        LayoutOrder = a1.LayoutOrder,
    }
    local v4 = {}
    local createElement_2 = React.createElement
    local v5 = {
        tag = "stroke-thick stroke-emphasis radius-large clip bg-shift-200",
        testId = "ChatCaptureToolbarIllustration.Device",
        Size = UDim2.fromOffset(v2.X, v2.Y),
    }
    local v6 = {}
    local createElement_3 = React.createElement
    local v7 = {tag = {["size-full"] = true, ["padding-small"] = a1.layout == "floating"}}
    local v8 = {}
    local layout = a1.layout
    v8.Toolbar = if layout == "floating" then
        React.createElement(
            View,
            {
                tag = "col align-x-center gap-xxsmall position-center-right anchor-center-right auto-xy padding-xxsmall radius-small bg-surface-100",
                testId = "ChatCaptureToolbarIllustration.Floating",
            },
            (renderButtons())
        )
    else
        renderEdgeBar(layout)
    v6.ToolbarArea = createElement_3(View, v7, v8)
    v4.Device = createElement_2(View, v5, v6)

    return createElement(View, v3, v4)
end