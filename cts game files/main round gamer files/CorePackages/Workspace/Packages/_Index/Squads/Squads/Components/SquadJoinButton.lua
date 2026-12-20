-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Components.SquadJoinButton
-- Decompile time: 9.45 ms

local IXPService = game:GetService("IXPService")
local UserInputService = game:GetService("UserInputService")
local Squads = script:FindFirstAncestor("Squads")
local Parent = Squads.Parent
local SharedFlags = require(Parent.SharedFlags)

require(Squads.Enums.SquadButtonSourceEnum)

local SquadButtonClickIntentionEnum = require(Squads.Enums.SquadButtonClickIntentionEnum)
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local useIsTvRemoteDevice = require(Parent.RoactUtils).Hooks.useIsTvRemoteDevice
local dependencies = require(Squads.dependencies)
local Foundation = dependencies.Foundation
local React = dependencies.React

require(Parent.SquadsCore.Enums)

local SquadExternalContractContext = require(Parent.SquadsCore.SquadExternalContractProvider).SquadExternalContractContext
local SquadState = require(Parent.SquadsCore.Enums).SquadState
local leaveSquad = require(Parent.SquadsCore.Thunks).leaveSquad
local useDispatch = dependencies.Hooks.useDispatch
local useLocalization = dependencies.Hooks.useLocalization
local useSelector = dependencies.Hooks.useSelector
local EventNames = require(Parent.SquadsCore.EventNames)
local SquadPromptType = require(Parent.SquadsCore.Enums).SquadPromptType
local useSquadState = require(Parent.SquadsCore.Hooks).useSquadState
local useTokens = Foundation.Hooks.useTokens
local FFlagPartyDevAPIToRespectThirdPartySettingsEnabled = SharedFlags.FFlagPartyDevAPIToRespectThirdPartySettingsEnabled
local FFlagDebugAppChatEnableDomLocators = SharedFlags.FFlagDebugAppChatEnableDomLocators

if not FFlagDebugAppChatEnableDomLocators then
    FFlagDebugAppChatEnableDomLocators = SharedFlags.FFlagLuaAppAddTestIdsForArrow
end

local u90 = game:DefineFastFlag("AppChatSquadButtonColorUpdate", false)
local u96 = game:DefineFastFlag("AppChatSquadButtonColorVariantB", false)
local u102 = game:DefineFastFlag("AppChatSquadButtonColorUpdateIxpEnabled", false)
local u108 = game:DefineFastString("AppChatSquadButtonColorUpdateIxpLayer", "Social.AppChat")

