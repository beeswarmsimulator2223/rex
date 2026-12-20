-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.EditCTABar
-- Decompile time: 11.25 ms

local Players = game:GetService("Players")
local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local EventNames = MomentsCommon.Analytics.EventNames

local function fireVoiceCoachmarkFtuxEvent(a1)
    -- Line: 26
    -- upvalues: fireAnalyticsEvent (val), Players (val)
    -- types: a1: string
    fireAnalyticsEvent(
        a1,
        {
            identifier = "moments_tts_voice",
            userId = tostring(if not Players.LocalPlayer then 0 else Players.LocalPlayer.UserId),
            timestamp = tostring((os.time())),
        }
    )
end

local EducationalTooltip = Foundation.EducationalTooltip
local Icon = Foundation.Icon
local Loading = Foundation.Loading
local Text = Foundation.Text
local View = Foundation.View
local GradientBackdrop = MomentsCommon.Components.GradientBackdrop
local GetFFlagEnableMomentTextGeneration = MomentsCommon.Flags.GetFFlagEnableMomentTextGeneration
local GetFFlagMomentsCoachmarkPersistence = MomentsCommon.Flags.GetFFlagMomentsCoachmarkPersistence
local GetFIntMomentsCoachmarkMaxImpressions = MomentsCommon.Flags.GetFIntMomentsCoachmarkMaxImpressions
local GetFIntMomentsCoachmarkAutoDismissSeconds = MomentsCommon.Flags.GetFIntMomentsCoachmarkAutoDismissSeconds
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useLocalization = Localization.Hooks.useLocalization
local useTokens = Foundation.Hooks.useTokens
local useCreationController = require(MomentsCreation.CreationController).useCreationController

require(MomentsCreation.Types.CreationFlowTypes)

local function VoiceCoachmark(a1)
    -- Line: 102
    -- upvalues: useCreationController (val), useLocalization (val), React (val), fireVoiceCoachmarkFtuxEvent (val)
    -- upvalues: EventNames (val), EducationalTooltip (val), Foundation (val)
    -- types: a1: table
    local u2 = useCreationController()
    local v1 = useLocalization({title = a1.titleKey, text = a1.textKey})
    local u11, u12 = React.useState(function() -- Line: 114; upvalues: u2 (val)
        return not u2.getVoiceCoachmarkDismissed(false)
    end)
    local u16 = React.useRef(false)
    local v2 = {u11}

    React.useEffect(
        function()
            -- Line: 120
            -- upvalues: u11 (val), u16 (val), fireVoiceCoachmarkFtuxEvent (upval), EventNames (upval)
            if u11 and not u16.current then
                u16.current = true
                fireVoiceCoachmarkFtuxEvent(EventNames.FTUXTooltipImpression)
            end
        end,
        v2
    )

    if not u11 then
        return a1.children
    end

    return React.createElement(
        EducationalTooltip,
        {
            LayoutOrder = a1.layoutOrder,
            isOpen = not a1.hidden,
            onClose = function()
                -- Line: 134
                -- upvalues: fireVoiceCoachmarkFtuxEvent (upval), EventNames (upval), u2 (val), u12 (val)
                fireVoiceCoachmarkFtuxEvent(EventNames.FTUXTooltipDismissed)
                u2.dismissVoiceCoachmark()
                u12(false)
            end,
            side = Foundation.Enums.PopoverSide.Bottom,
            align = Foundation.Enums.PopoverAlign.End,
            title = v1.title,
            text = v1.text,
        },
        a1.children
    )
end

local function PersistentToolCoachmark(a1)
    -- Line: 149
    -- upvalues: useCreationController (val), useLocalization (val), Parent (val), React (val)
    -- upvalues: fireVoiceCoachmarkFtuxEvent (val), EventNames (val), Foundation (val)
    -- types: a1: table
    local v1 = useCreationController()
    local v2 = useLocalization({title = a1.titleKey, text = a1.textKey})

    return React.createElement(
        require(Parent.MomentsCommon.PersistentCoachmark),
        {
            layoutOrder = a1.layoutOrder,
            title = v2.title,
            text = v2.text,
            impressionCache = a1.impressionCache,
            maxImpressions = a1.maxImpressions,
            autoDismissSeconds = a1.autoDismissSeconds,
            isSessionHandled = v1.getVoiceCoachmarkDismissed(false),
            onSessionHandled = v1.dismissVoiceCoachmark,
            onImpression = function() -- Line: 178; upvalues: fireVoiceCoachmarkFtuxEvent (upval), EventNames (upval)
                fireVoiceCoachmarkFtuxEvent(EventNames.FTUXTooltipImpression)
            end,
            onDismissed = function() -- Line: 181; upvalues: fireVoiceCoachmarkFtuxEvent (upval), EventNames (upval)
                fireVoiceCoachmarkFtuxEvent(EventNames.FTUXTooltipDismissed)
            end,
            side = Foundation.Enums.PopoverSide.Bottom,
            align = Foundation.Enums.PopoverAlign.End,
            hidden = a1.hidden,
        },
        a1.children
    )
end

