-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageInteraction.MessageContextMenu
-- Decompile time: 32.29 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)

require(AppChat.types)

local Signal = require(Parent.AppCommonLib).Signal
local DeviceType = require(Parent.RobloxAppEnums).DeviceType
local Logger = require(script.Parent.Logger)
local EventNames = require(AppChat.Analytics.EventNames)
local AppChatNetworking = require(Parent.AppChatNetworking)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local PeekView = require(Parent.PeekView).PeekView
local PeekViewState = require(Parent.PeekView).PeekViewState
local ContextualMenu = UIBlox.App.Menu.ContextualMenu
local MenuDirection = UIBlox.App.Menu.MenuDirection
local default = require(Parent.ExternalContentSharingProtocol).ExternalContentSharingProtocol.default
local useStyle = UIBlox.Core.Style.useStyle
local useDeviceType = require(Parent.RobloxAppHooks).useDeviceType
local useNavigation = require(Parent.Navigation).useNavigation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local GetReplyingToStore = require(AppChat.Stores.GetReplyingToStore)
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local getFFlagAppChatEnableManualTranslation = require(AppChat.Flags.getFFlagAppChatEnableManualTranslation)
local u98 = {userOwnsMessage = false}
u98.inputBoxRef = React.createRef()

if u98.unitTestDeviceType ~= nil then
    Logger:error("Default unit test device type must ALWAYS BE NIL!")
    error("Default unit test device type was not nil.")
end

if u98.unitTestScreenSize ~= nil then
    Logger:error("Default unit test screen size must ALWAYS BE NIL!")
    error("Default unit test screen size was not nil.")
end

