-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.useMapJsonToButtonList
-- Decompile time: 28.06 ms

local v1
local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent

require(ProfilePlatform.Components.CTARow.Types)

local Foundation = require(Parent.Foundation)
local IconName = Foundation.Enums.IconName
local ButtonVariant = Foundation.Enums.ButtonVariant
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local useProfileActions = require(ProfilePlatform.Hooks.useProfileActions)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local Enums = require(ProfilePlatform.Common.Enums)
local FFlagEnableProfilePlatformDisabledActions = require(Parent.SharedFlags).FFlagEnableProfilePlatformDisabledActions
local FFlagEnableCommunityVerificationModal = require(ProfilePlatform.Flags.FFlagEnableCommunityVerificationModal)
local FFlagPortEnableCommunityVerificationModal = require(ProfilePlatform.Flags.FFlagPortEnableCommunityVerificationModal)
local FFlagEnableProfilePlatformDisabledReasonText = require(ProfilePlatform.Flags.FFlagEnableProfilePlatformDisabledReasonText)
local FFlagProfilePlatformAddCurrentlyPlaying = require(ProfilePlatform.Flags.FFlagProfilePlatformAddCurrentlyPlaying)
local FFlagJoinabilityCTARefactor = require(Parent.SharedFlags).FFlagJoinabilityCTARefactor
local u91 = (require(Parent.DataHydration)).Presence.PresenceStore.get()
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local EventNames = require(ProfilePlatform.Analytics.EventNames)

local function profileMenuItemFromResolvedAction(a1, a2, a3) -- Line: 44
    local v1 = a2.onActivated[a3]

    if v1 then
        return {
            id = a1,
            displayValue = {icon = a2.icon, text = a2.text},
            onActivated = v1,
            isDisabled = a2.isDisabled,
        }
    end

    warn("profileMenuItemFromResolvedAction: action not available for profile type", a1, a3)

    return nil
end

local function contextualMenuItemsFromJsonActions(a1, a2, a3)
    -- Line: 62
    -- upvalues: profileMenuItemFromResolvedAction (val)
    -- types: a1: table?, a2: table
    local v1, v2, v3
    local v4 = {}
    local _ipairs = ipairs

    for i, v in _ipairs(
        a1 or {}
    ) do
        v3 = {items = {}}

        for i2, i3 in ipairs(
            if type(v) ~= "table" then {v} else v
        ) do
            v1 = v5[i3]

            if v1 then
                v2 = profileMenuItemFromResolvedAction(i3, v1, v6)

                if v2 then
                    table.insert(v3.items, v2)
                end
            end
        end

        if #v3.items > 0 then
            table.insert(v4, v3)
        end
    end

    return v4
end

local function hasJoinExperience(a1) -- Line: 90; upvalues: Enums (val), FFlagJoinabilityCTARefactor (val)
    for i, j in a1 do
        if j.type == Enums.ProfileActions.JoinExperience then
            return true
        end

        if FFlagJoinabilityCTARefactor and j.type == Enums.ProfileActions.PlayExperience then
            return true
        end
    end

    return false
end

