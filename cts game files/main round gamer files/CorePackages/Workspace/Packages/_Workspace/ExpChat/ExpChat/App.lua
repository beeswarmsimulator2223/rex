-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.App
-- Decompile time: 16.55 ms

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Roact = require(Parent.Roact)
local RoactRodux = require(Parent.RoactRodux)
local ExpChatShared = require(Parent.ExpChatShared)
local Localization = require(script.Parent.Localization)
local GameLocalization = require(script.Parent.GameLocalization)
local AppContainer = require(script.Parent.AppContainer)
local createStore = require(script.Parent.createStore)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local Constants = require(ExpChat.PresetChat.Constants)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local FFlagExpChatUniverseChatPresetEnabled = require(ExpChat.Flags.FFlagExpChatUniverseChatPresetEnabled)
local u59 = game:DefineFastInt("ExpChatPresetChatLoadAnalyticsTimeoutMs", 20000)
local ExpChatEventReceiver = require(script.Parent.ExpChatEventReceiver)
local FriendsChatEventReceiverConnector = require(script.Parent.FriendsChatEventReceiverConnector)
local ShortcutNavReceiver = require(script.Parent.ShortcutNav.ShortcutNavReceiver)
local ExpChatPresetChatEmojiTabExperimentation = require(Parent.SocialExperiments).ExpChatPresetChatEmojiTabExperimentation
local PresetChatEmojiTabExposureLogger = if not ExpChatPresetChatEmojiTabExperimentation.isExperimentEnabled then
    nil
else
    require(script.Parent.PresetChat.PresetChatEmojiTabExposureLogger)
local FFlagExpChatOpenChatWindowHasChatAccessExposure = require(ExpChat.Flags.FFlagExpChatOpenChatWindowHasChatAccessExposure)
local FFlagExpChatFriendsTabFewFriendsUserExposure = require(Parent.SharedFlags).FFlagExpChatFriendsTabFewFriendsUserExposure
local OpenChatWindowHasChatAccessExposureLogger = require(script.Parent.OpenChatWindowHasChatAccessExposureLogger)
local getFFlagExpChatTelemetryEventTrigger = require(ExpChat.Flags.getFFlagExpChatTelemetryEventTrigger)

local function computePresetBitmap(a1)
    -- Line: 47
    -- upvalues: GetPresetChatStore (val), Constants (val), FFlagExpChatUniverseChatPresetEnabled (val)
    -- upvalues: TextChatService (val)
    local v1 = GetPresetChatStore(false)

    if v1.getIsEnabled() and v1.getAccessLevel() == Constants.AccessLevel.Enabled then
        local v2 = 0

        for k in pairs(a1) do
            if k ~= "RBXSystem" then
                v2 = if k ~= "RBXGeneral" then bit32.bor(v2, 4) else bit32.bor(v2, 1)
            end
        end

        if FFlagExpChatUniverseChatPresetEnabled and TextChatService:HasAllocatedUniverseChatContext("global") then
            v2 = bit32.bor(v2, 2)
        end

        return v2
    end

    return 0
end

local v1 = Roact.Component:extend("App")
v1.defaultProps = {
    isChatWindowVisible = true,
    isChatInputBarVisible = true,
    isChannelBarVisible = false,
    isDefaultChatEnabled = true,
    isSpatialUIEnabled = false,
    store = createStore(),
    translator = {
        FormatByKey = function(a1, a2) -- Line: 88
            return (tostring(a2))
        end,
    },
    gameTranslator = {
        TranslateGameText = function(a1, a2, a3) -- Line: 93
            return a3
        end,
    },
}

