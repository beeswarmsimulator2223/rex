-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.AvatarSwitcherContainer
-- Decompile time: 15.40 ms

local GuiService = game:GetService("GuiService")
local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local SignalsReact = require(Parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local useUnifiedEventListenerInExperience = require(Parent.AvatarExperienceAnalytics).useUnifiedEventListener.useUnifiedEventListenerInExperience
local EmptyState = require(AvatarSwitcher.Components.EmptyState)
local VerticalLayout = require(AvatarSwitcher.Components.VerticalLayout)
local HorizontalLayout = require(AvatarSwitcher.Components.HorizontalLayout)
local SingleItemLayout = require(AvatarSwitcher.Components.SingleItemLayout)
local TopBar = require(AvatarSwitcher.Components.TopBar)
local OutfitsGridWithMessage = require(AvatarSwitcher.Components.OutfitsGridWithMessage)
local PreviewPanel = require(AvatarSwitcher.Components.PreviewPanel)
local RespawnDialogContainer = require(AvatarSwitcher.Components.Modals.RespawnDialogContainer)
local getAvatarSwitcherStore = require(AvatarSwitcher.Stores.getAvatarSwitcherStore)
local ExperienceAvatarSupportType = require(AvatarSwitcher.Enums.ExperienceAvatarSupportType)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAvatarSwitcherUiFixes = AvatarExperienceFlags.FFlagAvatarSwitcherUiFixes
local FFlagAXTimeoutAcknowledgementGating = AvatarExperienceFlags.FFlagAXTimeoutAcknowledgementGating
local FFlagAlignSideSheetWindowCloseRight = (require(Parent.SharedFlags)).FFlagAlignSideSheetWindowCloseRight
local TimeoutBanner = AvatarExperienceCommon.Components.TimeoutBanner

return function(a1)
    -- Line: 44
    -- upvalues: useTokens (val), useSignalState (val), getAvatarSwitcherStore (val), SignalsReact (val)
    -- upvalues: ExperienceAvatarSupportType (val), useUnifiedEventListenerInExperience (val)
    -- upvalues: FFlagAXTimeoutAcknowledgementGating (val), AvatarExperienceCommon (val), React (val)
    -- upvalues: FFlagAlignSideSheetWindowCloseRight (val), TopBar (val), Foundation (val), TimeoutBanner (val)
    -- upvalues: OutfitsGridWithMessage (val), PreviewPanel (val), FFlagAvatarSwitcherUiFixes (val), GuiService (val)
    -- upvalues: EmptyState (val), SingleItemLayout (val), VerticalLayout (val), HorizontalLayout (val)
    -- upvalues: RespawnDialogContainer (val)
    -- types: a1: table
    local v1 = useTokens()
    local u5 = useSignalState(getAvatarSwitcherStore)
    local v2 = useSignalState(u5.getIsEmpty)
    local v3 = SignalsReact.useSignalState(u5.getExperienceAvatarSupportType)
        == ExperienceAvatarSupportType.NoSupport

    useUnifiedEventListenerInExperience()

    if FFlagAXTimeoutAcknowledgementGating then
        AvatarExperienceCommon.Hooks.useAvatarChangeAcknowledgementPrompt(true)
    end

    React.useEffect(
        function() -- Line: 57; upvalues: u5 (val)
            task.spawn(function() -- Line: 58; upvalues: u5 (upval)
                u5.fetchExperienceAvatarSupportType()
            end)
        end,
        {}
    )

    local v4 = FFlagAlignSideSheetWindowCloseRight
        and not a1.verticalLayout and not v2 and not v3
    local v5 = React.createElement(
        Foundation.View,
        {tag = "auto-y size-full-0 col gap-0"},
        {
            TopBar = React.createElement(
                TopBar,
                {
                    onClose = a1.toggleWindow,
                    hideClose = if not FFlagAlignSideSheetWindowCloseRight then nil else v4,
                }
            ),
            TimeoutBanner = React.createElement(
                Foundation.View,
                {tag = "auto-y size-full-0 bg-surface-200"},
                {
                    Banner = React.createElement(
                        TimeoutBanner,
                        {shouldFetch = true, shouldNavigateOnClick = false}
                    ),
                }
            ),
        }
    )
    local v6 = React.createElement(OutfitsGridWithMessage)
    local v7 = React.createElement(
        PreviewPanel,
        {compactLayout = a1.verticalLayout}
    )
    local createElement_5 = React.createElement
    local v8 = {
        Active = true,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = v1.Color.OverMedia.OverMedia_0.Color3,
    }
    local Transparency = if not FFlagAvatarSwitcherUiFixes then
        v1.Color.OverMedia.OverMedia_0.Transparency
    else
        v1.Color.OverMedia.OverMedia_0.Transparency * GuiService.PreferredTransparency
    v8.BackgroundTransparency = Transparency
    local v9 = {
        Corner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, v1.Radius.Medium)}
        ),
    }
    local v10 = if v2 then
        React.createElement(
            EmptyState,
            {headerSlot = v5}
        )
    else
        if v3 then
            React.createElement(
                SingleItemLayout,
                {
                    headerSlot = v5,
                    contentSlot = React.createElement(
                        Foundation.View,
                        {tag = "size-full-full padding-x-xlarge col gap-medium"},
                        {OutfitsGrid = v6}
                    ),
                },
                {}
            )
        else
            if not a1.verticalLayout then
                React.createElement(
                    HorizontalLayout,
                    {
                        headerSlot = v5,
                        onClose = if not v4 then nil else a1.toggleWindow,
                        leftItemSlot = React.createElement(
                            Foundation.View,
                            {tag = "size-full-full padding-x-xlarge"},
                            {OutfitsGrid = v6}
                        ),
                        rightItemSlot = v7,
                    }
                )
            else
                React.createElement(
                    VerticalLayout,
                    {
                        headerSlot = v5,
                        topItemSlot = v7,
                        bottomItemSlot = React.createElement(
                            Foundation.View,
                            {tag = "size-full-full padding-x-xlarge padding-top-xlarge"},
                            {OutfitsGrid = v6}
                        ),
                    }
                )
    v9.Layout = v10
    v9.RespawnDialogContainer = React.createElement(
        RespawnDialogContainer,
        {
            toggleWindow = a1.toggleWindow,
            getRespawnBehaviour = a1.getRespawnBehaviour,
            respawnBehaviorChangedEvent = a1.respawnBehaviorChangedEvent,
        }
    )

    return (createElement_5("Frame", v8, v9))
end