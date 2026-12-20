-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.SpinnableAvatarViewport.SpinnableAvatarViewportView
-- Decompile time: 8.60 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local EditProfileBackground = require(Parent.EditProfileBackground)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local DisplayBackground = EditProfileBackground.DisplayBackground
local AnimatedCallout = require(script.Parent.AnimatedCallout)
local useRevealProgress = require(script.Parent.useRevealProgress)
local PIN_HIT_SIZE = (require(script.Parent.Parent.AvatarSpin.TapTargets)).PIN_HIT_SIZE
local u46 = UDim2.fromOffset(-1000, -1000)

local function renderPin(a1, a2)
    -- Line: 64
    -- upvalues: React (val), View (val), PIN_HIT_SIZE (val), u46 (val), StateLayerAffordance (val)
    -- types: a1: string, a2: table
    local v1 = a2.pinStates:map(function(a1_2) -- Line: 65; upvalues: a1 (val); types: a1_2: table
        return a1_2[a1]
    end)
    return React.createElement(
        View,
        {
            tag = "anchor-center-center",
            testId = ("InspectAvatarPin_%*"):format(a1),
            Size = UDim2.fromOffset(PIN_HIT_SIZE, PIN_HIT_SIZE),
            Position = v1:map(function(a1) -- Line: 72; upvalues: u46 (upval)
                if a1 then
                    return (UDim2.fromOffset(a1.position.X, a1.position.Y))
                end

                return u46
            end),
            Visible = v1:map(function(a1) -- Line: 75
                local v1 = false

                if a1 ~= nil then
                    v1 = 0 < a1.opacity
                end

                return v1
            end),
            onActivated = function() -- Line: 78; upvalues: a2 (val), a1 (val)
                a2.onPinActivated(a1)
            end,
            stateLayer = {affordance = StateLayerAffordance.None},
        },
        {
            Dot = React.createElement(
                View,
                {
                    tag = "position-center-center anchor-center-center radius-circle",
                    Size = v1:map(function(a1) -- Line: 85
                        local v1 = if not a1 then 10 else if not a1.isFocused then 10 else 14
                        return UDim2.fromOffset(v1, v1)
                    end),
                    backgroundStyle = v1:map(function(a1) -- Line: 89; upvalues: a2 (val)
                        local v1 = {}
                        local focusColor = if not a1 then
                            a2.pinColor
                        else
                            if not a1.isFocused then a2.pinColor else a2.focusColor
                        v1.Color3 = focusColor
                        v1.Transparency = if not a1 then 1 else 1 - a1.opacity

                        return v1
                    end),
                    stroke = {
                        Thickness = 2,
                        Color = a2.pinRingColor,
                        Transparency = v1:map(function(a1) -- Line: 98
                            if a1 then
                                return 1 - a1.opacity * 0.5
                            end

                            return 1
                        end),
                    },
                }
            ),
        }
    )
end

local function renderHint(a1)
    -- Line: 106
    -- upvalues: React (val), View (val), Icon (val), IconName (val), IconSize (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-xsmall anchor-bottom-center auto-xy padding-x-medium padding-y-xsmall radius-circle bg-over-media-0",
            ZIndex = 7,
            testId = "InspectAvatarSpinHint",
            Position = UDim2.new(0.5, 0, 1, -16),
        },
        {
            Icon = React.createElement(
                Icon,
                {LayoutOrder = 1, name = IconName.HandDualArrows, size = IconSize.Small}
            ),
            Label = React.createElement(
                Text,
                {
                    tag = "auto-xy text-label-small content-emphasis",
                    LayoutOrder = 2,
                    Text = a1.hintText,
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 126
    -- upvalues: renderPin (val), useRevealProgress (val), React (val), AnimatedCallout (val), View (val)
    -- upvalues: DisplayBackground (val), renderHint (val)
    -- types: a1: table
    local animated, v1, v2
    local v3 = {}

    for i, j in a1.pinItemIds do
        v2 = ("Pin_%*"):format(j)
        v3[v2] = (renderPin(j, a1))
    end

    local v4 = {}

    for k, n in a1.callouts do
        table.insert(v4, n.id)
    end

    local u30 = useRevealProgress({
        staggerSeconds = 0.045,
        ids = v4,
        isShown = a1.areCalloutsShown,
        isInstant = a1.reduceMotion,
    })
    local v5 = {}
    local v6 = {}

    for m, i5 in a1.callouts do
        function animated(a1_2) -- Line: 146; upvalues: i5 (val), u30 (val), a1 (val); types: a1_2: string
            return {
                callout = i5,
                reveal = u30.progress,
                settledReveal = u30.settled[i5.id],
                pinStates = a1.pinStates,
                layer = a1_2,
                leaderColor = a1.pinColor,
            }
        end

        v1 = ("Leader_%*"):format(i5.id)
        v5[v1] = (React.createElement(
            AnimatedCallout,
            {
                layer = "leader",
                callout = i5,
                reveal = u30.progress,
                settledReveal = u30.settled[i5.id],
                pinStates = a1.pinStates,
                leaderColor = a1.pinColor,
            }
        ))
        v1 = ("Card_%*"):format(i5.id)
        v6[v1] = (React.createElement(
            AnimatedCallout,
            {
                layer = "card",
                callout = i5,
                reveal = u30.progress,
                settledReveal = u30.settled[i5.id],
                pinStates = a1.pinStates,
                leaderColor = a1.pinColor,
            }
        ))
    end

    local createElement = React.createElement
    local v7 = {testId = "SpinnableAvatarViewportView", ZIndex = 2}
    local v8 = if not a1.showScene then
        UDim2.fromScale(1, 1)
    else
        UDim2.new(1, 0, 0, a1.height)
    v7.Size = v8
    v8 = {
        Scene = if not a1.showScene then
            nil
        else
            React.createElement(
                DisplayBackground,
                {
                    height = a1.height,
                    userId = a1.userId,
                    userThumbnail = a1.userThumbnail,
                    onSceneReady = a1.onSceneReady,
                }
            ),
    }
    local createElement_3 = React.createElement
    v1 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Active = true,
        Selectable = false,
        ZIndex = 3,
    }
    v1[React.Event.InputBegan] = a1.onInputBegan
    v8.InputLayer = createElement_3("Frame", v1)
    v8.Leaders = React.createElement(
        View,
        {tag = "size-full", ZIndex = 4},
        v5
    )
    v8.Pins = React.createElement(
        View,
        {tag = "size-full", ZIndex = 5},
        v3
    )
    v8.Cards = React.createElement(
        View,
        {tag = "size-full", ZIndex = 6},
        v6
    )
    v8.Hint = if not a1.showHint then nil else renderHint(a1)

    return createElement(View, v7, v8)
end