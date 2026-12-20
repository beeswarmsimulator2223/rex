-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ToastNotification.ToastNotification.Components.ToastNotificationSnoozeMenu
-- Decompile time: 29.46 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local ReactRoblox = require(Parent.ReactRoblox)
local dependencies = require(Parent_2.dependencies)
local NotificationTypeEnum = (require(Parent_2.type)).NotificationTypeEnum
local ShowNotificationSnoozeMenuSignal = require(Parent_2.Signals).ShowNotificationSnoozeMenuSignal
local DismissNotificationSnoozeMenuSignal = require(Parent_2.Signals).DismissNotificationSnoozeMenuSignal
local NotificationSnoozeMenuVisibleSignal = require(Parent_2.Signals).NotificationSnoozeMenuVisibleSignal
local default = require(Parent_2.ToastNotificationSnoozeManager).default
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Cryo = dependencies.Cryo
local Localization = dependencies.Localization
local React = dependencies.React
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local useLocalization = Localization.Hooks.useLocalization
local Colors = UIBlox.App.Style.Colors
local Interactable = UIBlox.Core.Control.Interactable
local useCursor = UIBlox.App.SelectionCursor.useCursor
local useStyle = UIBlox.Core.Style.useStyle
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FocusRoot = FocusNavigationUtils.FocusRoot
local InputHandlers = require(Parent.InputHandlers)

require(Parent.ReactFocusNavigation)