function v1.render(a1)
    -- Line: 98
    -- upvalues: Roact (val), RoactRodux (val), Localization (val), GameLocalization (val), ExpChatEventReceiver (val)
    -- upvalues: FriendsChatEventReceiverConnector (val), ShortcutNavReceiver (val)
    -- upvalues: ExpChatPresetChatEmojiTabExperimentation (val), PresetChatEmojiTabExposureLogger (val)
    -- upvalues: FFlagExpChatOpenChatWindowHasChatAccessExposure (val)
    -- upvalues: FFlagExpChatFriendsTabFewFriendsUserExposure (val), OpenChatWindowHasChatAccessExposureLogger (val)
    -- upvalues: AppContainer (val)
    local isDefaultChatEnabled = a1.props.isDefaultChatEnabled

    if isDefaultChatEnabled then
        local createElement = Roact.createElement
        local StoreProvider = RoactRodux.StoreProvider
        local v1 = {store = a1.props.store}
        local v2 = {}
        local createElement_2 = Roact.createElement
        local Provider = Localization.Provider
        local v3 = {value = a1.props.translator}
        local v4 = {}
        local createElement_3 = Roact.createElement
        local Provider_2 = GameLocalization.Provider
        local v5 = {value = a1.props.gameTranslator}
        local v6 = {
            eventReceiver = Roact.createElement(ExpChatEventReceiver),
            friendsChatEventReceiver = Roact.createElement(FriendsChatEventReceiverConnector),
            shortcutNavReceiver = Roact.createElement(ShortcutNavReceiver),
        }
        v6.presetChatEmojiTabExposureLogger = if not ExpChatPresetChatEmojiTabExperimentation.isExperimentEnabled then
            nil
        else
            Roact.createElement(PresetChatEmojiTabExposureLogger)
        v6.openChatWindowHasChatAccessExposureLogger = if FFlagExpChatOpenChatWindowHasChatAccessExposure then
            Roact.createElement(OpenChatWindowHasChatAccessExposureLogger)
        else
            if not FFlagExpChatFriendsTabFewFriendsUserExposure then
                nil
            else
                Roact.createElement(OpenChatWindowHasChatAccessExposureLogger)
        v6.container = Roact.createElement(
            AppContainer,
            {
                isChatInputBarVisible = a1.props.isChatInputBarVisible,
                isChatWindowVisible = a1.props.isChatWindowVisible,
                isChannelBarVisible = a1.props.isChannelBarVisible,
                getIconVoiceIndicator = a1.props.getIconVoiceIndicator,
                onClickedVoiceIndicator = a1.props.onClickedVoiceIndicator,
                onClickedCameraIndicator = a1.props.onClickedCameraIndicator,
                selfViewListenerChanged = a1.props.selfViewListenerChanged,
                getPermissions = a1.props.getPermissions,
                displayCameraDeniedToast = a1.props.displayCameraDeniedToast,
                isCamEnabledForUserAndPlace = a1.props.isCamEnabledForUserAndPlace,
                isCameraOnlyUser = a1.props.isCameraOnlyUser,
                isVoiceServiceInitialized = a1.props.isVoiceServiceInitialized,
                isSpatialUIEnabled = a1.props.isSpatialUIEnabled,
            }
        )
        v4.gameLocalization = createElement_3(Provider_2, v5, v6)
        v2.localization = createElement_2(Provider, v3, v4)
        isDefaultChatEnabled = createElement(StoreProvider, v1, v2)
    end

    return isDefaultChatEnabled
end

if getFFlagExpChatTelemetryEventTrigger() then
    function v1.didMount(a1)
        -- Line: 140
        -- upvalues: FFlagExpChatPresetChatEnabled (val), GetPresetChatStore (val), u59 (val), TextChatService (val)
        -- upvalues: computePresetBitmap (val)
        local expChatLoadStartTime = a1.props.expChatLoadStartTime

        if expChatLoadStartTime then
            if FFlagExpChatPresetChatEnabled then
                local u6 = os.clock() - expChatLoadStartTime
                local u9 = GetPresetChatStore(false)

                task.spawn(function()
                    -- Line: 149
                    -- upvalues: u9 (val), u59 (upval), a1 (val), TextChatService (upval), u6 (val)
                    -- upvalues: computePresetBitmap (upval)
                    local v1 = os.clock()

                    while u9.getIsLoading() do
                        if not (os.clock() - v1 < u59 / 1000) then
                            break
                        end

                        task.wait()
                    end

                    local v2 = a1.props.store:getState()
                    TextChatService:SendExpChatLoadSuccess(
                        u6,
                        {
                            preset_bitmap = computePresetBitmap(
                                v2.TextChannels and v2.TextChannels.allTextChannels or {}
                            ),
                        }
                    )
                end)

                return
            end

            TextChatService:SendExpChatLoadSuccess((os.clock()) - expChatLoadStartTime)
        end
    end
end

return v1