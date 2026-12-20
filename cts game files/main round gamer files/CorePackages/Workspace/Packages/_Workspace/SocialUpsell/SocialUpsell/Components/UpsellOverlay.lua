-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Components.UpsellOverlay
-- Decompile time: 24.36 ms

local u121
local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local AppBlox = require(Parent.AppBlox)
local Display = require(Parent.Display)
local SignalsReact = require(Parent.SignalsReact)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local ReactUtils = require(Parent.ReactUtils)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local HttpService = game:GetService("HttpService")
local FFlagEnableAEGIS2CommsFAEUpsell = require(Parent.SharedFlags).FFlagEnableAEGIS2CommsFAEUpsell
local FFlagAgeVerificationFocusNav = require(Parent.SharedFlags).FFlagAgeVerificationFocusNav
local FocusNavigationUtils = if not FFlagAgeVerificationFocusNav then
    nil
else
    require(Parent.FocusNavigationUtils)
local InputHandlers = if not FFlagAgeVerificationFocusNav then nil else require(Parent.InputHandlers)
local SocialUpsellAnalytics = require(SocialUpsell.Analytics.SocialUpsellAnalytics)

require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)

local UpsellComponent = require(SocialUpsell.Analytics.Enum.UpsellComponent)
require(SocialUpsell.Enum.SocialUpsellType)

local Constants = require(SocialUpsell.Constants)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local BannerBadge = AppBlox.BannerBadge
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local FIntMaxDaysToShowCountDownLabel = require(SocialUpsell.Flag.FIntMaxDaysToShowCountDownLabel)
local FIntMinDaysToShowCountdownLabel = require(SocialUpsell.Flag.FIntMinDaysToShowCountdownLabel)
local useSocialUpsellOverlayController = require(SocialUpsell.Hooks.useSocialUpsellOverlayController)
local FocusNavigationEventNameEnum = if not FFlagAgeVerificationFocusNav then
    nil
else
    FocusNavigationUtils.FocusNavigationEventNameEnum

if not FFlagAgeVerificationFocusNav then
    u121 = nil
