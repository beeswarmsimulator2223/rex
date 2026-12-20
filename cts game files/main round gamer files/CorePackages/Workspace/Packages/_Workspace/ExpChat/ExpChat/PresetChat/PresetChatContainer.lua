-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.PresetChatContainer
-- Decompile time: 27.20 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Foundation = require(Parent.Foundation)
local InputType = require(Parent.InputType)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SignalsReact = require(Parent.SignalsReact)
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local Text = Foundation.Text
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local Localization = require(ExpChat.Localization)
local PresetBorderlessGridButton = require(script.Parent.PresetBorderlessGridButton)
local PresetCooldownProvider = require(script.Parent.PresetCooldownProvider)
local PresetMessageButton = require(script.Parent.PresetMessageButton)
local PresetTrayKeyboardSelected = require(ExpChat.Actions.PresetTrayKeyboardSelected)
local Constants = require(ExpChat.PresetChat.Constants)
local setIsPresetTrayOpen = require(script.Parent.Thunks.setIsPresetTrayOpen)
local useOnEmojiActivated = require(script.Parent.useOnEmojiActivated)
local useOnPresetActivated = require(script.Parent.useOnPresetActivated)
local FFlagExpChatPresetChatGamepadEnabled = require(ExpChat.Flags.FFlagExpChatPresetChatGamepadEnabled)
local FFlagExpChatPresetChatTabMemory = require(ExpChat.Flags.FFlagExpChatPresetChatTabMemory)
local FFlagExpChatPresetTrayDismissAnalytics = require(ExpChat.Flags.FFlagExpChatPresetTrayDismissAnalytics)
local FFlagExpChatPresetTrayPresetOnlyDisclaimer = require(ExpChat.Flags.FFlagExpChatPresetTrayPresetOnlyDisclaimer)

