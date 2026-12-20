-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ExpressionTray.ExpressionPillView
-- Decompile time: 3.94 ms

local TweenService = game:GetService("TweenService")
local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(ChatUIPrimitives.UniversalMessage.Types)

local FFlagExpChatExpressionPillSelectableOnCooldown = require(ChatUIPrimitives.Flags.FFlagExpChatExpressionPillSelectableOnCooldown)

return React.memo(function(a1)
    -- Line: 38
    -- upvalues: Foundation (val), React (val), FFlagExpChatExpressionPillSelectableOnCooldown (val), TweenService (val)
    -- types: a1: table
    local v1
    local v2 = Foundation.Hooks.useTokens()
    local Circle = v2.Radius.Circle
    local cooldownEndsAt = a1.cooldownEndsAt
    local cooldownDurationSeconds = a1.cooldownDurationSeconds
    local v3 = false

    if cooldownEndsAt ~= nil then
        v3 = os.clock() < cooldownEndsAt
    end

    local u17, u18 = React.useState(nil)
    local u22 = React.useRef(nil)
    local v4 = {u17}
    local v5 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u17 (val), u18 (val); types: a1: userdata
            if u17 == nil and a1 and 0 < a1.AbsoluteSize.X then
                u18(a1.AbsoluteSize)
            end
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v6 = {a1.onActivated, a1.content}
    local u36 = useCallback_2(
        function() -- Line: 54; upvalues: a1 (val)
            a1.onActivated(a1.content)
        end,
        v6
    )
    v4 = u36

    if FFlagExpChatExpressionPillSelectableOnCooldown then
        v1 = {cooldownEndsAt, u36}
        v4 = React.useCallback(
            function() -- Line: 62; upvalues: cooldownEndsAt (val), u36 (val)
                if cooldownEndsAt ~= nil and os.clock() < cooldownEndsAt then
                    return
                end

                u36()
            end,
            v1
        )
    end

    v1 = {cooldownEndsAt, u17, cooldownDurationSeconds}
    React.useEffect(
        function()
            -- Line: 70
            -- upvalues: cooldownEndsAt (val), u17 (val), u22 (val), cooldownDurationSeconds (val), TweenService (upval)
            if cooldownEndsAt ~= nil and u17 ~= nil then
                local current = u22.current

                if current == nil then
                    return
                end

                local v1 = cooldownEndsAt - os.clock()

                if v1 <= 0 then
                    return
                end

                current.Size = UDim2.fromOffset(u17.X * (math.clamp(v1 / cooldownDurationSeconds, 0, 1)), u17.Y)
                local u36 = TweenService:Create(
                    current,
                    TweenInfo.new(v1, Enum.EasingStyle.Linear),
                    {Size = UDim2.fromOffset(0, u17.Y)}
                )

                u36:Play()

                return function() -- Line: 88; upvalues: u36 (val)
                    u36:Cancel()
                    u36:Destroy()
                end
            end
        end,
        v1
    )

    local createElement = React.createElement
    local View = Foundation.View
    v1 = {
        tag = "size-0-800 auto-x radius-circle clip",
        onAbsoluteSizeChanged = v5,
        LayoutOrder = a1.layoutOrder or 0,
        backgroundStyle = v2.Color.ActionStandard.Background,
        onActivated = v4,
    }
    v1.isDisabled = if not FFlagExpChatExpressionPillSelectableOnCooldown then v3 else false
    v1.cursor = {
        radius = UDim.new(0, Circle),
        offset = math.floor(v2.Stroke.Thicker) * 2,
        borderWidth = math.floor(v2.Stroke.Thicker),
    }
    v1.ref = a1.buttonRef

    return createElement(
        View,
        v1,
        {
            CooldownClipFrame = if not v3 or cooldownEndsAt == nil or u17 == nil then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        ClipsDescendants = true,
                        BorderSizePixel = 0,
                        ZIndex = 1,
                        ref = u22,
                        Size = UDim2.fromOffset(u17.X, u17.Y),
                    },
                    {
                        CooldownOverlay = React.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                Size = UDim2.new(0, u17.X, 1, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                                BackgroundColor3 = v2.Color.Shift.Shift_400.Color3,
                                BackgroundTransparency = v2.Color.Shift.Shift_400.Transparency,
                            },
                            {
                                UICorner = React.createElement(
                                    "UICorner",
                                    {CornerRadius = UDim.new(0, Circle)}
                                ),
                            }
                        ),
                    }
                ),
            Text = React.createElement(
                Foundation.Text,
                {
                    tag = "size-0-full auto-x text-label-medium",
                    ZIndex = 2,
                    Text = a1.text,
                    textStyle = v2.Color.ActionStandard.Foreground,
                    padding = {
                        left = UDim.new(0, v2.Padding.Medium),
                        right = UDim.new(0, v2.Padding.Medium),
                    },
                }
            ),
        }
    )
end)