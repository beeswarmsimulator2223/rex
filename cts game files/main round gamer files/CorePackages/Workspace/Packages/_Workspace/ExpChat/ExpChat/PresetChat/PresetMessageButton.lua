-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetMessageButton
-- Decompile time: 6.38 ms

local TweenService = game:GetService("TweenService")
local Parent = script:FindFirstAncestor("ExpChat").Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PresetCooldownContext = require(script.Parent.PresetCooldownContext)
local u27 = ExpChatShared.Flags.FIntPresetChatCooldownLuaMs / 1000

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: Foundation (val), React (val), PresetCooldownContext (val), u27 (val), TweenService (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local Circle = v1.Radius.Circle
    local v2 = React.useContext(PresetCooldownContext)
    local isCooldownActive = false

    if v2 ~= nil then
        isCooldownActive = v2.isCooldownActive
    end

    local endsAt = if v2 == nil then nil else v2.endsAt
    local useCallback = React.useCallback
    local v3 = {a1.onActivated, a1.presetId}
    local v4 = useCallback(
        function() -- Line: 28; upvalues: a1 (val)
            a1.onActivated(a1.presetId)
        end,
        v3
    )
    local u28, u29 = React.useState(nil)
    local u33 = React.useRef(nil)
    local v5 = {u28}
    local v6 = React.useCallback(
        function(a1) -- Line: 35; upvalues: u28 (val), u29 (val); types: a1: userdata
            if u28 == nil and a1 and 0 < a1.AbsoluteSize.X then
                u29(a1.AbsoluteSize)
            end
        end,
        v5
    )
    local v7 = {endsAt, u28}

    React.useEffect(
        function() -- Line: 41; upvalues: endsAt (val), u28 (val), u33 (val), u27 (upval), TweenService (upval)
            if endsAt ~= nil and u28 ~= nil then
                local current = u33.current

                if current == nil then
                    return
                end

                local v1 = endsAt - os.clock()

                if v1 <= 0 then
                    return
                end

                current.Size = UDim2.fromOffset(u28.X * (math.clamp(v1 / u27, 0, 1)), u28.Y)
                local u36 = TweenService:Create(
                    current,
                    TweenInfo.new(v1, Enum.EasingStyle.Linear),
                    {Size = UDim2.fromOffset(0, u28.Y)}
                )

                u36:Play()

                return function() -- Line: 59; upvalues: u36 (val)
                    u36:Cancel()
                    u36:Destroy()
                end
            end
        end,
        v7
    )

    local createElement = React.createElement
    local View = Foundation.View
    v7 = {
        tag = "size-0-800 auto-x radius-circle clip",
        onAbsoluteSizeChanged = v6,
        LayoutOrder = a1.layoutOrder or 0,
        backgroundStyle = v1.Color.ActionStandard.Background,
        onActivated = v4,
        isDisabled = isCooldownActive,
    }
    v7.cursor = {
        radius = UDim.new(0, Circle),
        offset = math.floor(v1.Stroke.Thicker) * 2,
        borderWidth = math.floor(v1.Stroke.Thicker),
    }
    v7.ref = a1.buttonRef

    return createElement(
        View,
        v7,
        {
            CooldownClipFrame = if not isCooldownActive or endsAt == nil or u28 == nil then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        ClipsDescendants = true,
                        BorderSizePixel = 0,
                        ZIndex = 1,
                        ref = u33,
                        Size = UDim2.fromOffset(u28.X, u28.Y),
                    },
                    {
                        CooldownOverlay = React.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                Size = UDim2.new(0, u28.X, 1, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                                BackgroundColor3 = v1.Color.Shift.Shift_400.Color3,
                                BackgroundTransparency = v1.Color.Shift.Shift_400.Transparency,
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
                    textStyle = v1.Color.ActionStandard.Foreground,
                    padding = {
                        left = UDim.new(0, v1.Padding.Medium),
                        right = UDim.new(0, v1.Padding.Medium),
                    },
                }
            ),
        }
    )
end)