return function(a1)
    -- Line: 62
    -- upvalues: useLocalization (val), useDispatch (val), usePreferredInput (val), useIsTvRemoteDevice (val)
    -- upvalues: useTokens (val), React (val), SquadExternalContractContext (val)
    -- upvalues: FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (val), useSquadState (val), useSelector (val)
    -- upvalues: SquadButtonClickIntentionEnum (val), EventNames (val), leaveSquad (val), SquadPromptType (val)
    -- upvalues: u96 (val), u102 (val), IXPService (val), u108 (val), Foundation (val), u90 (val), SquadState (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), Responsive (val), UserInputService (val)
    -- types: a1: table
    local v1
    local u3 = useLocalization({
        joinButtonText = "Feature.Squads.Action.Join",
        startButtonText = "Feature.Squads.Action.Start",
        viewButtonText = "Feature.Squads.Action.View",
    })
    local u5 = useDispatch()
    local v2 = usePreferredInput()
    local v3 = useIsTvRemoteDevice()
    local v4 = useTokens()
    local u15 = React.useContext(SquadExternalContractContext)
    local u18 = u15.useParentChannelHasGroupUp(a1.conversationId)
    local u22 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then
        true
    else
        u15.useIsChatEnabled()
    local v5 = useSquadState()
    local u32 = useSelector(
        (React.useCallback(
            function(a1) -- Line: 80
                if a1.Squad and a1.Squad.Squad then
                    return a1.Squad.Squad.currentSquad
                end

                return nil
            end,
            {}
        ))
    )
    local useMemo = React.useMemo
    local v6 = {u32, a1.conversationId}
    local u40 = useMemo(
        function() -- Line: 89; upvalues: u32 (val), a1 (val)
            return u32 and u32.parentChannelId == a1.conversationId
        end,
        v6
    )
    local v7 = {u40, u18}
    local u48 = React.useMemo(
        function() -- Line: 93; upvalues: u40 (val), SquadButtonClickIntentionEnum (upval), u18 (val)
            if u40 then
                return SquadButtonClickIntentionEnum.View
            end

            if u18 then
                return SquadButtonClickIntentionEnum.Join
            end

            return SquadButtonClickIntentionEnum.Create
        end,
        v7
    )
    local useMemo_3 = React.useMemo
    local v8 = {u18, u40, u3.joinButtonText, u3.startButtonText, u3.viewButtonText}
    v6 = useMemo_3(
        function() -- Line: 103; upvalues: u40 (val), u3 (val), u18 (val)
            if u40 then
                return u3.viewButtonText
            end

            if u18 then
                return u3.joinButtonText
            end

            return u3.startButtonText
        end,
        v8
    )
    local useCallback = React.useCallback
    local v9 = {
        u48,
        u32,
        a1.conversationId,
        a1.squadButtonSource,
        a1.squadLocation,
        u15.fireSquadAnalytics,
    }
    local u71 = useCallback(
        function() -- Line: 119; upvalues: u15 (val), EventNames (upval), a1 (val), u32 (val), u48 (val)
            u15.fireSquadAnalytics(
                EventNames.EnterSquadButtonPressed,
                {
                    conversationId = a1.conversationId,
                    squadButtonSource = a1.squadButtonSource,
                    squadId = u32 and u32.squadId,
                    squadLocation = a1.squadLocation,
                    userIntention = u48,
                }
            )
        end,
        v9
    )
    local useCallback_2 = React.useCallback
    local v10 = {}
    local onActivated = a1.onActivated
    local setSquadPrompt = u15.setSquadPrompt
    local squadLocation = u15.squadLocation
    v10[1] = u32
    v10[2] = u40
    v10[3] = onActivated
    v10[4] = u71
    v10[5] = setSquadPrompt
    v10[6] = squadLocation
    v10[7] = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then nil else u22
    v8 = useCallback_2(
        function()
            -- Line: 136
            -- upvalues: u71 (val), u40 (val), u32 (val), u5 (val), leaveSquad (upval), SquadPromptType (upval)
            -- upvalues: u15 (val), a1 (val), FFlagPartyDevAPIToRespectThirdPartySettingsEnabled (upval), u22 (val)
            u71()

            if not u40 and u32 then
                local v1 = if not FFlagPartyDevAPIToRespectThirdPartySettingsEnabled then true else u22
                u5(
                    leaveSquad(
                        SquadPromptType.JoinAnotherSquad,
                        u15.setSquadPrompt,
                        function() -- Line: 143; upvalues: a1 (upval)
                            a1.onActivated(a1.conversationId)
                        end,
                        u15.squadLocation,
                        v1
                    )
                )

                return
            end

            a1.onActivated(a1.conversationId)
        end,
        v10
    )
    v9 = u48 == SquadButtonClickIntentionEnum.View
    v10 = u96
    local v11 = not v10

    React.useEffect(
        function() -- Line: 169; upvalues: u102 (upval), IXPService (upval), u108 (upval)
            if u102 then
                IXPService:LogFlagLinkedUserLayerExposure(u108)
            end
        end,
        {}
    )

    local createElement = React.createElement
    local View = Foundation.View
    local v12 = {
        tag = if not u90 then
            "row align-x-center align-y-center gap-xsmall stroke-action-standard radius-medium bg-action-standard"
        else
            {
                ["row align-x-center align-y-center gap-xsmall radius-medium"] = true,
                ["bg-action-standard stroke-action-standard"] = not v9,
                ["bg-action-soft-emphasis stroke-action-soft-emphasis"] = v9 and v11,
                ["bg-action-emphasis stroke-action-emphasis"] = v9 and v10,
            },
        AutomaticSize = if not a1.isFullWidth then Enum.AutomaticSize.XY else Enum.AutomaticSize.None,
        Size = UDim2.new(if not a1.isFullWidth then 0 else 1, 0, 0, v4.Size.Size_800),
        isDisabled = v5 == SquadState.Initializing,
        onActivated = v8,
        LayoutOrder = a1.layoutOrder,
        padding = {
            left = UDim.new(0, v4.Padding.Small),
            right = UDim.new(0, v4.Padding.Small),
        },
    }
    v12.selection = {Selectable = a1.Selectable}
    v12.testId = if not FFlagDebugAppChatEnableDomLocators then nil else ("%*%*"):format(a1.testId, u48)
    local v13 = {}
    local createElement_2 = React.createElement
    local Text = Foundation.Text
    local v14 = {
        LayoutOrder = 2,
        tag = if not u90 then
            "auto-xy text-label-small content-action-standard text-truncate-end text-no-wrap"
        else
            {
                ["auto-xy text-label-small text-no-wrap text-truncate-end"] = true,
                ["content-action-standard"] = not v9,
                ["content-action-soft-emphasis"] = v9 and v11,
                ["content-action-emphasis"] = v9 and v10,
            },
        Text = v6,
        testId = if not FFlagDebugAppChatEnableDomLocators then nil else ("%*%*--text"):format(a1.testId, u48),
        padding = {right = UDim.new(0, v4.Padding.XXSmall)},
        sizeConstraint = if not a1.isFullWidth then
            {
                MaxSize = Vector2.new(v4.Size.Size_2800, v4.Size.Size_800),
            }
        else
            nil,
    }
    v13.TextLabel = createElement_2(Text, v14)

    if not a1.shouldShowSignifier or v2 ~= Responsive.Input.Directional or v3 then
        v1 = nil
    else
        local createElement_3 = React.createElement
        local Icon = Foundation.Icon
        v14 = {
            LayoutOrder = 3,
            name = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonX),
            size = Foundation.Enums.IconSize.Small,
        }
        local Foreground = if not u90 then
            v4.Color.ActionStandard.Foreground
        else
            if not v9 then
                v4.Color.ActionStandard.Foreground
            else
                if not v10 then
                    v4.Color.ActionSoftEmphasis.Foreground
                else
                    v4.Color.ActionEmphasis.Foreground
        v14.style = Foreground
        v1 = createElement_3(Icon, v14)
    end

    v13.SignifierImage = v1

    return createElement(View, v12, v13)
end