local FFlagEnableAppChatSnoozeMenuFocus = require(Parent.SharedFlags).FFlagEnableAppChatSnoozeMenuFocus
local GetFFlagAppChatInExpToastSnoozeMenuDismissFix = require(Parent.SharedFlags).GetFFlagAppChatInExpToastSnoozeMenuDismissFix
local u81 = game:DefineFastFlag("SnoozeMenuTextXAlignment", false)
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local u86 = {}
u86[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
u86[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local u94 = {}
local ChatNewMessage = NotificationTypeEnum.ChatNewMessage
u94[ChatNewMessage] = if not UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() then
    "Feature.Squads.Label.Party"
else
    "CommonUI.Features.Label.Chat"
local u111 = {
    {textKey = "fifteenMinutes", durationMinutes = 15},
    {textKey = "fourHours", durationMinutes = 240},
    {textKey = "oneDay", durationMinutes = 1440},
    {textKey = "untilITurnItBackOn", durationMinutes = -1},
}

return function()
    -- Line: 79
    -- upvalues: useStyle (val), useTokens (val), useLocalization (val), Cryo (val), u94 (val), React (val)
    -- upvalues: ShowNotificationSnoozeMenuSignal (val), GetFFlagAppChatInExpToastSnoozeMenuDismissFix (val)
    -- upvalues: DismissNotificationSnoozeMenuSignal (val), FFlagEnableAppChatSnoozeMenuFocus (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), NotificationSnoozeMenuVisibleSignal (val)
    -- upvalues: useCursor (val), u111 (ref), FFlagKeepSideSheetOpenBesideMenu (val), normalizeFontFace (val)
    -- upvalues: Colors (val), default (val), Interactable (val), FocusRoot (val), u86 (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), u81 (val), Roact (val), ReactRoblox (val)
    local v1
    local u1 = useStyle()
    local u3 = useTokens()
    local u11 = useLocalization(
        (Cryo.Dictionary.union(
            u94,
            {
                fifteenMinutes = "Feature.Notifications.Action.SnoozeFifteenMinutes",
                fourHours = "Feature.Notifications.Action.SnoozeFourHours",
                oneDay = "Feature.Notifications.Action.SnoozeOneDay",
                oneHour = "Feature.Notifications.Action.SnoozeOneHour",
                untilITurnItBackOn = "Feature.Notifications.Action.UntilITurnItBackOn",
                snoozeFeedback = "Feature.Notifications.Heading.SnoozeFeedback",
            }
        ))
    )
    local u15, u16 = React.useState(false)
    local u20, u21 = React.useState({})
    local v2 = {u16}
    local u27 = React.useCallback(
        function() -- Line: 94; upvalues: u16 (val)
            u16(false)
        end,
        v2
    )
    local v3 = {u16}

    React.useEffect(
        function()
            -- Line: 98
            -- upvalues: ShowNotificationSnoozeMenuSignal (upval), u21 (val), u16 (val)
            -- upvalues: GetFFlagAppChatInExpToastSnoozeMenuDismissFix (upval)
            -- upvalues: DismissNotificationSnoozeMenuSignal (upval), u27 (val)
            local u6 = ShowNotificationSnoozeMenuSignal:connect(function(a1)
                -- Line: 100
                -- upvalues: u21 (upval), u16 (upval)
                -- types: a1: table
                u21(a1)
                u16(true)
            end)
            local u15 = nil

            if GetFFlagAppChatInExpToastSnoozeMenuDismissFix() then
                u15 = DismissNotificationSnoozeMenuSignal:connect(function() -- Line: 113; upvalues: u27 (upval)
                    u27()
                end)
            end

            return function()
                -- Line: 118
                -- upvalues: u6 (ref), GetFFlagAppChatInExpToastSnoozeMenuDismissFix (upval), u15 (ref)
                u6:disconnect()

                if GetFFlagAppChatInExpToastSnoozeMenuDismissFix() then
                    u15:disconnect()
                end
            end
        end,
        v3
    )

    local v4 = nil

    if FFlagEnableAppChatSnoozeMenuFocus then
        v1 = {u27}
        v4 = React.useMemo(
            function() -- Line: 128; upvalues: FocusNavigationEventNameEnum (upval), InputHandlers (upval), u27 (val)
                local v1 = {}
                v1[FocusNavigationEventNameEnum.NavigateBack] = {
                    handler = InputHandlers.onRelease(function(a1) -- Line: 131; upvalues: u27 (upval)
                        u27()
                        a1:cancel()
                    end),
                }

                return v1
            end,
            v1
        )
        v1 = {u15}

        React.useEffect(
            function() -- Line: 139; upvalues: NotificationSnoozeMenuVisibleSignal (upval), u15 (val)
                NotificationSnoozeMenuVisibleSignal:fire({visible = u15})
            end,
            v1
        )
    end

    local u52 = if not FFlagEnableAppChatSnoozeMenuFocus then nil else useCursor()
    local useMemo_2 = React.useMemo
    local v5 = {u20, u3.Typography.TitleLarge.Font}
    v3 = useMemo_2(
        function()
            -- Line: 146
            -- upvalues: u111 (upval), React (upval), FFlagKeepSideSheetOpenBesideMenu (upval)
            -- upvalues: FFlagEnableAppChatSnoozeMenuFocus (upval), u3 (val), normalizeFontFace (upval), u52 (val)
            -- upvalues: u11 (val), u1 (val), Colors (upval), u20 (val), default (upval), u16 (val)
            local createElement, createElement_3, v1, v2, v3, v4, v5
            local v6 = {}

            for i, v in ipairs(u111) do
                createElement = React.createElement
                v1 = {
                    key = if not FFlagKeepSideSheetOpenBesideMenu then nil else tostring(i),
                    Size = UDim2.new(1, 0, 0, if not FFlagEnableAppChatSnoozeMenuFocus then 56 else u3.Size.Size_1400),
                    BackgroundTransparency = 1,
                    FontFace = normalizeFontFace(u3.Typography.TitleLarge.Font),
                    LayoutOrder = i,
                    SelectionImageObject = u52,
                    Text = u11[v.textKey],
                    TextSize = u1.Font.Header2.RelativeSize * u1.Font.BaseSize,
                    TextColor3 = Colors.White,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                }

                v1[React.Event.Activated] = function()
                    -- Line: 169
                    -- upvalues: u20 (upval), default (upval), FFlagKeepSideSheetOpenBesideMenu (upval), v (val)
                    -- upvalues: u11 (upval), u16 (upval)
                    if u20.notificationType then
                        local notificationType = u20.notificationType

                        if type(u20.notificationType) == "table" then
                            notificationType = u20.notificationType[1]
                        end

                        default:snoozeNotification({
                            context = u20.context,
                            displayOrder = if not FFlagKeepSideSheetOpenBesideMenu then nil else u20.displayOrder,
                            notificationType = u20.notificationType,
                            durationMinutes = v.durationMinutes,
                            modalMessage = (u11.snoozeFeedback:gsub("{title}", u11[notificationType] or "")):gsub("{duration}", u11[v.textKey]),
                        })
                    end

                    u16(false)
                end

                v2 = {
                    UIPadding = if not FFlagEnableAppChatSnoozeMenuFocus then
                        nil
                    else
                        React.createElement(
                            "UIPadding",
                            {
                                PaddingLeft = UDim.new(0, u3.Padding.XXLarge),
                                PaddingRight = UDim.new(0, u3.Padding.XXLarge),
                            }
                        ),
                }
                createElement_3 = React.createElement
                v3 = {BackgroundTransparency = 0.8}
                v4 = if not FFlagEnableAppChatSnoozeMenuFocus then
                    UDim2.new(1, 0, 0, 1)
                else
                    UDim2.new(1, u3.Padding.XXLarge, 0, 1)
                v3.Size = v4
                v3.BackgroundColor3 = Colors.White
                v3.LayoutOrder = i
                v2.Border = createElement_3("Frame", v3)

                table.insert(v6, (createElement("TextButton", v1, v2)))

                v5 = i + 1
            end

            return v6
        end,
        v5
    )

    if not u15 then
        v1 = nil
    else
        local v6
        local createElement = React.createElement
        local v7 = {
            Size = UDim2.fromScale(1, 1),
            AutoButtonColor = false,
            BackgroundColor3 = Colors.Black,
            BackgroundTransparency = 0.6,
            onStateChanged = function() -- Line: 224
            end,
            [React.Event.Activated] = u27,
        }
        local v8 = {}
        local createElement_2 = React.createElement

        if not FFlagEnableAppChatSnoozeMenuFocus then
            v6 = {
                AutoButtonColor = false,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(1, -16, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = u1.Theme.BackgroundDefault.Color,
                BackgroundTransparency = u1.Theme.BackgroundDefault.Transparency,
                onStateChanged = function() -- Line: 253
                end,
            }
        else
            v6 = {isAutoFocusRoot = true, isIsolated = true, eventHandlers = v4, eventMap = u86}
            v6.frameProps = {
                AnchorPoint = Vector2.new(0.5, 0.5),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = u1.Theme.BackgroundDefault.Color,
                BackgroundTransparency = u1.Theme.BackgroundDefault.Transparency,
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.new(1, -u3.Padding.Small * 2, 0, 0),
            }
            v6.surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp
        end

        local v9 = {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, u1.Tokens.Radius.Large)}
            ),
        }
        v9.UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        )
        v9.UIPadding = if not FFlagEnableAppChatSnoozeMenuFocus then
            React.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, 24)}
            )
        else
            nil
        v9.UISizeConstraint = React.createElement(
            "UISizeConstraint",
            {MaxSize = Vector2.new(400, (1 / 0))}
        )
        local createElement_7 = React.createElement
        local v10 = {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
        }
        local v11 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
        }
        v11.UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingBottom = UDim.new(0, if not FFlagEnableAppChatSnoozeMenuFocus then 20 else u3.Padding.XLarge),
                PaddingRight = UDim.new(0, if not FFlagEnableAppChatSnoozeMenuFocus then 24 else u3.Padding.XXLarge),
                PaddingTop = UDim.new(0, if not FFlagEnableAppChatSnoozeMenuFocus then 20 else u3.Padding.XLarge),
                PaddingLeft = if not FFlagEnableAppChatSnoozeMenuFocus then
                    nil
                else
                    UDim.new(0, u3.Padding.XXLarge),
            }
        )
        v11.Title = React.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                TextWrapped = true,
                AutomaticSize = Enum.AutomaticSize.XY,
                FontFace = normalizeFontFace(u3.Typography.BodyLarge.Font),
                Text = u20.title or "",
                TextSize = u1.Font.Body.RelativeSize * u1.Font.BaseSize,
                TextColor3 = Colors.White,
                TextXAlignment = if not u81 then nil else Enum.TextXAlignment.Left,
            }
        )
        v11.Description = if not u20 or not u20.description or u20.description == "" then
            nil
        else
            React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    FontFace = normalizeFontFace(u3.Typography.BodySmall.Font),
                    Text = u20.description or "",
                    TextSize = u1.Font.CaptionBody.RelativeSize * u1.Font.BaseSize,
                    TextColor3 = u1.Theme.TextDefault.Color,
                }
            )
        v9.TitleContainer = createElement_7("Frame", v10, v11)
        v9.SnoozeOptions = React.createElement(
            "Frame",
            {
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.Y,
                Size = UDim2.new(1, 0, 0, 0),
            },
            {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                SnoozeOptions = Roact.createFragment(v3),
            }
        )
        v8.SnoozeMenu = createElement_2(if not FFlagEnableAppChatSnoozeMenuFocus then Interactable else FocusRoot, v6, v9)
        v1 = createElement(Interactable, v7, v8)
    end

    if FFlagKeepSideSheetOpenBesideMenu and v1 and u20.displayOrder ~= nil then
        return ReactRoblox.createPortal(
            {
                SnoozeMenuLayer = React.createElement(
                    "ScreenGui",
                    {
                        IgnoreGuiInset = true,
                        DisplayOrder = u20.displayOrder,
                        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                    },
                    {SnoozeMenuOverlay = v1}
                ),
            },
            game:GetService("CoreGui")
        )
    end

    return v1
end