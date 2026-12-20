-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.ScrollingView.ScrollingView
-- Decompile time: 2.49 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Roact = require(Parent.Roact)
local Dictionary = require(Parent.llama).Dictionary
local ExpChatShared = require(Parent.ExpChatShared)
local FFlagExpChatEnableV2ChatWindow = require(ExpChat.Flags.FFlagExpChatEnableV2ChatWindow)
local GetFFlagTextChatEnableUniverseChatTabs = ExpChatShared.Flags.GetFFlagTextChatEnableUniverseChatTabs
local BottomLockedScrollViewV3 = require(ExpChat.ChatWindow.UI.BottomLockedScrollViewV3)
local v1 = Roact.PureComponent:extend("ScrollingView")
v1.defaultProps = {}

function v1.render(a1)
    -- Line: 14
    -- upvalues: FFlagExpChatEnableV2ChatWindow (val), GetFFlagTextChatEnableUniverseChatTabs (val), Roact (val)
    -- upvalues: BottomLockedScrollViewV3 (val), Dictionary (val)
    local v1 = {}

    if FFlagExpChatEnableV2ChatWindow then
        v1 = {
            showTranslationButton = a1.props.showTranslationButton,
            chatWindowSettings = a1.props.chatWindowSettings,
            textTransparency = a1.props.textTransparency,
            onTextMessageLabelButtonActivated = a1.props.onTextMessageLabelButtonActivated,
            isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
            chatWindowTransparencyBindable = a1.props.chatWindowTransparencyBindable,
            visible = a1.props.visible,
            selectedChannelName = if not GetFFlagTextChatEnableUniverseChatTabs() then
                nil
            else
                a1.props.selectedChannelName,
            historicalMessageCountSignal = a1.props.historicalMessageCountSignal,
        }
    end

    v1.messageComponentsSignal = a1.props.messageComponentsSignal

    return Roact.createElement(
        "ImageButton",
        {BackgroundTransparency = 1, Selectable = false, Size = a1.props.size},
        {
            bottomLockedScrollView = Roact.createElement(
                BottomLockedScrollViewV3,
                Dictionary.join(
                    {
                        Size = UDim2.fromScale(1, 1),
                        isChannelBarVisible = a1.props.isChannelBarVisible,
                        scrollResetKey = a1.props.scrollResetKey,
                        scrollToTopOnReset = a1.props.scrollToTopOnReset,
                        onCanvasPositionChanged = a1.props.onCanvasPositionChanged,
                        contentTopPadding = a1.props.contentTopPadding,
                    },
                    v1
                )
            ),
        }
    )
end

return v1