function MessageContextMenu(a1)
    -- Line: 83
    -- upvalues: Cryo (val), u98 (val), GetReplyingToStore (val), useStyle (val), React (val), Signal (val)
    -- upvalues: useLayerCollector (val), useNavigation (val), useDeviceType (val), useAnalytics (val)
    -- upvalues: useLocalization (val), PeekViewState (val), EventNames (val), DeviceType (val), default (val)
    -- upvalues: getFFlagAppChatEnableManualTranslation (val), useDispatch (val), AppChatNetworking (val), Logger (val)
    -- upvalues: Images (val), ContextualMenu (val), MenuDirection (val), PeekView (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local u6 = Cryo.Dictionary.union(u98, a1)
    local u9 = GetReplyingToStore(false)
    local Tokens = useStyle().Tokens
    local u18 = React.useRef(Signal.new())
    local unitTestScreenSize = u6.unitTestScreenSize or useLayerCollector().absoluteSize
    local u24 = useNavigation()
    local unitTestDeviceType = u6.unitTestDeviceType

    if not unitTestDeviceType then
        unitTestDeviceType = useDeviceType()
    end

    local u30 = useAnalytics()
    local u33 = useLocalization({
        replyText = "Feature.Chat.Action.Reply",
        copyText = "Feature.Chat.Action.Copy",
        editText = "Feature.Chat.Action.Edit",
        deleteText = "Feature.Chat.Action.Delete",
        reportText = "Feature.Chat.Action.Report",
        translateText = "Feature.Chat.Action.Translate",
    })
    local useCallback = React.useCallback
    local v6 = {u6.message}
    local u40 = useCallback(
        function(a1) -- Line: 108; upvalues: u30 (val), u6 (val)
            if u30 then
                local fireAnalyticsEvent = u30.fireAnalyticsEvent
                local v1 = {
                    conversationId = if not u6.message then nil else u6.message.conversationId,
                }
                v1.targetMessageSenderId = if not u6.message then
                    nil
                else
                    u6.message.senderTargetId
                v1.targetMessageId = if not u6.message then nil else u6.message.id
                v1.targetMessageSentAt = if not u6.message or not u6.message.sent then
                    nil
                else
                    tostring(u6.message.sent.dateTime)
                v1.targetMessageLength = if not u6.message then
                    nil
                else
                    if not u6.message.content then nil else #u6.message.content

                fireAnalyticsEvent(a1, v1)
            end
        end,
        v6
    )
    local u44 = React.useRef(false)
    local useCallback_2 = React.useCallback
    local v7 = {u6.inputBoxRef}
    local u50 = useCallback_2(
        function() -- Line: 128; upvalues: u6 (val)
            if u6.inputBoxRef and u6.inputBoxRef.current then
                u6.inputBoxRef.current:CaptureFocus()
            end
        end,
        v7
    )
    local useCallback_3 = React.useCallback
    local v8 = {u24 and u24.goBack}
    local u62 = useCallback_3(
        function() -- Line: 135; upvalues: u24 (val)
            u24.goBack()
        end,
        v8
    )
    local useCallback_4 = React.useCallback
    local v9 = {u18.current}
    local u71 = useCallback_4(
        function() -- Line: 140; upvalues: u18 (val)
            u18.current:fire()
        end,
        v9
    )
    local v10 = {u62}
    v8 = React.useCallback(
        function(a1, a2) -- Line: 146; upvalues: PeekViewState (upval), u62 (val)
            if a1 == PeekViewState.Closed then
                u62()
            end
        end,
        v10
    )

    React.useEffect(
        function() -- Line: 152; upvalues: u40 (val), EventNames (upval), u6 (val), u44 (val)
            u40(EventNames.ChatMessageMenuOpened)

            if u6.inputBoxRef and u6.inputBoxRef.current then
                u44.current = u6.inputBoxRef.current:IsFocused()
            end
        end,
        {}
    )

    local v11 = {unitTestDeviceType, u71, u62}
    local u95 = React.useCallback(
        function() -- Line: 161; upvalues: unitTestDeviceType (val), DeviceType (upval), u71 (val), u62 (val)
            if unitTestDeviceType == DeviceType.Phone then
                u71()
                return
            end

            u62()
        end,
        v11
    )
    local useCallback_7 = React.useCallback
    local v12 = {u95, u44.current, u50}
    v10 = useCallback_7(
        function() -- Line: 169; upvalues: u95 (val), u44 (val), u50 (val)
            u95()

            if u44.current then
                u50()
            end
        end,
        v12
    )
    local useCallback_8 = React.useCallback
    local v13 = {u40, u95, u9, u6.message, u50}
    local u117 = useCallback_8(
        function() -- Line: 177; upvalues: u40 (val), EventNames (upval), u95 (val), u9 (val), u6 (val), u50 (val)
            u40(EventNames.ChatMessageMenuReplyBtnActivated)
            u95()
            u9.setReplyingTo(u6.message.id)
            u50()
        end,
        v13
    )
    local useCallback_9 = React.useCallback
    local v14 = {u40, u95, u6.message}
    local u125 = useCallback_9(
        function() -- Line: 196; upvalues: u40 (val), EventNames (upval), u95 (val), default (upval), u6 (val)
            u40(EventNames.ChatMessageMenuCopyBtnActivated)
            u95()

            default:shareText({
                context = "AppChat-ChatConversation-MessageContextMenu",
                text = u6.message.content,
            })
        end,
        v14
    )
    local u129 = React.useCallback(function() -- Line: 211
    end)
    local u133 = React.useCallback(function() -- Line: 215
    end)
    local u147 = nil

    if getFFlagAppChatEnableManualTranslation() then
        local u138 = useDispatch()
        local useCallback_10 = React.useCallback
        v1 = {u6.message, u95, u138}
        u147 = useCallback_10(
            function()
                -- Line: 223
                -- upvalues: u95 (val), u138 (val), AppChatNetworking (upval), u6 (val), Logger (upval)
                u95()

                ;(u138((AppChatNetworking.rodux.TranslateUserMessage.API(u6.message.conversationId, u6.message.id)))):catch(function(a1)
                    -- Line: 227
                    -- upvalues: Logger (upval)
                    Logger:error("Error translating message: ", a1)
                end)
            end,
            v1
        )
    end

    local u151 = React.useCallback(function() -- Line: 239
    end)
    local useMemo = React.useMemo
    v1 = {}
    local replyText = u33.replyText
    local copyText = u33.copyText
    local editText = u33.editText
    local deleteText = u33.deleteText
    local reportText = u33.reportText
    local translateText = u33.translateText
    local v15 = if not getFFlagAppChatEnableManualTranslation() then nil else u147
    v1[1] = replyText
    v1[2] = copyText
    v1[3] = editText
    v1[4] = deleteText
    v1[5] = reportText
    v1[6] = translateText
    v1[7] = u117
    v1[8] = u125
    v1[9] = u129
    v1[10] = u133
    v1[11] = v15
    v1[12] = u151
    v1[13] = u6.userOwnsMessage
    local v16 = useMemo(
        function()
            -- Line: 244
            -- upvalues: Images (upval), u33 (val), u117 (val), u125 (val), u6 (val), u129 (val), Tokens (val)
            -- upvalues: u133 (val), getFFlagAppChatEnableManualTranslation (upval), u147 (ref), u151 (val)
            local v1 = {
                {
                    icon = Images["icons/placeholder/placeholderOff"],
                    text = u33.replyText,
                    onActivated = u117,
                },
                {
                    icon = Images["icons/actions/edit/copy"],
                    text = u33.copyText,
                    onActivated = u125,
                },
            }

            if u6.userOwnsMessage then
                table.insert(
                    v1,
                    {
                        icon = Images["icons/actions/edit/edit"],
                        text = u33.editText,
                        onActivated = u129,
                    }
                )

                table.insert(
                    v1,
                    {
                        icon = Images["icons/actions/edit/delete"],
                        iconColorOverride = Tokens.Color.System.Alert.Color3,
                        text = u33.deleteText,
                        textColorOverride = Tokens.Color.System.Alert.Color3,
                        onActivated = u133,
                    }
                )

                return v1
            end

            if getFFlagAppChatEnableManualTranslation() then
                table.insert(
                    v1,
                    {
                        text = "Translate",
                        icon = Images["icons/placeholder/placeholderOff"],
                        onActivated = u147,
                    }
                )
            end

            table.insert(
                v1,
                {
                    icon = Images["icons/placeholder/placeholderOff"],
                    iconColorOverride = Tokens.Color.System.Alert.Color3,
                    text = u33.reportText,
                    textColorOverride = Tokens.Color.System.Alert.Color3,
                    onActivated = u151,
                }
            )

            return v1
        end,
        v1
    )
    local v17 = #v16 * 56

    if unitTestDeviceType == DeviceType.Desktop then
        v1 = 20
        v2 = unitTestScreenSize
        v3 = Vector2.new(0.5, 0.5)
        v4 = UDim.new(0.5, 0)
        v5 = UDim.new(0.5, 0)
    elseif unitTestDeviceType ~= DeviceType.Tablet then
        v1 = 0
        v2 = Vector2.new(0, 0)
        v3 = Vector2.new(0.5, 1)
        v4 = UDim.new(0, v17)
        v5 = UDim.new(1, 0)
    else
        v1 = 20
        v2 = unitTestScreenSize
        v3 = Vector2.new(0.5, 0.5)
        v4 = UDim.new(0.5, 0)
        v5 = UDim.new(0.5, 0)
    end

    local v18 = React.createElement(
        ContextualMenu,
        {
            isElementBackgroundVisible = true,
            isElementDividerVisible = true,
            open = true,
            screenSize = v2,
            menuDirection = MenuDirection.Up,
            openPositionY = v4,
            anchorPointOverride = v3,
            horizontalAlignment = Enum.HorizontalAlignment.Center,
            contextMenuWidthOverride = v5,
            borderCornerRadius = v1,
            buttonProps = v16,
            onDismiss = v10,
        }
    )
    local v19 = React.createElement(
        "ImageButton",
        {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            [React.Event.Activated] = v10,
        },
        {
            PeekView = React.createElement(
                PeekView,
                {
                    mountAsFullView = false,
                    mountAnimation = true,
                    showDraggerInClosedState = false,
                    briefViewContentHeight = UDim.new(0, v17),
                    fullViewContentHeight = UDim.new(1, -v17),
                    closeSignal = u18.current,
                    viewStateChanged = v8,
                },
                {v18}
            ),
        }
    )

    if unitTestDeviceType ~= DeviceType.Desktop and unitTestDeviceType ~= DeviceType.Tablet then
        return v19
    end

    return v18
end

return React.memo(MessageContextMenu)