return React.memo(function(a1)
    -- Line: 48
    -- upvalues: Foundation (val), GetPresetChatStore (val), useDispatch (val), SignalsReact (val)
    -- upvalues: GetMessagesStore (val), Localization (val), React (val), setIsPresetTrayOpen (val)
    -- upvalues: PresetTrayKeyboardSelected (val), ExpChatShared (val), Constants (val)
    -- upvalues: FFlagExpChatPresetChatTabMemory (val), FFlagExpChatPresetChatGamepadEnabled (val)
    -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (val), InputType (val), UserInputService (val), GuiService (val)
    -- upvalues: GetTransparencyStore (val), useOnPresetActivated (val), useOnEmojiActivated (val)
    -- upvalues: FFlagExpChatPresetTrayPresetOnlyDisclaimer (val)
    -- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (val), PresetBorderlessGridButton (val)
    -- upvalues: PresetMessageButton (val), Text (val), PresetCooldownProvider (val)
    -- types: a1: table
    local categoryGroupId, categoryGroupId_2
    local v1 = Foundation.Hooks.useTokens()
    local u917 = GetPresetChatStore(false)
    local u9 = useDispatch()
    local u13 = SignalsReact.useSignalState(u917.getIsLoading)
    local v2 = SignalsReact.useSignalState(u917.getCategoryGroups)
    local v3 = SignalsReact.useSignalState(GetMessagesStore(false).getCanLocalUserChat)
    local v4 = Localization.useLocalization({footerDescription = "Feature.Chat.PresetChat.Disclaimer"})
    local v5 = {u917}
    local u34 = React.useCallback(
        function() -- Line: 61; upvalues: setIsPresetTrayOpen (upval), u917 (val)
            setIsPresetTrayOpen(u917, false)
        end,
        v5
    )
    local v6 = {u34, u9}
    local v7 = React.useCallback(
        function()
            -- Line: 65
            -- upvalues: u34 (val), u9 (val), PresetTrayKeyboardSelected (upval), ExpChatShared (upval)
            -- upvalues: Constants (upval)
            u34()
            u9(PresetTrayKeyboardSelected())

            ExpChatShared.Analytics:TelemetryLogEvent(
                ExpChatShared.Analytics.ExpChatPresetActionConfig,
                {
                    event_type = Constants.Analytics.EventTypes.Click,
                    component = Constants.Analytics.Components.PresetKeyboardIcon,
                },
                ExpChatShared.Analytics.DefaultStandardizedFields
            )
        end,
        v6
    )
    local u427 = React.useRef(nil)

    if not v2 or not (#v2 > 0) then
        categoryGroupId = ""
    else
        categoryGroupId = v2[1].categoryGroupId

        if not categoryGroupId then
            categoryGroupId = ""
        end
    end

    local v8, u992 = React.useState(categoryGroupId)

    if not FFlagExpChatPresetChatTabMemory then
        categoryGroupId_2 = v8
    else
        local v9 = SignalsReact.useSignalState(u917.getSelectedGroupIndex)
        local v10 = v2 and v2[v9]
        categoryGroupId_2 = if not v10 then categoryGroupId else v10.categoryGroupId
    end

    local v11 = {categoryGroupId, categoryGroupId_2}
    React.useEffect(
        function()
            -- Line: 89
            -- upvalues: FFlagExpChatPresetChatTabMemory (upval), categoryGroupId_2 (ref), categoryGroupId (val)
            -- upvalues: u992 (val)
            if not FFlagExpChatPresetChatTabMemory and categoryGroupId_2 == "" and categoryGroupId ~= "" then
                u992(categoryGroupId)
            end
        end,
        v11
    )

    local u87 = if FFlagExpChatPresetChatGamepadEnabled then
        SignalsReact.useSignalState(u917.getIsTrayOpen)
    else
        if not FFlagExpChatPresetTrayDismissAnalytics then
            nil
        else
            SignalsReact.useSignalState(u917.getIsTrayOpen)
    local v12 = {u87, u13, categoryGroupId_2, u917}

    React.useEffect(
        function()
            -- Line: 99
            -- upvalues: FFlagExpChatPresetTrayDismissAnalytics (upval), u87 (val), u13 (val), categoryGroupId_2 (ref)
            -- upvalues: u917 (val)
            if FFlagExpChatPresetTrayDismissAnalytics and u87 and not u13 and categoryGroupId_2 ~= "" then
                u917.markGroupViewed(categoryGroupId_2)
            end
        end,
        v12
    )

    local u117 = React.useRef(nil)

    local function isValidSelection(a1) -- Line: 107; types: a1: userdata?
        if a1 == nil then
            return false
        end

        local success, err = pcall(function() -- Line: 111; upvalues: a1 (val)
            return a1:IsDescendantOf(game) and a1:FindFirstAncestorOfClass("ScreenGui") ~= nil
        end)

        return success and err
    end

    local v13 = if not FFlagExpChatPresetChatGamepadEnabled then
        {categoryGroupId_2}
    else
        {categoryGroupId_2, u87}

    React.useEffect(
        function()
            -- Line: 118
            -- upvalues: FFlagExpChatPresetChatGamepadEnabled (upval), u87 (val), u427 (val), InputType (upval)
            -- upvalues: UserInputService (upval), u117 (val), GuiService (upval)
            if FFlagExpChatPresetChatGamepadEnabled and not u87 then
                return
            end

            local current = u427.current

            if current == nil
                or (InputType.getInputGroup(UserInputService:GetLastInputType()))
                    ~= InputType.InputTypeConstants.Gamepad then
                return
            end

            if u117.current == nil then
                local SelectedCoreObject = if not FFlagExpChatPresetChatGamepadEnabled then
                    GuiService.SelectedObject
                else
                    GuiService.SelectedCoreObject
                u117.current = SelectedCoreObject
            end

            task.defer(function()
                -- Line: 135
                -- upvalues: current (val), FFlagExpChatPresetChatGamepadEnabled (upval), GuiService (upval)
                local v1
                local u0 = current

                if u0 ~= nil then
                    local success, err = pcall(function() -- Line: 111; upvalues: u0 (val)
                        return u0:IsDescendantOf(game) and u0:FindFirstAncestorOfClass("ScreenGui") ~= nil
                    end)
                    v1 = success and err
                else
                    v1 = false
                end

                if v1 then
                    pcall(function()
                        -- Line: 137
                        -- upvalues: FFlagExpChatPresetChatGamepadEnabled (upval), GuiService (upval), current (upval)
                        if FFlagExpChatPresetChatGamepadEnabled then
                            GuiService.SelectedCoreObject = current
                            return
                        end

                        GuiService.SelectedObject = current
                    end)
                end
            end)
        end,
        v13
    )

    React.useEffect(
        function()
            -- Line: 152
            -- upvalues: GetTransparencyStore (upval), u117 (val), FFlagExpChatPresetChatGamepadEnabled (upval)
            -- upvalues: GuiService (upval)
            local u2 = GetTransparencyStore(false)
            u2.setContextMenuOpen()

            return function()
                -- Line: 155
                -- upvalues: u2 (val), u117 (upval), FFlagExpChatPresetChatGamepadEnabled (upval), GuiService (upval)
                u2.clearContextMenuOpen()

                local current = u117.current
                pcall(function()
                    -- Line: 158
                    -- upvalues: current (val), FFlagExpChatPresetChatGamepadEnabled (upval), GuiService (upval)
                    local v1
                    local u0 = current

                    if u0 ~= nil then
                        local success, err = pcall(function() -- Line: 111; upvalues: u0 (val)
                            return u0:IsDescendantOf(game)
                                and u0:FindFirstAncestorOfClass("ScreenGui") ~= nil
                        end)
                        v1 = success and err
                    else
                        v1 = false
                    end

                    if v1 then
                        if FFlagExpChatPresetChatGamepadEnabled then
                            GuiService.SelectedCoreObject = current
                            return
                        end

                        GuiService.SelectedObject = current

                        return
                    end

                    if FFlagExpChatPresetChatGamepadEnabled then
                        GuiService.SelectedCoreObject = nil
                        return
                    end

                    GuiService.SelectedObject = nil
                end)

                u117.current = nil
            end
        end,
        {}
    )

    v12 = useOnPresetActivated({textChannel = a1.textChannel, closePresetTray = u34})
    v13 = {
        textChannel = a1.textChannel,
        onSendChat = a1.onSendChat,
        onSendGlobalChat = a1.onSendGlobalChat,
        closePresetTray = u34,
    }
    local v14 = useOnEmojiActivated(v13)

    if u13 then
        return (React.createElement(
            Foundation.Text,
            {Text = "Loading presets...", tag = "size-full text-body-medium content-muted"}
        ))
    end

    if v2 and #v2 ~= 0 then
        local Muted, v15, v16, v17, v18, v19
        v13 = nil

        for i, j in v2 do
            if j.categoryGroupId == categoryGroupId_2 then
                v13 = j
                break
            end
        end

        local v20 = {
            LineHeight = 1.4,
            Font = Enum.Font.BuilderSansBold,
            FontSize = v1.FontSize.FontSize_300,
        }
        local v21 = {}
        local v22 = true
        local v23 = not FFlagExpChatPresetTrayPresetOnlyDisclaimer

        if v13 then
            local Text_3, View, contents, createElement_3, createElement_4, createElement_7, name, text, v24, v25,
                v26, v27, v28, v29
            v15 = nil
            v16 = nil

            for k, n in v13.categories, v15, v16 do
                v24 = {}
                contents = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                    n.messages
                else
                    n.contents
                v26 = nil
                v17 = nil

                for m, i5 in contents, v26, v17 do
                    if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint or i5.kind == "Preset" then
                        v23 = true
                    end

                    if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint or i5.kind ~= "Emoji" then
                        v27 = "Msg_" .. i5.presetId
                        createElement_7 = React.createElement
                        v29 = {presetId = i5.presetId}
                        text = if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then
                            i5.value
                        else
                            i5.text
                        v29.text = text
                        v29.layoutOrder = m
                        v29.onActivated = v12
                        v29.buttonRef = if not v22 then nil else u427
                        v24[v27] = (createElement_7(PresetMessageButton, v29))
                    else
                        v27 = "Emoji_" .. i5.emoteId
                        v24[v27] = (React.createElement(
                            PresetBorderlessGridButton,
                            {
                                unicode = i5.unicode,
                                layoutOrder = m,
                                onActivated = v14,
                                buttonRef = if not v22 then nil else u427,
                            }
                        ))
                    end

                    v22 = false
                end

                v25 = "Category_" .. n.categoryId
                createElement_3 = React.createElement
                View = Foundation.View
                v18 = {}
                createElement_4 = React.createElement
                Text_3 = Foundation.Text
                v28 = {LayoutOrder = 1, tag = "size-full-0 auto-y text-align-x-left content-default"}
                name = n.name or n.categoryId
                v28.Text = name
                v28.fontStyle = v20
                v18.Header = createElement_4(Text_3, v28)
                v18.Pills = React.createElement(
                    Foundation.View,
                    {
                        LayoutOrder = 2,
                        tag = "size-full-0 auto-y",
                        layout = {
                            Wraps = true,
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, v1.Padding.Small),
                        },
                    },
                    v24
                )
                v21[v25] = (createElement_3(
                    View,
                    {tag = "col gap-small size-full-0 auto-y", LayoutOrder = k},
                    v18
                ))
            end

            if v23 then
                v21.Footer = React.createElement(
                    Text,
                    {
                        TextWrapped = true,
                        tag = "size-full-0 auto-y text-body-small text-align-x-left content-muted",
                        LayoutOrder = #v13.categories + 1,
                        Text = v4.footerDescription,
                    }
                )
            end
        end

        local v30 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, v1.Padding.XLarge),
                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                }
            ),
        }
        v15 = #v2 > 1
        local v31 = nil
        local v32 = nil

        for i6, i7 in v2, v31, v32 do
            local categoryGroupId_3 = i7.categoryGroupId
            Muted = if categoryGroupId_3 == categoryGroupId_2 then
                v1.Color.Content.Emphasis
            else
                if v15 then v1.Color.Content.Muted else v1.Color.Content.Emphasis
            v18 = {
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(0, 0, 0, 36),
                LayoutOrder = i6,
                Text = i7.name or categoryGroupId_3,
                fontStyle = v1.Typography.LabelMedium,
                textStyle = Muted,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center,
            }

            if v15 then
                function v18.onActivated()
                    -- Line: 315
                    -- upvalues: FFlagExpChatPresetChatTabMemory (upval), u917 (val), i6 (val), u992 (val)
                    -- upvalues: categoryGroupId_3 (val)
                    if FFlagExpChatPresetChatTabMemory then
                        u917.setSelectedGroupIndex(i6)
                        return
                    end

                    u992(categoryGroupId_3)
                end
            end

            v19 = "Tab_" .. categoryGroupId_3
            v30[v19] = (React.createElement(
                Text,
                v18,
                if not v17 or not v15 then
                    nil
                else
                    {
                        Indicator = React.createElement(
                            "Frame",
                            {
                                BorderSizePixel = 0,
                                AnchorPoint = Vector2.new(0.5, 1),
                                Position = UDim2.new(0.5, 0, 1, 0),
                                Size = UDim2.new(1, 0, 0, 2),
                                BackgroundColor3 = v1.Color.Content.Emphasis.Color3,
                            }
                        ),
                    }
            ))
        end

        v16 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalFlex = Enum.UIFlexAlignment.SpaceBetween,
                }
            ),
        }
        v16.Padding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, v1.Padding.Large),
                PaddingRight = UDim.new(0, v1.Padding.Large),
                PaddingTop = UDim.new(0, v1.Padding.XSmall),
            }
        )
        v16.TabsGroup = React.createElement(
            "Frame",
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.XY,
                Size = UDim2.fromScale(0, 0),
            },
            v30
        )
        v16.KeyboardButton = if not v3 or not a1.shouldShowKeyboardButton then
            nil
        else
            React.createElement(
                Foundation.IconButton,
                {
                    LayoutOrder = 2,
                    isCircular = true,
                    isDisabled = false,
                    icon = {name = "keyboard", variant = "Regular"},
                    variant = Foundation.Enums.ButtonVariant.Utility,
                    size = Foundation.Enums.InputSize.Small,
                    onActivated = v7,
                }
            )

        return (React.createElement(
            PresetCooldownProvider,
            {},
            (React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                {
                    RootLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    TabRow = React.createElement(
                        "Frame",
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.fromScale(1, 0),
                        },
                        v16
                    ),
                    TabRowBaseline = React.createElement(
                        "Frame",
                        {
                            LayoutOrder = 2,
                            BorderSizePixel = 0,
                            Size = UDim2.new(1, 0, 0, 1),
                            BackgroundColor3 = v1.Color.Stroke.Default.Color3,
                            BackgroundTransparency = v1.Color.Stroke.Default.Transparency,
                        }
                    ),
                    Scroll = React.createElement(
                        Foundation.ScrollView,
                        {
                            LayoutOrder = 3,
                            tag = "grow size-full-0",
                            scroll = {
                                scrollBarVisibility = Foundation.Enums.ScrollBarVisibility.Always,
                                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                                CanvasSize = UDim2.new(0, 0, 0, 0),
                            },
                        },
                        {
                            Categories = React.createElement(
                                Foundation.View,
                                {
                                    tag = "size-full-0 auto-y",
                                    layout = {
                                        FillDirection = Enum.FillDirection.Vertical,
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        Padding = UDim.new(0, v1.Padding.Large),
                                    },
                                    padding = {
                                        top = UDim.new(0, v1.Padding.Large),
                                        bottom = UDim.new(0, v1.Padding.Large),
                                        left = UDim.new(0, v1.Padding.Large),
                                        right = UDim.new(0, v1.Padding.Large),
                                    },
                                },
                                v21
                            ),
                        }
                    ),
                }
            ))
        ))
    end

    return nil
end)