return function(a1)
    -- Line: 102
    -- upvalues: useDispatch (val), useProfileJsonComponent (val), Enums (val), useProfileActions (val)
    -- upvalues: useProfileWrapperContext (val), useProfileAnalyticsContext (val)
    -- upvalues: FFlagProfilePlatformAddCurrentlyPlaying (val), React (val), hasJoinExperience (val), u91 (val)
    -- upvalues: useEffectOnce (val), contextualMenuItemsFromJsonActions (val)
    -- upvalues: FFlagEnableProfilePlatformDisabledActions (val), FFlagEnableCommunityVerificationModal (val)
    -- upvalues: FFlagPortEnableCommunityVerificationModal (val), IconName (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), FFlagEnableProfilePlatformDisabledReasonText (val)
    -- upvalues: ButtonVariant (val), profileMenuItemFromResolvedAction (val), EventNames (val)
    -- types: a1: string
    local v1
    local u2 = useDispatch()
    local u8 = useProfileJsonComponent(Enums.Components.Actions)

    if not u8 then
        u8 = {}
    end

    local u13 = useProfileActions(Enums.ButtonSurface.Actions)
    local profileType = useProfileWrapperContext().profileType
    local u18 = useProfileAnalyticsContext()

    if not FFlagProfilePlatformAddCurrentlyPlaying then
        v1 = false

        if u8.buttons ~= nil then
            v1 = hasJoinExperience(u8.buttons) and true
        end

        useEffectOnce(
            function() -- Line: 117; upvalues: u91 (upval), a1 (val)
                u91.RefreshPresenceByUserId(a1)
            end,
            v1
        )
    else
        local useEffect = React.useEffect
        v1 = {u8.buttons, u2, a1}

        useEffect(
            function() -- Line: 111; upvalues: u8 (val), hasJoinExperience (upval), u91 (upval), a1 (val)
                if u8.buttons and hasJoinExperience(u8.buttons) then
                    u91.RefreshPresenceByUserId(a1)
                end
            end,
            v1
        )
    end

    return (React.useMemo(
        function()
            -- Line: 122
            -- upvalues: u8 (val), u13 (val), contextualMenuItemsFromJsonActions (upval), profileType (val)
            -- upvalues: FFlagEnableProfilePlatformDisabledActions (upval)
            -- upvalues: FFlagEnableCommunityVerificationModal (upval), Enums (upval)
            -- upvalues: FFlagPortEnableCommunityVerificationModal (upval), IconName (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), u2 (val), NavigateDown (upval)
            -- upvalues: FFlagEnableProfilePlatformDisabledReasonText (upval), ButtonVariant (upval)
            -- upvalues: profileMenuItemFromResolvedAction (upval), u18 (val), EventNames (upval)
            local Standard, v1, v2, v3, v4, v5
            local v6 = {}
            local _ipairs = ipairs
            local buttons = u8.buttons or {}

            for i, v in _ipairs(buttons) do
                v2 = u13[v.type]

                if v2 then
                    v3 = table.clone(v2)
                    v4 = contextualMenuItemsFromJsonActions(v.subActions, u13, profileType)

                    if FFlagEnableProfilePlatformDisabledActions and v.disabledReason then
                        if not FFlagEnableCommunityVerificationModal
                            or v.type ~= Enums.ProfileActions.JoinCommunity then
                            v3.isDisabled = true
                            v3.disabledReason = if not FFlagEnableProfilePlatformDisabledReasonText then
                                nil
                            else
                                v.disabledReason
                        elseif v.disabledReason
                                == Enums.DisabledReasons.InsufficientVerificationLevelLow
                            or v.disabledReason
                                == Enums.DisabledReasons.InsufficientVerificationLevelMedium then
                            v3.icon = if not FFlagEnableCommunityVerificationModal then
                                nil
                            else
                                if not FFlagPortEnableCommunityVerificationModal then
                                    nil
                                else
                                    IconName.LockClosed
                            v5 = {}

                            v5[profileType] = function()
                                -- Line: 150
                                -- upvalues: Enums (upval), v (val), FFlagSignalsNavP3Dispatch (upval)
                                -- upvalues: NavigationCommands (upval), u2 (upval), NavigateDown (upval)
                                local v1 = {
                                    name = Enums.Screens.CommunityVerificationModal,
                                    extraProps = {disabledReason = v.disabledReason},
                                }

                                if FFlagSignalsNavP3Dispatch then
                                    return NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                                end

                                return u2(NavigateDown(v1))
                            end

                            v3.onActivated = v5
                        elseif v.disabledReason ~= Enums.DisabledReasons.InsufficientVerificationLevelHigh then
                            v3.isDisabled = true
                            v3.disabledReason = if not FFlagEnableProfilePlatformDisabledReasonText then
                                nil
                            else
                                v.disabledReason
                        else
                            v3.icon = if not FFlagEnableCommunityVerificationModal then
                                nil
                            else
                                if not FFlagPortEnableCommunityVerificationModal then
                                    nil
                                else
                                    IconName.LockClosed
                            v5 = {}

                            v5[profileType] = function()
                                -- Line: 150
                                -- upvalues: Enums (upval), v (val), FFlagSignalsNavP3Dispatch (upval)
                                -- upvalues: NavigationCommands (upval), u2 (upval), NavigateDown (upval)
                                local v1 = {
                                    name = Enums.Screens.CommunityVerificationModal,
                                    extraProps = {disabledReason = v.disabledReason},
                                }

                                if FFlagSignalsNavP3Dispatch then
                                    return NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                                end

                                return u2(NavigateDown(v1))
                            end

                            v3.onActivated = v5
                        end
                    end

                    Standard = if #v6 ~= 0 or v3.isDisabled then
                        ButtonVariant.Standard
                    else
                        v3.variant or ButtonVariant.Emphasis
                    v1 = profileMenuItemFromResolvedAction(v.type, v3, profileType)

                    if v1 then
                        table.insert(
                            v6,
                            {
                                contextualMenuItems = v4,
                                menuItem = v1,
                                buttonStyle = Standard,
                                isLoading = v3.isLoading,
                                disabledReason = v3.disabledReason,
                            }
                        )
                    end
                else
                    warn("useMapJsonToButtonList: unrecognized action type", v.type)
                end
            end

            local v7 = contextualMenuItemsFromJsonActions(u8.contextual, u13, profileType)

            if #v7 > 0 then
                table.insert(
                    v6,
                    {
                        menuItem = {
                            id = Enums.ProfileActions.ContextualOverflow,
                            displayValue = {icon = IconName.ThreeDotsHorizontal},
                            onActivated = function() -- Line: 200; upvalues: u18 (upval), EventNames (upval)
                                u18.fireAnalyticsEvent(EventNames.ContextualMenuButton)
                            end,
                        },
                        contextualMenuItems = v7,
                        buttonStyle = ButtonVariant.Standard,
                    }
                )
            end

            return v6
        end,
        {u8.buttons, u8.contextual, u13, u2, profileType, u18}
    ))
end