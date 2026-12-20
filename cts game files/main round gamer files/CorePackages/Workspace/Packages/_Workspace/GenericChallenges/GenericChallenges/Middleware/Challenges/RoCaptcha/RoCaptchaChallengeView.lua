-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.RoCaptcha.RoCaptchaChallengeView
-- Decompile time: 18.69 ms

local Parent = script:FindFirstAncestor("GenericChallenges").Parent
local RunService = game:GetService("RunService")
local LocalizationService = game:GetService("LocalizationService")
local TextService = game:GetService("TextService")
local React = require(Parent.React)
local InExperienceLocales = require(Parent.InExperienceLocales)
local Foundation = require(Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceRegistry = FocusNavigationUtils.FocusNavigableSurfaceRegistry
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)

game:DefineFastInt("RoCaptchaLoadingStatePaintFrames", 5)

local function DialogContent(a1)
    -- Line: 54
    -- upvalues: useTokens (val), React (val), InExperienceLocales (val), LocalizationService (val), RunService (val)
    -- upvalues: normalizeFontFace (val), TextService (val)
    -- types: a1: table
    local u113
    local v1 = useTokens()
    local v2 = React.useMemo(
        function() -- Line: 58; upvalues: InExperienceLocales (upval), LocalizationService (upval)
            return InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
        end,
        {}
    )
    local u11 = v2:Format("Feature.RoCaptchaChallenge.Title.Challenge")
    local u15 = v2:Format("Feature.RoCaptchaChallenge.Content.JoinChallenge")
    local u19 = v2:Format("Feature.RoCaptchaChallenge.Action.Play")
    local v3 = v2:Format("Feature.RoCaptchaChallenge.Action.Cancel")
    local FastInt = game:GetFastInt("RoCaptchaLoadingStatePaintFrames")
    local useMemo_2 = React.useMemo
    local v4 = {a1.waitForFrame, FastInt}
    local u35 = useMemo_2(
        function() -- Line: 69; upvalues: a1 (val), FastInt (val), RunService (upval)
            return a1.waitForFrame
                or function() -- Line: 71; upvalues: FastInt (upval), RunService (upval)
                    local v1 = FastInt

                    for i = 1, v1 do
                        RunService.Heartbeat:Wait()
                    end
                end
        end,
        v4
    )
    local u39, u40 = React.useState(false)
    local u44 = React.useRef(a1.onJoin)
    u44.current = a1.onJoin
    local u49 = React.useRef(false)
    local u54 = React.useCallback(
        function() -- Line: 87; upvalues: u40 (val)
            u40(true)
        end,
        {}
    )
    local v5 = {u39, u35, FastInt}

    React.useEffect(
        function() -- Line: 94; upvalues: u39 (val), u49 (val), FastInt (val), u44 (val), u35 (val)
            if u39 and not u49.current then
                if FastInt == 0 then
                    u49.current = true
                    u44.current()

                    return
                end

                local u9 = false
                task.spawn(function() -- Line: 105; upvalues: u35 (upval), u9 (ref), u49 (upval), u44 (upval)
                    u35()

                    if not u9 and not u49.current then
                        u49.current = true
                        u44.current()
                    end
                end)

                return function() -- Line: 112; upvalues: u9 (ref)
                    u9 = true
                end
            end
        end,
        v5
    )

    local v6, u67 = React.useState(Vector2.zero)
    local XLarge = v1.Padding.XLarge
    local v7 = XLarge + v1.Padding.Medium
    local v8 = math.min((if not (1 < v6.X) then 390 else v6.X) - v7 * 2, 480)
    local HeadingMedium = v1.Typography.HeadingMedium
    local BodyMedium = v1.Typography.BodyMedium
    local LabelMedium = v1.Typography.LabelMedium
    local useMemo_3 = React.useMemo
    local v9 = {HeadingMedium.Font}
    local u96 = useMemo_3(
        function() -- Line: 140; upvalues: normalizeFontFace (upval), HeadingMedium (val)
            return normalizeFontFace(HeadingMedium.Font)
        end,
        v9
    )
    local useMemo_4 = React.useMemo
    local v10 = {BodyMedium.Font}
    local u102 = useMemo_4(
        function() -- Line: 143; upvalues: normalizeFontFace (upval), BodyMedium (val)
            return normalizeFontFace(BodyMedium.Font)
        end,
        v10
    )
    local useMemo_5 = React.useMemo
    local v11 = {LabelMedium.Font}
    local u108 = useMemo_5(
        function() -- Line: 146; upvalues: normalizeFontFace (upval), LabelMedium (val)
            return normalizeFontFace(LabelMedium.Font)
        end,
        v11
    )
    v10, u113 = React.useState(false)
    local useEffect_2 = React.useEffect
    local v12 = {
        u96,
        u102,
        u108,
        u11,
        u15,
        u19,
        HeadingMedium.FontSize,
        BodyMedium.FontSize,
        LabelMedium.FontSize,
    }

    useEffect_2(
        function()
            -- Line: 160
            -- upvalues: u113 (val), u96 (val), HeadingMedium (val), u11 (val), u102 (val), BodyMedium (val), u15 (val)
            -- upvalues: u108 (val), LabelMedium (val), u19 (val), TextService (upval)
            local u0 = false
            local u2 = {}
            local v1 = {font = u96, size = HeadingMedium.FontSize, text = u11}
            local v2 = {font = u102, size = BodyMedium.FontSize, text = u15}
            local v3 = {font = u108, size = LabelMedium.FontSize, text = u19}
            u2[1] = v1
            u2[2] = v2
            u2[3] = v3

            task.spawn(function() -- Line: 172; upvalues: u2 (val), TextService (upval), u0 (ref), u113 (upval)
                pcall(function() -- Line: 173; upvalues: u2 (upval), TextService (upval)
                    local GetTextBoundsParams

                    for i, j in u2 do
                        if typeof(j.font) == "Font" then
                            GetTextBoundsParams = Instance.new("GetTextBoundsParams")
                            GetTextBoundsParams.Text = j.text
                            GetTextBoundsParams.Font = j.font
                            GetTextBoundsParams.Size = j.size
                            GetTextBoundsParams.Width = 480

                            TextService:GetTextBoundsAsync(GetTextBoundsParams)
                        end
                    end
                end)

                if not u0 then
                    u113(true)
                end
            end)

            task.delay(
                1.5,
                function() -- Line: 162; upvalues: u0 (ref), u113 (upval)
                    if not u0 then
                        u113(true)
                    end
                end
            )

            return function() -- Line: 188; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v12
    )

    local Surface_100 = v1.Color.Surface.Surface_100
    local ActionEmphasis = v1.Color.ActionEmphasis
    local ActionStandard = v1.Color.ActionStandard
    local Size_1000 = v1.Size.Size_1000
    local createElement = React.createElement
    local v13 = {BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.new(1, 0, 0, Size_1000)}
    local v14 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v15 = {
        Size = UDim2.new(0.5, -4, 1, 0),
        BackgroundColor3 = ActionStandard.Background.Color3,
        BackgroundTransparency = if not v10 then 1 else ActionStandard.Background.Transparency,
        AutoButtonColor = true,
        Text = v3,
        TextColor3 = ActionStandard.Foreground.Color3,
        TextTransparency = if not v10 then 1 else 0,
        TextSize = LabelMedium.FontSize,
        FontFace = u108,
        BorderSizePixel = 0,
        LayoutOrder = 1,
    }
    v15[React.Event.Activated] = a1.onAbandon
    v14.CancelButton = createElement_3(
        "TextButton",
        v15,
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v1.Radius.Medium)}
            ),
        }
    )
    local createElement_5 = React.createElement
    v15 = {
        Size = UDim2.new(0.5, -4, 1, 0),
        BackgroundColor3 = ActionEmphasis.Background.Color3,
        BackgroundTransparency = if v10 then if not u39 then ActionEmphasis.Background.Transparency else 0.5 else 1,
        AutoButtonColor = not u39,
        Active = not u39,
        Text = u19,
        TextColor3 = ActionEmphasis.Foreground.Color3,
        TextTransparency = if v10 then if not u39 then 0 else 0.5 else 1,
        TextSize = LabelMedium.FontSize,
        FontFace = u108,
        BorderSizePixel = 0,
        LayoutOrder = 2,
    }

    v15[React.Event.Activated] = function() -- Line: 257; upvalues: u39 (val), u54 (val)
        if not u39 then
            u54()
        end
    end

    v14.JoinButton = createElement_5(
        "TextButton",
        v15,
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v1.Radius.Medium)}
            ),
        }
    )
    local v16 = createElement("Frame", v13, v14)
    local createElement_7 = React.createElement
    local Fragment = React.Fragment
    local v17 = {}
    local createElement_8 = React.createElement
    local v18 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = v1.Color.Common.Backdrop.Color3,
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        ZIndex = 1,
    }

    v18[React.Change.AbsoluteSize] = function(a1) -- Line: 276; upvalues: u67 (val); types: a1: userdata
        u67(a1.AbsoluteSize)
    end

    v17.Backdrop = createElement_8("Frame", v18)
    v17.Card = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.new(0, v8, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Surface_100.Color3,
            BackgroundTransparency = if not v10 then 1 else Surface_100.Transparency,
        },
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v1.Radius.Large)}
            ),
            Stroke = React.createElement(
                "UIStroke",
                {
                    Thickness = 1,
                    Color = v1.Color.Stroke.Default.Color3,
                    Transparency = if not v10 then 1 else v1.Color.Stroke.Default.Transparency,
                }
            ),
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, XLarge),
                    PaddingBottom = UDim.new(0, XLarge),
                    PaddingLeft = UDim.new(0, XLarge),
                    PaddingRight = UDim.new(0, XLarge),
                }
            ),
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0, v1.Padding.Large),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Title = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Text = u11,
                    TextColor3 = v1.Color.Content.Emphasis.Color3,
                    TextTransparency = if not v10 then 1 else 0,
                    TextSize = HeadingMedium.FontSize,
                    FontFace = u96,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
            Body = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    LayoutOrder = 2,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Text = u15,
                    TextColor3 = v1.Color.Content.Default.Color3,
                    TextTransparency = if not v10 then 1 else 0,
                    TextSize = BodyMedium.FontSize,
                    FontFace = u102,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
            Footer = v16,
        }
    )

    return createElement_7(Fragment, nil, v17)