return function(a1)
    -- Line: 190
    -- upvalues: useDeviceInsets (val), useTokens (val), useLocalization (val), React (val), View (val)
    -- upvalues: GetFFlagEnableMomentTextGeneration (val), Loading (val), Foundation (val), Icon (val), Text (val)
    -- upvalues: GetFFlagMomentsCoachmarkPersistence (val), PersistentToolCoachmark (val)
    -- upvalues: GetFIntMomentsCoachmarkMaxImpressions (val), GetFIntMomentsCoachmarkAutoDismissSeconds (val)
    -- upvalues: VoiceCoachmark (val), GradientBackdrop (val)
    -- types: a1: table
    local autoDismissSeconds, createElement_10, createElement_4, maxImpressions, v1, v2, v3, v4, v5, v6, v7
    local v8 = useDeviceInsets()
    local v9 = useTokens()
    local isLoadingMap = a1.isLoadingMap
    local isDisabledMap = a1.isDisabledMap
    local v10 = v9.Size.Size_600 / v9.Size.Size_1200
    local v11 = {}

    for i, j in a1.tools do
        v11[j.cta.localizationKey] = j.cta.localizationKey
    end

    local v12 = useLocalization(v11)
    local v13, u34 = React.useBinding(UDim2.fromScale(1, 0))
    local v14 = React.useCallback(
        function(a1) -- Line: 211; upvalues: u34 (val); types: a1: userdata
            u34(UDim2.new(0, 1.5 * a1.AbsoluteSize.X, 1, 0))
        end,
        {}
    )
    local v15 = {}
    local coachmark = a1.coachmark
    local v16 = nil
    local v17 = nil

    for k, n in a1.tools, v16, v17 do
        local kind = n.kind
        v1 = false

        if isLoadingMap ~= nil then
            v1 = isLoadingMap[kind] == true
        end

        v2 = false

        if isDisabledMap ~= nil then
            v2 = isDisabledMap[kind] == true
        end

        createElement_4 = React.createElement
        v5 = {
            tag = "row align-x-right align-y-center gap-medium auto-xy padding-xsmall radius-medium",
            LayoutOrder = n.cta.order or k,
            onActivated = if not v1 then
                if not v2 then
                    function() -- Line: 234; upvalues: a1 (val), kind (val)
                        a1.onToolSelected(kind)
                    end
                else
                    if a1.onDisabledToolActivated == nil then
                        nil
                    else
                        function() -- Line: 230; upvalues: a1 (val), kind (val)
                            a1.onDisabledToolActivated(kind)
                        end
            else
                nil,
        }
        v6 = {}
        v7 = if not v1 then
            React.createElement(
                Icon,
                {
                    LayoutOrder = 2,
                    name = n.cta.icon,
                    size = Foundation.Enums.IconSize.Large,
                }
            )
        else
            if not GetFFlagEnableMomentTextGeneration() then
                React.createElement(
                    Loading,
                    {LayoutOrder = 2, size = Foundation.Enums.IconSize.Small}
                )
            else
                React.createElement(
                    View,
                    {LayoutOrder = 2, tag = "auto-xy", scale = v10},
                    {
                        Loading = React.createElement(
                            Loading,
                            {size = Foundation.Enums.IconSize.Large}
                        ),
                    }
                )
        v6.Icon = v7
        v6.Text = if not a1.showText then
            nil
        else
            React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "auto-xy text-label-medium content-emphasis",
                    Text = v12[n.cta.localizationKey],
                }
            )
        v3 = createElement_4(View, v5, v6)

        if coachmark == nil or coachmark.kind ~= kind then
            v15["Tool_" .. kind] = v3
        elseif not GetFFlagMomentsCoachmarkPersistence() or coachmark.impressionCache == nil then
            v4 = "Tool_" .. kind
            v15[v4] = (React.createElement(
                VoiceCoachmark,
                {
                    layoutOrder = n.cta.order or k,
                    titleKey = coachmark.titleKey,
                    textKey = coachmark.textKey,
                    hidden = a1.hidden,
                },
                v3
            ))
        else
            v4 = "Tool_" .. kind
            createElement_10 = React.createElement
            v7 = {
                layoutOrder = n.cta.order or k,
                titleKey = coachmark.titleKey,
                textKey = coachmark.textKey,
                impressionCache = coachmark.impressionCache,
            }
            maxImpressions = coachmark.maxImpressions or GetFIntMomentsCoachmarkMaxImpressions()
            v7.maxImpressions = maxImpressions
            autoDismissSeconds = coachmark.autoDismissSeconds
                or GetFIntMomentsCoachmarkAutoDismissSeconds()
            v7.autoDismissSeconds = autoDismissSeconds
            v7.hidden = a1.hidden
            v15[v4] = (createElement_10(PersistentToolCoachmark, v7, v3))
        end
    end

    return React.createElement(
        View,
        {
            tag = "position-center-right anchor-center-right size-0-full auto-x",
            Visible = not a1.hidden,
            ZIndex = a1.zIndex,
        },
        {
            GradientBackdrop = React.createElement(
                GradientBackdrop,
                {
                    rotation = 180,
                    color3 = v9.Color.Common.Scrim.Color3,
                    size = v13,
                }
            ),
            EditCTABar = React.createElement(
                View,
                {
                    tag = "col align-x-right align-y-center gap-small position-center-right anchor-center-right size-0-full auto-x",
                    onAbsoluteSizeChanged = v14,
                    padding = {
                        left = UDim.new(0, v9.Padding.Large),
                        right = UDim.new(0, v8.right + v9.Padding.Large),
                    },
                },
                v15
            ),
        }
    )
end