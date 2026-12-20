-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.ShopGlobalIcon
-- Decompile time: 24.91 ms

local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableExperienceShopGlobalIcon = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local FFlagEnableShopIconTelemetry = require(InExperienceShop.Flags.FFlagEnableShopIconTelemetry)
local FFlagEnableFreeTrialBlueDot = require(InExperienceShop.Flags.FFlagEnableFreeTrialBlueDot)
local FFlagOfferNotifyOnGlobalIcon = SharedFlags.FFlagOfferNotifyOnGlobalIcon
local FFlagEnableAnyFreeTrialToolTip = require(InExperienceShop.Flags.FFlagEnableAnyFreeTrialToolTip)
local u47 = game:DefineFastInt("ShopGlobalIconAnimGracePeriodMs", 3000)
local GetShopGlobalIconStore = require(InExperienceShop.Stores.GetShopGlobalIconStore)
local FFlagExperienceShopNewIconography = require(InExperienceShop.Flags.FFlagExperienceShopNewIconography)
local useTokens = Foundation.Hooks.useTokens
local IconName = Foundation.Enums.IconName
local IconVariant = Foundation.Enums.IconVariant
local u63 = if not FFlagExperienceShopNewIconography then 0.2 else 0.23
local u66 = if not FFlagExperienceShopNewIconography then 0.2 else 0.23
local u71 = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local u76 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
local u81 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local u86 = TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In)
local u87 = nil

if not game:IsLoaded() then
    local u95 = nil
    u95 = (game.Loaded:Connect(function() -- Line: 46; upvalues: u87 (ref), u95 (ref)
        u87 = tick()
        u95:Disconnect()
    end))
else
    u87 = tick()
end