end

return function(a1)
    -- Line: 346
    -- upvalues: React (val), ReactFocusNavigation (val), FoundationProvider (val), ColorMode (val)
    -- upvalues: FocusNavigableSurfaceRegistry (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: DialogContent (val)
    -- types: a1: table
    return React.createElement(
        "ScreenGui",
        {
            DisplayOrder = 200,
            IgnoreGuiInset = true,
            OnTopOfCoreBlur = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        },
        {
            FoundationRoot = React.createElement(
                FoundationProvider,
                {colorMode = ColorMode.Dark},
                {
                    FocusNavigationProvider = React.createElement(
                        ReactFocusNavigation.FocusNavigationContext.Provider,
                        {
                            value = React.useMemo(
                                function() -- Line: 348; upvalues: ReactFocusNavigation (upval)
                                    return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
                                end,
                                {}
                            ),
                        },
                        {
                            FocusNavigationRegistryProvider = React.createElement(
                                FocusNavigableSurfaceRegistry.Provider,
                                nil,
                                {
                                    FocusNavigableSurface = React.createElement(
                                        FocusRoot,
                                        {
                                            isIsolated = true,
                                            isAutoFocusRoot = true,
                                            surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.ModerationOverlay,
                                        },
                                        {
                                            Content = React.createElement(
                                                DialogContent,
                                                {onJoin = a1.onJoin, onAbandon = a1.onAbandon, waitForFrame = a1.waitForFrame}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end