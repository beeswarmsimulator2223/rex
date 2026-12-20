-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.Denied.DeniedChallengeView
-- Decompile time: 14.34 ms

local Parent = script:FindFirstAncestor("GenericChallenges").Parent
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
local DeniedPrompt = require(script.Parent.DeniedMetadata).DeniedPrompt
local u47 = {
    [DeniedPrompt.WasmGameJoinRedirect] = {
        title = "Feature.Denied.Denied.Wasm.GameJoin.Header",
        body = "Feature.Denied.Denied.Wasm.GameJoin.Body",
    },
}
u47[DeniedPrompt.WasmInExpDeny] = {
    title = "Feature.Denied.Denied.Wasm.InExperienceFeature.Header",
    body = "Feature.Denied.Denied.Wasm.InExperienceFeature.Body",
}

local function getCopy(a1, a2) -- Line: 50; upvalues: u47 (val); types: a1: string?
    local v1 = if not a1 then nil else u47[a1]

    if v1 then
        return {title = a2:Format(v1.title), body = a2:Format(v1.body)}
    end

    return {
        title = a2:Format("Feature.Denied.Denied.Header"),
        body = a2:Format("Feature.Denied.Denied.Body"),
    }
end

local function DialogContent(a1)
    -- Line: 71
    -- upvalues: useTokens (val), React (val), InExperienceLocales (val), LocalizationService (val), getCopy (val)
    -- upvalues: normalizeFontFace (val), TextService (val)
    -- types: a1: table
    local u68
    local v1 = useTokens()
    local v2 = React.useMemo(
        function() -- Line: 74; upvalues: InExperienceLocales (upval), LocalizationService (upval)
            return InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
        end,
        {}
    )
    local v3 = getCopy(a1.prompt, v2)
    local title = v3.title
    local body = v3.body
    local u17 = v2:Format("Feature.Denied.Denied.Action")
    local v4, u22 = React.useState(Vector2.zero)
    local XLarge = v1.Padding.XLarge
    local v5 = XLarge + v1.Padding.Medium
    local v6 = math.min((if not (1 < v4.X) then 390 else v4.X) - v5 * 2, 480)
    local HeadingMedium = v1.Typography.HeadingMedium
    local BodyMedium = v1.Typography.BodyMedium
    local LabelMedium = v1.Typography.LabelMedium
    local useMemo_2 = React.useMemo
    local v7 = {HeadingMedium.Font}
    local u51 = useMemo_2(
        function() -- Line: 97; upvalues: normalizeFontFace (upval), HeadingMedium (val)
            return normalizeFontFace(HeadingMedium.Font)
        end,
        v7
    )
    local useMemo_3 = React.useMemo
    local v8 = {BodyMedium.Font}
    local u57 = useMemo_3(
        function() -- Line: 100; upvalues: normalizeFontFace (upval), BodyMedium (val)
            return normalizeFontFace(BodyMedium.Font)
        end,
        v8
    )
    local useMemo_4 = React.useMemo
    local v9 = {LabelMedium.Font}
    local u63 = useMemo_4(
        function() -- Line: 103; upvalues: normalizeFontFace (upval), LabelMedium (val)
            return normalizeFontFace(LabelMedium.Font)
        end,
        v9
    )
    v8, u68 = React.useState(false)
    local useEffect = React.useEffect
    local v10 = {
        u51,
        u57,
        u63,
        title,
        body,
        u17,
        HeadingMedium.FontSize,
        BodyMedium.FontSize,
        LabelMedium.FontSize,
    }

    useEffect(
        function()
            -- Line: 112
            -- upvalues: u68 (val), u51 (val), HeadingMedium (val), title (val), u57 (val), BodyMedium (val), body (val)
            -- upvalues: u63 (val), LabelMedium (val), u17 (val), TextService (upval)
            local u0 = false
            local u2 = {}
            local v1 = {font = u51, size = HeadingMedium.FontSize, text = title}
            local v2 = {font = u57, size = BodyMedium.FontSize, text = body}
            local v3 = {font = u63, size = LabelMedium.FontSize, text = u17}
            u2[1] = v1
            u2[2] = v2
            u2[3] = v3

            task.spawn(function() -- Line: 124; upvalues: u2 (val), TextService (upval), u0 (ref), u68 (upval)
                pcall(function() -- Line: 125; upvalues: u2 (upval), TextService (upval)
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
                    u68(true)
                end
            end)

            task.delay(
                1.5,
                function() -- Line: 114; upvalues: u0 (ref), u68 (upval)
                    if not u0 then
                        u68(true)
                    end
                end
            )

            return function() -- Line: 140; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v10
    )

    local Surface_100 = v1.Color.Surface.Surface_100
    local ActionEmphasis = v1.Color.ActionEmphasis
    local createElement = React.createElement
    local v11 = {
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, v1.Size.Size_1000),
    }
    local v12 = {}
    local createElement_2 = React.createElement
    local v13 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ActionEmphasis.Background.Color3,
        BackgroundTransparency = if not v8 then 1 else ActionEmphasis.Background.Transparency,
        AutoButtonColor = true,
        Text = u17,
        TextColor3 = ActionEmphasis.Foreground.Color3,
        TextTransparency = if not v8 then 1 else 0,
        TextSize = LabelMedium.FontSize,
        FontFace = u63,
        BorderSizePixel = 0,
    }
    v13[React.Event.Activated] = a1.onAcknowledge
    v12.OkButton = createElement_2(
        "TextButton",
        v13,
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, v1.Radius.Medium)}
            ),
        }
    )
    v10 = createElement("Frame", v11, v12)
    local createElement_4 = React.createElement
    local Fragment = React.Fragment
    local v14 = {}
    local createElement_5 = React.createElement
    local v15 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = v1.Color.Common.Backdrop.Color3,
        BackgroundTransparency = if not a1.opaqueBackdrop then v1.Color.Common.Backdrop.Transparency else 0,
        BorderSizePixel = 0,
        ZIndex = 1,
    }

    v15[React.Change.AbsoluteSize] = function(a1) -- Line: 189; upvalues: u22 (val); types: a1: userdata
        u22(a1.AbsoluteSize)
    end

    v14.Backdrop = createElement_5("Frame", v15)
    v14.Card = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.new(0, v6, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Surface_100.Color3,
            BackgroundTransparency = if not v8 then 1 else Surface_100.Transparency,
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
                    Transparency = if not v8 then 1 else v1.Color.Stroke.Default.Transparency,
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
                    Text = title,
                    TextColor3 = v1.Color.Content.Emphasis.Color3,
                    TextTransparency = if not v8 then 1 else 0,
                    TextSize = HeadingMedium.FontSize,
                    FontFace = u51,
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
                    Text = body,
                    TextColor3 = v1.Color.Content.Default.Color3,
                    TextTransparency = if not v8 then 1 else 0,
                    TextSize = BodyMedium.FontSize,
                    FontFace = u57,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }
            ),
            Footer = v10,
        }
    )

    return createElement_4(Fragment, nil, v14)
end

return function(a1)
    -- Line: 256
    -- upvalues: React (val), ReactFocusNavigation (val), FoundationProvider (val), ColorMode (val)
    -- upvalues: FocusNavigableSurfaceRegistry (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: DialogContent (val)
    -- types: a1: table
    local u5 = React.useMemo(
        function() -- Line: 258; upvalues: ReactFocusNavigation (upval)
            return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
        end,
        {}
    )
    local v1 = {u5}

    React.useEffect(
        function() -- Line: 264; upvalues: u5 (val)
            return function() -- Line: 265; upvalues: u5 (upval)
                u5:teardown()
            end
        end,
        v1
    )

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
                        {value = u5},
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
                                                {prompt = a1.prompt, onAcknowledge = a1.onAcknowledge, opaqueBackdrop = a1.opaqueBackdrop}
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