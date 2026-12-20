-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.ExperienceDetailsPersistentActionBar
-- Decompile time: 4.66 ms

local GameDetail = script:FindFirstAncestor("GameDetail")
local Parent = GameDetail.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local ButtonSize = Foundation.Enums.ButtonSize
local useTokens = Foundation.Hooks.useTokens
local GamePlayButton = require(Parent.GamePlayButton)
local PlayButton = GamePlayButton.PlayButton
local usePlayButtonState = GamePlayButton.usePlayButtonState
local usePlayButtonContextualMessage = GamePlayButton.usePlayButtonContextualMessage
local PlayButtonContextualMessageImpressionsDetector = GamePlayButton.PlayButtonContextualMessageImpressionsDetector
local PlusEarlyAccessUpsellBanner = GamePlayButton.PlusEarlyAccessUpsellBanner
local ExperienceDetailsPageConstants = require(script.Parent.ExperienceDetailsPageConstants)
local ExperienceDetailsFallbackActionBar = require(script.Parent.Fallback.ExperienceDetailsFallbackActionBar)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local UiStatus = SduiSharedUtilities.UiStatus
local useUiStatus = SduiSharedUtilities.useUiStatus
local AppPage = require(Parent.RobloxAppEnums).AppPage
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppLaunchWhenLoadingEdp = SharedFlags.FFlagLuaAppLaunchWhenLoadingEdp
local FFlagEnableGameJoinEarlyAccess = SharedFlags.FFlagEnableGameJoinEarlyAccess
local FFlagEnableSplitPaneEDPFix = SharedFlags.FFlagEnableSplitPaneEDPFix
local FFlagSduiEdpPlayButtonShowedMaturityRating = require(GameDetail.Flags.FFlagSduiEdpPlayButtonShowedMaturityRating)
local u65 = if not FFlagEnableSplitPaneEDPFix then
    "col size-full-0 auto-y gap-small bg-surface-0 align-x-center padding-x-medium padding-top-medium stroke-default"
else
    "col size-full-0 auto-y gap-small bg-surface-0 align-x-center padding-x-medium padding-top-medium"