else
    u121 = {}
    u121[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
    u121[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
end

local u130 = Responsive.BreakpointConfig.getMinHeightFor(Responsive.Keys.Medium)
local BadgeVariant = Foundation.Enums.BadgeVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local Dialog = Foundation.Dialog
local DialogSize = Foundation.Enums.DialogSize
local IconName = Foundation.Enums.IconName
local Text = Foundation.Text
local View = Foundation.View
local Image = Foundation.Image
local useScaledValue = Foundation.Hooks.useScaledValue
local u149 = {isInExperience = true}

local function u150(a1, a2)
    -- Line: 96
    -- upvalues: FIntMinDaysToShowCountdownLabel (val), FIntMaxDaysToShowCountDownLabel (val)
    -- types: a1: number?
    if a1 and a1 ~= 0 then
        local v1 = math.floor((a1 - (os.time())) / 86400)

        if not (v1 < FIntMinDaysToShowCountdownLabel) and not (FIntMaxDaysToShowCountDownLabel < v1) then
            if v1 < 1 then
                return a2.dayLeft
            end

            return a2.daysLeft:gsub(
                "{(.-)}",
                {daysLeft = tostring(v1)}
            )
        end

        return nil
    end

    return nil
end

local getViewportSize = nil

if FFlagEnableAEGIS2CommsFAEUpsell then
    getViewportSize = Display.GetDisplayStore(false).getViewportSize
end

return function(a1)
    -- Line: 124
    -- upvalues: u149 (val), useSocialUpsellOverlayController (val), React (val), useScaledValue (val)
    -- upvalues: ReactFocusNavigation (val), ReactUtils (val), HttpService (val), SocialUpsellAnalytics (val)
    -- upvalues: UpsellComponent (val), useLocalization (val), u150 (val), FFlagEnableAEGIS2CommsFAEUpsell (val)
    -- upvalues: SignalsReact (val), getViewportSize (ref), useSelector (val), u130 (val), EventTypes (val)
    -- upvalues: Constants (val), FFlagAgeVerificationFocusNav (val), InputHandlers (val), u121 (val)
    -- upvalues: FocusNavigationEventNameEnum (val), ButtonVariant (val), Dialog (val), DialogSize (val), View (val)
    -- upvalues: Image (val), BannerBadge (val), Foundation (val), IconName (val), BadgeVariant (val), Text (val)
    local v1
    local u2 = a1

    if not u2 then
        u2 = u149
    end

    local u6 = useSocialUpsellOverlayController(u2.isInExperience)
    local u10 = React.useRef(nil)
    local v2 = Vector2.new(useScaledValue(320), useScaledValue(180))
    local u21, v3 = ReactFocusNavigation.useDefaultFocusBehavior()
    local u26 = React.useRef(nil)
    local v4 = ReactUtils.useComposedRef(v3, u26)

    React.useEffect(
        function() -- Line: 133; upvalues: u26 (val)
            if u26.current then
                local ScrollingFrame = u26.current:FindFirstChildWhichIsA("ScrollingFrame", true)

                if ScrollingFrame then
                    ScrollingFrame.Selectable = false
                end
            end
        end,
        {}
    )

    local useMemo = React.useMemo
    local v5 = {
        u2.impressionId,
        u2.upsellEntrySurface,
        u2.upsellPurpose,
        u2.upsellEntryComponent,
    }
    local u45 = useMemo(
        function() -- Line: 144; upvalues: u2 (val), HttpService (upval)
            return u2.impressionId or HttpService:GenerateGUID(false)
        end,
        v5
    )
    local useMemo_2 = React.useMemo
    local v6 = {u2.upsellEntrySurface, u2.upsellEntryComponent}
    local u52 = useMemo_2(
        function() -- Line: 155; upvalues: SocialUpsellAnalytics (upval), u2 (val), UpsellComponent (upval)
            return SocialUpsellAnalytics.evaluateUpsellStage(u2.upsellEntrySurface, UpsellComponent.Modal, u2.upsellEntryComponent)
        end,
        v6
    )
    local u55 = useLocalization({daysLeft = "Feature.FAE.Label.DaysLeft", dayLeft = "Feature.FAE.Label.DayLeft"})
    local useMemo_3 = React.useMemo
    local v7 = {u2.countDownBadge, u55}
    local u62 = useMemo_3(
        function() -- Line: 168; upvalues: u2 (val), u150 (upval), u55 (val)
            if u2.countDownBadge then
                return u150(u2.countDownBadge.deadlineUtcTimestamp, u55)
            end

            return nil
        end,
        v7
    )
    local useMemo_4 = React.useMemo
    local v8 = {u62, u2.countDownBadge}
    local v9 = useMemo_4(
        function() -- Line: 175; upvalues: u2 (val), u62 (val)
            if not u2.countDownBadge then
                return nil
            end

            if u2.countDownBadge.text then
                return u2.countDownBadge.text
            end

            return u62
        end,
        v8
    )
    v7 = if not FFlagEnableAEGIS2CommsFAEUpsell then
        useSelector(function(a1) -- Line: 188
            return a1.ScreenSize
        end)
    else
        SignalsReact.useSignalState(getViewportSize)
    v8 = u130 <= v7.Y
    local useEffect_2 = React.useEffect
    local v10 = {
        u2.upsellEntrySurface,
        u2.upsellPurpose,
        u45,
        u52,
        u2.upsellEntryComponent,
    }

    useEffect_2(
        function()
            -- Line: 196
            -- upvalues: u45 (val), u10 (val), SocialUpsellAnalytics (upval), EventTypes (upval), u2 (val), u52 (val)
            -- upvalues: UpsellComponent (upval)
            if u45 and u10.current ~= u45 then
                SocialUpsellAnalytics.logUpsellEvent(
                    EventTypes.SocialUpsellShown,
                    {
                        upsellPurpose = u2.upsellPurpose,
                        upsellEntrySurface = u2.upsellEntrySurface,
                        upsellStage = u52,
                        upsellImpressionId = u45,
                        upsellComponent = UpsellComponent.Modal,
                        upsellEntryComponent = u2.upsellEntryComponent,
                    }
                )

                u10.current = u45
            end
        end,
        v10
    )

    local useCallback = React.useCallback
    v10 = {
        u2.upsellEntrySurface,
        u2.upsellPurpose,
        u45,
        u52,
        u2.upsellEntryComponent,
    }
    local u110 = useCallback(
        function(a1)
            -- Line: 220
            -- upvalues: SocialUpsellAnalytics (upval), EventTypes (upval), u2 (val), u52 (val), u45 (val)
            -- upvalues: UpsellComponent (upval)
            -- types: a1: string
            SocialUpsellAnalytics.logUpsellEvent(
                EventTypes.SocialUpsellButtonClick,
                {
                    upsellPurpose = u2.upsellPurpose,
                    upsellEntrySurface = u2.upsellEntrySurface,
                    upsellStage = u52,
                    upsellImpressionId = u45,
                    upsellComponent = UpsellComponent.Modal,
                    btn = a1,
                    upsellEntryComponent = u2.upsellEntryComponent,
                }
            )
        end,
        v10
    )
    local useCallback_2 = React.useCallback
    local v11 = {u2.primaryAction, u110}
    local u117 = useCallback_2(
        function() -- Line: 242; upvalues: u110 (val), Constants (upval), u2 (val)
            u110(Constants.UPSELL_OVERLAY_BUTTON_ACTION.Primary)
            u2.primaryAction.onActivated()
        end,
        v11
    )
    local useCallback_3 = React.useCallback
    local v12 = {u110, u2.onClose, u6.closeSocialOverlay}
    local u127 = useCallback_3(
        function() -- Line: 254; upvalues: u110 (val), Constants (upval), u6 (val), u2 (val)
            u110(Constants.UPSELL_OVERLAY_BUTTON_ACTION.Dismiss)
            u6.closeSocialOverlay()

            if u2.onClose then
                u2.onClose()
            end
        end,
        v12
    )
    v11 = v3

    if FFlagAgeVerificationFocusNav then
        v1 = {u127}
        v11 = ReactUtils.useComposedRef(
            v3,
            (ReactFocusNavigation.useEventHandler(
                FocusNavigationEventNameEnum.NavigateBack,
                React.useMemo(
                    function() -- Line: 270; upvalues: InputHandlers (upval), u127 (val)
                        return InputHandlers.onRelease(function(a1) -- Line: 271; upvalues: u127 (upval)
                            u127()
                            a1:cancel()
                        end)
                    end,
                    v1
                ),
                nil,
                (ReactFocusNavigation.useEventMap(u121))
            ))
        )
    end

    local useMemo_6 = React.useMemo
    v1 = {u117, u2.primaryAction, u21}
    v12 = useMemo_6(
        function() -- Line: 287; upvalues: u2 (val), ButtonVariant (upval), u117 (val), u21 (val)
            local v1 = {}
            table.insert(
                v1,
                {
                    text = u2.primaryAction.text,
                    variant = ButtonVariant.Emphasis,
                    onActivated = u117,
                    ref = u21,
                }
            )

            return v1
        end,
        v1
    )
    local createElement = React.createElement
    local Root = Dialog.Root
    local v13 = {
        hasBackdrop = true,
        closeOnClickOutside = true,
        size = DialogSize.Medium,
        onClose = u127,
    }
    v13.ref = if not FFlagAgeVerificationFocusNav then v4 else u26
    local v14 = {}
    local createElement_2 = React.createElement
    local Content = Dialog.Content
    local v15 = {}
    local createElement_3 = React.createElement
    local v16 = {
        Image = if not u2.imageId or not v8 then
            nil
        else
            React.createElement(
                Image,
                {
                    tag = "size-full-full self-center content-emphasis",
                    aspectRatio = 1.7777777777777777,
                    Image = u2.imageId,
                    sizeConstraint = {MaxSize = v2},
                }
            ),
    }
    v16.Badge = if not v9 then
        nil
    else
        React.createElement(
            BannerBadge,
            {
                LayoutOrder = 1,
                icon = {
                    variant = Foundation.Enums.IconVariant.Filled,
                    position = Foundation.Enums.IconPosition.Left,
                    name = IconName.Clock,
                },
                text = v9,
                variant = BadgeVariant.Neutral,
            }
        )
    v16.TextContainer = React.createElement(
        View,
        {
            tag = "col gap-medium size-full-0 auto-y padding-right-xxlarge padding-bottom-xsmall",
            LayoutOrder = 2,
        },
        {
            Title = if not u2.title then
                nil
            else
                React.createElement(
                    View,
                    {tag = "size-full-0 auto-y", LayoutOrder = 2},
                    {
                        TitleText = React.createElement(
                            Text,
                            {
                                tag = "size-full-0 auto-y content-emphasis text-wrap text-align-x-left text-heading-medium",
                                Text = u2.title,
                            }
                        ),
                    }
                ),
            BodyText = if not u2.bodyText then
                nil
            else
                React.createElement(
                    Text,
                    {
                        tag = "size-full-0 auto-y text-wrap text-align-x-left text-body-medium",
                        LayoutOrder = 3,
                        Text = u2.bodyText,
                    }
                ),
        }
    )
    v15.Content = createElement_3(
        View,
        {tag = "col auto-y size-full-0 gap-medium padding-top-xlarge", LayoutOrder = 1},
        v16
    )
    v14.DialogContent = createElement_2(
        Content,
        {},
        v15
    )
    v14.DialogActions = React.createElement(
        Dialog.Actions,
        {LayoutOrder = if not v9 then 4 else 3, actions = v12}
    )
    local v17 = createElement(Root, v13, v14)

    if FFlagAgeVerificationFocusNav then
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ref = v11},
            {Dialog = v17}
        )
    end

    return v17
end