return function(a1)
    -- Line: 67
    -- upvalues: FFlagEnableExperienceShopGlobalIcon (val), useTokens (val), FFlagOfferNotifyOnGlobalIcon (val)
    -- upvalues: FFlagEnableAnyFreeTrialToolTip (val), GetShopGlobalIconStore (val), React (val), u47 (val), u87 (ref)
    -- upvalues: TweenService (val), u71 (val), u81 (val), u86 (val), u76 (val), FFlagEnableFreeTrialBlueDot (val)
    -- upvalues: InExperienceShop (val), FFlagEnableShopIconTelemetry (val), RunService (val), Parent (val)
    -- upvalues: Foundation (val), FFlagExperienceShopNewIconography (val), IconName (val), IconVariant (val), u66 (val)
    -- upvalues: u63 (val)
    -- types: a1: table
    local v1

    if not FFlagEnableExperienceShopGlobalIcon then
        return nil
    end

    local v2 = useTokens()
    local buttonSize = a1.buttonSize
    local v3 = a1.leftGap or 0
    local setIconInstance = if FFlagOfferNotifyOnGlobalIcon then
        GetShopGlobalIconStore(false).setIconInstance
    else
        if not FFlagEnableAnyFreeTrialToolTip then nil else GetShopGlobalIconStore(false).setIconInstance
    local v4, u19 = React.useState(0)
    local v5, u24 = React.useState(0)
    local v6, u29 = React.useState(false)
    local u33 = React.useRef(nil)
    local u37 = React.useRef(nil)
    local u41 = React.useRef(nil)
    local u45 = React.useRef(nil)
    local u49 = React.useRef(nil)
    local u53 = React.useRef(nil)
    local u57 = React.useRef(nil)
    local u61 = React.useRef(nil)
    local u65 = React.useRef(nil)
    local u69 = React.useRef(nil)
    local u73 = React.useRef(nil)
    local u79 = React.useRef(a1.hidden)
    u79.current = a1.hidden
    local v7 = {buttonSize}

    React.useEffect(
        function()
            -- Line: 104
            -- upvalues: u57 (val), u61 (val), u19 (val), u24 (val), u41 (val), u45 (val), u33 (val), u37 (val)
            -- upvalues: u49 (val), u53 (val), buttonSize (val), u29 (val), u47 (upval), u87 (upval)
            -- upvalues: TweenService (upval), u71 (upval), u81 (upval), u86 (upval), u76 (upval), u65 (val), u69 (val)
            -- upvalues: u73 (val), u79 (val)
            local NumberValue = Instance.new("NumberValue")
            NumberValue.Value = 0
            u57.current = NumberValue
            local NumberValue_2 = Instance.new("NumberValue")
            NumberValue_2.Value = 0
            u61.current = NumberValue_2
            local u17 = (NumberValue:GetPropertyChangedSignal("Value")):Connect(function()
                -- Line: 113
                -- upvalues: u19 (upval), NumberValue (val)
                u19(NumberValue.Value)
            end)
            local u25 = (NumberValue_2:GetPropertyChangedSignal("Value")):Connect(function()
                -- Line: 116
                -- upvalues: u24 (upval), NumberValue_2 (val)
                u24(NumberValue_2.Value)
            end)

            local function stopAllAnimations()
                -- Line: 120
                -- upvalues: u41 (upval), u45 (upval), u33 (upval), u37 (upval), u49 (upval), u53 (upval)
                if u41.current then
                    u41.current:Disconnect()

                    u41.current = nil
                end

                if u45.current then
                    u45.current:Disconnect()

                    u45.current = nil
                end

                if u33.current then
                    u33.current:Cancel()

                    u33.current = nil
                end

                if u37.current then
                    u37.current:Cancel()

                    u37.current = nil
                end

                if u49.current then
                    task.cancel(u49.current)

                    u49.current = nil
                end

                if u53.current then
                    task.cancel(u53.current)

                    u53.current = nil
                end
            end

            local function showImmediate()
                -- Line: 147
                -- upvalues: NumberValue (val), buttonSize (upval), NumberValue_2 (val), u19 (upval), u24 (upval)
                -- upvalues: u29 (upval)
                NumberValue.Value = buttonSize
                NumberValue_2.Value = 1

                u19(buttonSize)
                u24(1)
                u29(true)
            end

            local function showAnimated()
                -- Line: 155
                -- upvalues: stopAllAnimations (val), u47 (upval), u87 (upval), NumberValue (val), buttonSize (upval)
                -- upvalues: NumberValue_2 (val), u19 (upval), u24 (upval), u29 (upval), TweenService (upval)
                -- upvalues: u71 (upval), u33 (upval), u49 (upval), u81 (upval), u37 (upval)
                local v1
                stopAllAnimations()

                local v2 = u47

                if not (v2 > 0) then
                    NumberValue.Value = 0
                    NumberValue_2.Value = 0

                    u29(false)

                    v1 = TweenService:Create(
                        NumberValue,
                        u71,
                        {Value = buttonSize}
                    )
                    u33.current = v1

                    v1:Play()

                    u49.current = task.delay(
                        0.2,
                        function()
                            -- Line: 175
                            -- upvalues: u49 (upval), u29 (upval), TweenService (upval), NumberValue_2 (upval)
                            -- upvalues: u81 (upval), u37 (upval)
                            u49.current = nil
                            u29(true)

                            local v1 = TweenService:Create(
                                NumberValue_2,
                                u81,
                                {Value = 1}
                            )
                            u37.current = v1

                            v1:Play()
                        end
                    )

                    return
                end

                v1 = u87 and tick() - u87

                if v1 ~= nil and not (v1 < v2 / 1000) then
                    NumberValue.Value = 0
                    NumberValue_2.Value = 0

                    u29(false)

                    v1 = TweenService:Create(
                        NumberValue,
                        u71,
                        {Value = buttonSize}
                    )
                    u33.current = v1

                    v1:Play()

                    u49.current = task.delay(
                        0.2,
                        function()
                            -- Line: 175
                            -- upvalues: u49 (upval), u29 (upval), TweenService (upval), NumberValue_2 (upval)
                            -- upvalues: u81 (upval), u37 (upval)
                            u49.current = nil
                            u29(true)

                            local v1 = TweenService:Create(
                                NumberValue_2,
                                u81,
                                {Value = 1}
                            )
                            u37.current = v1

                            v1:Play()
                        end
                    )

                    return
                end

                NumberValue.Value = buttonSize
                NumberValue_2.Value = 1

                u19(buttonSize)
                u24(1)
                u29(true)
            end

            u65.current = showAnimated

            function u69.current()
                -- Line: 184
                -- upvalues: stopAllAnimations (val), TweenService (upval), NumberValue_2 (val), u86 (upval)
                -- upvalues: u37 (upval), u41 (upval), u29 (upval), u49 (upval), NumberValue (val), u76 (upval)
                -- upvalues: u33 (upval), u45 (upval), u53 (upval), u65 (upval)
                stopAllAnimations()

                local v1 = TweenService:Create(
                    NumberValue_2,
                    u86,
                    {Value = 0}
                )
                u37.current = v1
                u41.current = v1.Completed:Connect(function(a1) -- Line: 189; upvalues: u41 (upval), u29 (upval)
                    if a1 ~= Enum.PlaybackState.Completed then
                        return
                    end

                    u41.current = nil
                    u29(false)
                end)

                v1:Play()

                u49.current = task.delay(
                    0.2,
                    function()
                        -- Line: 198
                        -- upvalues: u49 (upval), TweenService (upval), NumberValue (upval), u76 (upval), u33 (upval)
                        -- upvalues: u45 (upval), u53 (upval), u65 (upval)
                        u49.current = nil
                        local v1 = TweenService:Create(
                            NumberValue,
                            u76,
                            {Value = 0}
                        )
                        u33.current = v1
                        u45.current = v1.Completed:Connect(function(a1)
                            -- Line: 202
                            -- upvalues: u45 (upval), u53 (upval), u65 (upval)
                            if a1 ~= Enum.PlaybackState.Completed then
                                return
                            end

                            u45.current = nil
                            u53.current = task.delay(
                                1.5,
                                function() -- Line: 207; upvalues: u53 (upval), u65 (upval)
                                    u53.current = nil

                                    if u65.current then
                                        u65.current()
                                    end
                                end
                            )
                        end)

                        v1:Play()
                    end
                )
            end

            u73.current = stopAllAnimations

            if not u79.current then
                showAnimated()
            end

            return function()
                -- Line: 229
                -- upvalues: stopAllAnimations (val), u17 (val), u25 (val), NumberValue (val), NumberValue_2 (val)
                -- upvalues: u57 (upval), u61 (upval)
                stopAllAnimations()
                u17:Disconnect()
                u25:Disconnect()
                NumberValue:Destroy()
                NumberValue_2:Destroy()

                u57.current = nil
                u61.current = nil
            end
        end,
        v7
    )

    local u92 = React.useRef(false)
    local useEffect_2 = React.useEffect
    local v8 = {a1.hidden, buttonSize}

    useEffect_2(
        function()
            -- Line: 241
            -- upvalues: a1 (val), u92 (val), u57 (val), u61 (val), u73 (val), u29 (val), buttonSize (val)
            if a1.hidden == nil then
                return
            end

            if not u92.current then
                u92.current = true
                return
            end

            local current = u57.current
            local current_2 = u61.current

            if current and current_2 then
                if u73.current then
                    u73.current()
                end

                if a1.hidden then
                    current.Value = 0
                    current_2.Value = 0

                    u29(false)

                    return
                end

                current.Value = buttonSize
                current_2.Value = 1

                u29(true)
            end
        end,
        v8
    )

    local useEffect_3 = React.useEffect
    v8 = {a1.onAreaChanged}

    useEffect_3(
        function() -- Line: 283; upvalues: a1 (val)
            return function() -- Line: 284; upvalues: a1 (upval)
                if a1.onAreaChanged then
                    a1.onAreaChanged("experience-shop-icon", Vector2.zero, Vector2.zero)
                end
            end
        end,
        v8
    )

    local function reportArea(a1_2) -- Line: 291; upvalues: a1 (val)
        if not a1.onAreaChanged then
            return
        end

        if a1.hidden then
            a1.onAreaChanged("experience-shop-icon", Vector2.zero, Vector2.zero)
            return
        end

        a1.onAreaChanged("experience-shop-icon", a1_2.AbsolutePosition, a1_2.AbsoluteSize)
    end

    local createElement = React.createElement
    local v9 = {
        Size = UDim2.fromOffset((if buttonSize ~= 0 then v4 / buttonSize * v3 else 0) + v4, buttonSize),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = a1.layoutOrder,
        [React.Change.AbsolutePosition] = reportArea,
        [React.Change.AbsoluteSize] = reportArea,
    }
    local v10 = {}

    if not v6 then
        v1 = nil
    else
        local v11, v12
        local createElement_2 = React.createElement
        local View = Foundation.View
        local v13 = {
            ref = setIconInstance,
            Size = UDim2.fromOffset(buttonSize, buttonSize),
            AnchorPoint = Vector2.new(0.5, 0.5),
        }
        v13.Position = UDim2.new(1, -buttonSize / 2, 0.5, 0)
        v13.cornerRadius = UDim.new(1, 0)
        v13.backgroundStyle = v2.Color.OverMedia.OverMedia_0

        function v13.onActivated()
            -- Line: 305
            -- upvalues: FFlagEnableFreeTrialBlueDot (upval), InExperienceShop (upval)
            -- upvalues: FFlagEnableShopIconTelemetry (upval), RunService (upval), Parent (upval), a1 (val)
            if FFlagEnableFreeTrialBlueDot then
                local submitFreeTrialBlueDot = require(InExperienceShop.submitFreeTrialBlueDot)

                if submitFreeTrialBlueDot.isShopIconBlueDotShowing(false) then
                    submitFreeTrialBlueDot.reportActivated()
                end
            end

            if FFlagEnableShopIconTelemetry and not RunService:IsStudio() then
                local LoggingProtocol = require(Parent.LoggingProtocol)
                LoggingProtocol.default:logRobloxTelemetryEvent(
                    require(InExperienceShop.Events.ShopIconClickEvent),
                    {
                        LoggingProtocol.StandardizedFields.addPlaceId,
                        LoggingProtocol.StandardizedFields.addUniverseId,
                    },
                    {}
                )
            end

            if a1.onActivated then
                a1.onActivated()
            end
        end

        v13.scale = v5
        local v14 = {}

        if FFlagExperienceShopNewIconography then
            local createElement_3 = React.createElement
            local Icon = Foundation.Icon
            v12 = {ZIndex = 1, name = IconName.ShoppingBasket, size = buttonSize * 0.55}
            local Filled = if not a1.isActive then IconVariant.Regular else IconVariant.Filled
            v12.variant = Filled
            v12.style = v2.Color.Content.Emphasis
            v12.Position = UDim2.fromScale(0.5, 0.5)
            v12.AnchorPoint = Vector2.new(0.5, 0.5)
            v11 = createElement_3(Icon, v12)
        elseif a1.icon == nil then
            local createElement_6 = React.createElement
            local Icon_2 = Foundation.Icon
            v12 = {ZIndex = 1, name = IconName.BuildingStore, size = buttonSize * 0.55}
            local Filled_2 = if not a1.isActive then IconVariant.Regular else IconVariant.Filled
            v12.variant = Filled_2
            v12.style = v2.Color.Content.Emphasis
            v12.Position = UDim2.fromScale(0.5, 0.5)
            v12.AnchorPoint = Vector2.new(0.5, 0.5)
            v11 = createElement_6(Icon_2, v12)
        else
            v11 = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.fromScale(1, 1)},
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                    CustomIcon = a1.icon,
                }
            )
        end

        v14.Icon = v11
        v11 = a1.showStatusIndicator
            and React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    Size = UDim2.fromOffset(8, 8),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(u66 + 0.5, 1 - (u63 + 0.5)),
                    BackgroundColor3 = v2.Color.System.Emphasis.Color3,
                    BackgroundTransparency = v2.Color.System.Emphasis.Transparency,
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(1, 0)}
                    ),
                    UIStroke = React.createElement(
                        "UIStroke",
                        {
                            Thickness = 2,
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                            Color = v2.Color.OverMedia.OverMedia_0.Color3,
                            Transparency = v2.Color.OverMedia.OverMedia_0.Transparency,
                        }
                    ),
                }
            )
            or nil
        v14.StatusIndicator = v11
        v1 = createElement_2(View, v13, v14) or nil
    end

    v10.Button = v1

    return createElement("Frame", v9, v10)
end