local function PersistentActionBarContextualMessage(a1)
    -- Line: 54
    -- upvalues: useRoactService (val), RoactServiceTags (val), useTokens (val), React (val), usePlayButtonState (val)
    -- upvalues: usePlayButtonContextualMessage (val), View (val), Text (val)
    -- upvalues: PlayButtonContextualMessageImpressionsDetector (val), AppPage (val)
    -- types: a1: table
    local v1 = useRoactService(RoactServiceTags.RoactNetworking)
    local v2 = useTokens()
    local v3 = React.useRef(nil)
    local v4 = usePlayButtonState(v1, a1.universeId)
    local v5 = usePlayButtonContextualMessage(a1.universeId, v4.playButtonState, v4.playabilityStatus)

    if v5 ~= nil and v5 ~= "" then
        return React.createElement(
            View,
            {
                tag = "size-full-0 auto-xy",
                LayoutOrder = 2,
                testId = "--edp-persistent-action-bar-contextual-message",
            },
            {
                Text = React.createElement(
                    Text,
                    {
                        tag = "auto-xy text-body-medium text-wrap text-align-x-left",
                        textStyle = v2.Color.Content.Emphasis,
                        Text = v5,
                        ref = v3,
                    }
                ),
                ImpressionsDetector = React.createElement(
                    PlayButtonContextualMessageImpressionsDetector,
                    {
                        containerRef = v3,
                        universeId = a1.universeId,
                        playabilityStatus = v4.playabilityStatus,
                        contextualMessage = v5,
                        pageContext = AppPage.GameDetail,
                    }
                ),
            }
        )
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 92
    -- upvalues: FFlagSduiEdpPlayButtonShowedMaturityRating (val), useUiStatus (val), UiStatus (val), React (val)
    -- upvalues: PlayButton (val), ButtonSize (val), Foundation (val), FFlagLuaAppLaunchWhenLoadingEdp (val)
    -- upvalues: FFlagEnableGameJoinEarlyAccess (val), View (val), FFlagEnableSplitPaneEDPFix (val), u65 (val)
    -- upvalues: SduiFeatureEntryPoint (val), AppPage (val), ExperienceDetailsPageConstants (val)
    -- upvalues: ExperienceDetailsFallbackActionBar (val), PersistentActionBarContextualMessage (val)
    -- upvalues: PlusEarlyAccessUpsellBanner (val)
    -- types: a1: table
    local v1
    local v2 = nil

    if FFlagSduiEdpPlayButtonShowedMaturityRating then
        v2 = (useUiStatus(a1.configKey)) == UiStatus.Resolved
    end

    local v3 = React.createElement(
        PlayButton,
        {
            useUIBloxButton = true,
            launchOnReleaseAfterUnmount = true,
            testId = "--edp-persistent-play-button",
            universeId = a1.universeId,
            referralSource = a1.referralSource,
            launchSource = a1.launchSource,
            experienceJoinData = a1.experienceJoinData,
            placeId = a1.placeIdOverride,
            buttonSize = ButtonSize.Large,
            fillBehavior = Foundation.Enums.FillBehavior.Fill,
            launchWhenLoading = if not FFlagLuaAppLaunchWhenLoadingEdp then nil else true,
            enableEarlyAccessPlusTooltip = if not FFlagEnableGameJoinEarlyAccess then nil else true,
            enableEarlyAccessState = if not FFlagEnableGameJoinEarlyAccess then nil else true,
            hasShownCompleteIarcRating = if not FFlagSduiEdpPlayButtonShowedMaturityRating then nil else v2,
        }
    )
    local createElement_2 = React.createElement
    local v4 = {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
    }
    v4[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChange
    local v5 = {}
    local createElement_3 = React.createElement
    local v6 = {testId = "--edp-persistent-action-bar"}

    if not FFlagEnableSplitPaneEDPFix then
        v1 = if not FFlagEnableGameJoinEarlyAccess then u65 else u65 .. " padding-bottom-xsmall"
    else
        v1 = {[u65] = true}
        v1["stroke-default"] = a1.showOutline ~= false
        v1["padding-bottom-xsmall"] = FFlagEnableGameJoinEarlyAccess
    end

    v6.tag = v1
    v5.Content = createElement_3(
        View,
        v6,
        {
            Row = React.createElement(
                View,
                {tag = "row size-full-0 auto-y gap-small", LayoutOrder = 1},
                {
                    EntryPoint = React.createElement(
                        SduiFeatureEntryPoint,
                        {
                            LayoutOrder = 1,
                            appPage = AppPage.GameDetail,
                            configKey = a1.configKey,
                            identifier = ExperienceDetailsPageConstants.EDP_ACTION_BAR_IDENTIFIER,
                            loadTimer = a1.loadTimer,
                            Size = UDim2.fromScale(0, 0),
                            AutomaticSize = Enum.AutomaticSize.XY,
                            loadingSlot = React.createElement(
                                ExperienceDetailsFallbackActionBar.Skeleton,
                                {
                                    universeId = a1.universeId,
                                    launchSource = a1.launchSource,
                                    referralSource = a1.referralSource,
                                    experienceJoinData = a1.experienceJoinData,
                                    placeIdOverride = a1.placeIdOverride,
                                }
                            ),
                            errorSlot = React.createElement(
                                ExperienceDetailsFallbackActionBar.Error,
                                {
                                    universeId = a1.universeId,
                                    launchSource = a1.launchSource,
                                    referralSource = a1.referralSource,
                                    experienceJoinData = a1.experienceJoinData,
                                    placeIdOverride = a1.placeIdOverride,
                                }
                            ),
                        }
                    ),
                    PersistentPlayButton = React.createElement(
                        View,
                        {tag = "grow auto-y", LayoutOrder = 2},
                        {PlayBtn = v3}
                    ),
                }
            ),
            ContextualMessage = React.createElement(
                PersistentActionBarContextualMessage,
                {universeId = a1.universeId}
            ),
            PlusUpsell = if not FFlagEnableGameJoinEarlyAccess then
                nil
            else
                React.createElement(
                    PlusEarlyAccessUpsellBanner,
                    {LayoutOrder = 3, universeId = a1.universeId}
                ),
        }
    )

    return createElement_2("Frame", v4, v5)
end)