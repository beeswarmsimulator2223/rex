-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiSearchAutocompleteSuggestion
-- Decompile time: 13.42 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local useLocalization = (require(Parent.Localization)).Hooks.useLocalization
local withStyle = UIBlox.Style.withStyle
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local LoadableImage = UIBlox.App.Loading.LoadableImage
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useTokens = Foundation.Hooks.useTokens

return React.memo(function(a1)
    -- Line: 29
    -- upvalues: useTokens (val), React (val), useLocalization (val), UserInputService (val)
    -- upvalues: withSelectionCursorProvider (val), withStyle (val), CursorKind (val), Foundation (val)
    -- upvalues: normalizeFontFace (val), LoadableImage (val)
    -- types: a1: table
    local u2 = useTokens()
    local u5 = a1.isRich == true
    local u11 = 1 < (a1.layoutOrder or 1)
    local Size_1600 = if not u5 then u2.Size.Size_1400 else u2.Size.Size_1600
    local Size_1100 = u2.Size.Size_1100
    local Size_900 = u2.Size.Size_900
    local Size_600 = u2.Size.Size_600
    local u30, u31 = React.useState(false)
    local u34 = useLocalization({category = "Feature.GameBadges.Label.Experience"})
    local v1 = {u30}

    React.useEffect(
        function() -- Line: 42; upvalues: u30 (val), UserInputService (upval), u31 (val)
            if not u30 then
                return
            end

            local u6 = UserInputService.InputEnded:Connect(function() -- Line: 46; upvalues: u31 (upval)
                u31(false)
            end)

            return function() -- Line: 49; upvalues: u6 (val)
                u6:Disconnect()
            end
        end,
        v1
    )

    local function onInputBegan(a1, a2) -- Line: 54; upvalues: u31 (val); types: a1: userdata, a2: userdata
        if a2.UserInputType == Enum.UserInputType.Touch then
            if a2.UserInputState == Enum.UserInputState.Begin then
                u31(true)
            end
        elseif a2.UserInputType == Enum.UserInputType.MouseButton1
            and a2.UserInputState == Enum.UserInputState.Begin then
            u31(true)
        end
    end

    return withSelectionCursorProvider(function(a1_2)
        -- Line: 63
        -- upvalues: withStyle (upval), React (upval), u30 (val), Size_1600 (val), a1 (val), CursorKind (upval)
        -- upvalues: onInputBegan (val), u31 (val), u11 (val), u2 (val), Foundation (upval), Size_600 (val)
        -- upvalues: Size_1100 (val), normalizeFontFace (upval), u5 (val), u34 (val), Size_900 (val)
        -- upvalues: LoadableImage (upval)
        return withStyle(function(a1_3)
            -- Line: 64
            -- upvalues: React (upval), u30 (upval), Size_1600 (upval), a1 (upval), a1_2 (val), CursorKind (upval)
            -- upvalues: onInputBegan (upval), u31 (upval), u11 (upval), u2 (upval), Foundation (upval)
            -- upvalues: Size_600 (upval), Size_1100 (upval), normalizeFontFace (upval), u5 (upval), u34 (upval)
            -- upvalues: Size_900 (upval), LoadableImage (upval)
            local createElement = React.createElement
            local v1 = {Image = ""}
            local Color = if not u30 then
                a1_3.Theme.BackgroundDefault.Color
            else
                a1_3.Theme.BackgroundOnPress.Color
            v1.BackgroundColor3 = Color
            v1.BackgroundTransparency = if not u30 then
                1
            else
                a1_3.Theme.BackgroundOnPress.Transparency
            v1.AutoButtonColor = false
            v1.BorderSizePixel = 0
            v1.ClipsDescendants = false
            v1.Size = UDim2.new(1, 0, 0, Size_1600)
            v1.AutomaticSize = Enum.AutomaticSize.Y
            v1.LayoutOrder = a1.layoutOrder
            v1.Selectable = true
            v1.Active = true
            v1.SelectionImageObject = a1_2(CursorKind.RoundedRectNoInset)

            v1[React.Event.Activated] = function() -- Line: 80; upvalues: a1 (upval)
                if a1.onActivated then
                    a1.onActivated()
                end
            end

            v1[React.Event.InputBegan] = onInputBegan

            v1[React.Event.InputEnded] = function() -- Line: 86; upvalues: u31 (upval)
                u31(false)
            end

            v1[React.Tag] = "data-testid=--sdui-autocomplete-suggestion"
            local v2 = {
                Divider = if not u11 then
                    nil
                else
                    React.createElement(
                        "Frame",
                        {
                            BackgroundColor3 = a1_3.Theme.Divider.Color,
                            BackgroundTransparency = a1_3.Theme.Divider.Transparency,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, u2.Stroke.Standard),
                            [React.Tag] = "data-testid=--sdui-autocomplete-divider",
                        }
                    ),
            }
            local createElement_3 = React.createElement
            local v3 = {
                Position = if not u11 then nil else UDim2.fromOffset(0, u2.Stroke.Standard),
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                [React.Tag] = "data-testid=--sdui-autocomplete-container",
            }
            local v4 = {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 9),
                    }
                ),
            }
            v4.LeftSpacing = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    Size = UDim2.new(0, 0, 0, Size_1600),
                }
            )
            v4.SearchIcon = React.createElement(
                Foundation.Icon,
                {
                    name = "magnifying-glass",
                    LayoutOrder = 2,
                    testId = "--sdui-autocomplete-search-icon",
                    size = Size_600,
                    style = {
                        Color3 = a1_3.Theme.IconDefault.Color,
                        Transparency = a1_3.Theme.IconDefault.Transparency,
                    },
                }
            )
            v4.Content = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 3,
                    Size = UDim2.new(1, -(Size_600 + Size_1100 + 36 + u2.Padding.Small), 1, 0),
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, 5),
                        }
                    ),
                    Title = React.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            LayoutOrder = 1,
                            Size = UDim2.new(1, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Text = a1.title,
                            FontFace = normalizeFontFace(a1_3.Tokens.Typography.BodyLarge.Font),
                            TextSize = a1_3.Font.BaseSize * a1_3.Font.Body.RelativeSize,
                            TextColor3 = a1_3.Theme.TextDefault.Color,
                            TextTransparency = a1_3.Theme.TextDefault.Transparency,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Top,
                            TextWrapped = true,
                            [React.Tag] = "data-testid=--sdui-autocomplete-title",
                        }
                    ),
                    Category = if not u5 then
                        nil
                    else
                        React.createElement(
                            "TextLabel",
                            {
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0,
                                LayoutOrder = 2,
                                Size = UDim2.new(1, 0, 0, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                                Text = u34.category,
                                FontFace = normalizeFontFace(a1_3.Tokens.Typography.BodySmall.Font),
                                TextSize = a1_3.Font.BaseSize * a1_3.Font.CaptionBody.RelativeSize,
                                TextColor3 = a1_3.Theme.TextMuted.Color,
                                TextTransparency = a1_3.Theme.TextMuted.Transparency,
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextYAlignment = Enum.TextYAlignment.Top,
                                TextWrapped = true,
                                [React.Tag] = "data-testid=--sdui-autocomplete-category",
                            }
                        ),
                }
            )
            v4.RichIcon = if not u5 or a1.richIcon == nil then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        Size = UDim2.fromOffset(Size_1100, Size_1100),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        LayoutOrder = 4,
                        [React.Tag] = "data-testid=--sdui-autocomplete-rich-icon-container",
                    },
                    {
                        Shadow = React.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                ZIndex = 10,
                                Size = UDim2.fromOffset(Size_900, Size_900),
                                Position = UDim2.fromOffset(u2.Size.Size_200, 0),
                                BackgroundColor3 = a1_3.Theme.BackgroundOnHover.Color,
                                BackgroundTransparency = a1_3.Theme.BackgroundOnHover.Transparency,
                            }
                        ),
                        Border = React.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                ZIndex = 11,
                                Size = UDim2.fromOffset(Size_900, Size_900),
                                Position = UDim2.fromOffset(u2.Size.Size_50, u2.Size.Size_150),
                                BackgroundColor3 = a1_3.Theme.BackgroundDefault.Color,
                                BackgroundTransparency = a1_3.Theme.BackgroundDefault.Transparency,
                            }
                        ),
                        GameIcon = React.createElement(
                            LoadableImage,
                            {
                                BackgroundTransparency = 1,
                                useShimmerAnimationWhileLoading = true,
                                ZIndex = 12,
                                Size = UDim2.fromOffset(Size_900, Size_900),
                                Position = UDim2.fromOffset(0, u2.Size.Size_200),
                                Image = a1.richIcon,
                            }
                        ),
                    }
                )
            v2.Container = createElement_3("Frame", v3, v4)

            return createElement("ImageButton", v1, v2)
        end)
    end)
end)