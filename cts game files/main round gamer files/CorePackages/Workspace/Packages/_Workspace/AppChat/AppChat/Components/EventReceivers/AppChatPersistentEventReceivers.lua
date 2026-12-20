-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.AppChatPersistentEventReceivers
-- Decompile time: 3.56 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local AppChatAccountSettingsEventReceiver = require(script.Parent.AppChatAccountSettingsEventReceiver)
local AppChatInterventionEventReceiver = require(script.Parent.AppChatInterventionEventReceiver)
local AppChatThirdPartySettingsEventReceiver = require(script.Parent.AppChatThirdPartySettingsEventReceiver)
local AppChatNotificationEventReceiver = require(script.Parent.AppChatNotificationEventReceiver)
local AppChatRemoveThirdPartyRestriction = require(script.Parent.AppChatRemoveThirdPartyRestriction)
local FFlagAppChatFriendsTabIxpEnabled = require(AppChat.Flags.FFlagAppChatFriendsTabIxpEnabled)
local u38 = nil

local function getFriendsChatExperimentExposureEventReceiver() -- Line: 15; upvalues: u38 (ref)
    if u38 == nil then
        u38 = require(script.Parent.FriendsChatExperimentExposureEventReceiver)
    end

    return u38
end

local FFlagEnableShareSheet = require(Parent.SharedFlags).FFlagEnableShareSheet
local ExternalChatMessageSenderRegistration = if not FFlagEnableShareSheet then
    nil
else
    require(script.Parent.ExternalChatMessageSenderRegistration)
local FFlagFriendsCallingClientGate_DEV = require(Parent.SharedFlags).FFlagFriendsCallingClientGate_DEV
local FFlagAppChatEphemeralSessionCoordinator = require(AppChat.Flags.FFlagAppChatEphemeralSessionCoordinator)
local FFlagFriendsCallingCallPip = require(Parent.FriendsCalling.FFlagFriendsCallingCallPip)
local EphemeralSessionCoordinator = if not FFlagAppChatEphemeralSessionCoordinator then
    nil
else
    if not FFlagFriendsCallingClientGate_DEV then
        nil
    else
        if not FFlagFriendsCallingCallPip then
            nil
        else
            require(Parent.EphemeralSessionCoordinator.EphemeralSessionCoordinator)
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")

return function(a1)
    -- Line: 44
    -- upvalues: React (val), AppChatAccountSettingsEventReceiver (val), AppChatInterventionEventReceiver (val)
    -- upvalues: ThirdPartyUserService (val), AppChatThirdPartySettingsEventReceiver (val)
    -- upvalues: AppChatRemoveThirdPartyRestriction (val), AppChatNotificationEventReceiver (val)
    -- upvalues: FFlagAppChatFriendsTabIxpEnabled (val), u38 (ref), FFlagEnableShareSheet (val)
    -- upvalues: ExternalChatMessageSenderRegistration (val), FFlagAppChatEphemeralSessionCoordinator (val)
    -- upvalues: FFlagFriendsCallingClientGate_DEV (val), FFlagFriendsCallingCallPip (val)
    -- upvalues: EphemeralSessionCoordinator (val)
    -- types: a1: table
    local v1
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v2 = {
        accountSettings = React.createElement(
            AppChatAccountSettingsEventReceiver,
            {isInExperience = a1.isInExperience}
        ),
    }
    v2.intervention = React.createElement(
        AppChatInterventionEventReceiver,
        {}
    )
    v2.thirdPartySettings = React.createElement(if ThirdPartyUserService == nil then AppChatRemoveThirdPartyRestriction else if not ThirdPartyUserService:IsChatRestrictionSupported() then AppChatRemoveThirdPartyRestriction else AppChatThirdPartySettingsEventReceiver)
    v2.notification = React.createElement(
        AppChatNotificationEventReceiver,
        {isInExperience = a1.isInExperience}
    )

    if not FFlagAppChatFriendsTabIxpEnabled or not a1.isInExperience then
        v1 = nil
    else
        local createElement_5 = React.createElement

        if u38 == nil then
            u38 = require(script.Parent.FriendsChatExperimentExposureEventReceiver)
        end

        v1 = createElement_5(u38)
    end

    v2.friendsChatExperimentExposure = v1
    v2.externalChatMessageSenderRegistration = if not FFlagEnableShareSheet then
        nil
    else
        React.createElement(
            ExternalChatMessageSenderRegistration,
            {isInExperience = a1.isInExperience}
        )
    v2.ephemeralSessionCoordinator = if not FFlagAppChatEphemeralSessionCoordinator then
        nil
    else
        if not FFlagFriendsCallingClientGate_DEV then
            nil
        else
            if not FFlagFriendsCallingCallPip then
                nil
            else
                React.createElement(EphemeralSessionCoordinator)

    return createElement(Fragment, nil, v2)
end