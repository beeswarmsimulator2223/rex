-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.CallAction
-- Decompile time: 5.50 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Foundation = require(Parent.Foundation)
local FFlagFriendsCallingClientGate_DEV = (require(Parent.SharedFlags)).FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingDebugTraceLua = require(Parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local logFriendsCallingTelemetry = require(Parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(Parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(Parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(Parent.FriendsCalling.FriendsCallingTelemetrySurface)
local u41 = (require(Parent.Loggers)).Logger:new(script.Name)
local ButtonVariant = Foundation.Enums.ButtonVariant
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local v1 = {}
local Call = Enums.ProfileActions.Call
v1[Call] = if not FFlagFriendsCallingClientGate_DEV then
    nil
else
    function(a1)
        -- Line: 23
        -- upvalues: ButtonVariant (val), ProfileTypes (val), Enums (val), EventNames (val)
        -- upvalues: FFlagFriendsCallingDebugTraceLua (val), logFriendsCallingTelemetry (val)
        -- upvalues: FriendsCallingTelemetrySurface (val), FriendsCallingTelemetryEvent (val)
        -- upvalues: FriendsCallingTelemetryEventType (val), u41 (val)
        local v1 = {
            text = "Call",
            variant = ButtonVariant.Standard,
            isDisabled = a1.isCallButtonDisabled,
        }
        local v2 = {}

        v2[ProfileTypes.User] = function()
            -- Line: 29
            -- upvalues: a1 (val), Enums (upval), EventNames (upval), FFlagFriendsCallingDebugTraceLua (upval)
            -- upvalues: logFriendsCallingTelemetry (upval), FriendsCallingTelemetrySurface (upval)
            -- upvalues: FriendsCallingTelemetryEvent (upval), FriendsCallingTelemetryEventType (upval), u41 (upval)
            if a1.buttonSurface ~= Enums.ButtonSurface.ContextualMenu then
                a1.analytics.fireAnalyticsEvent(
                    EventNames.CTAButtonCall,
                    {buttonSurface = a1.buttonSurface}
                )
            else
                a1.analytics.fireAnalyticsEvent(
                    EventNames.ContextualMenuButtonCall,
                    {buttonSurface = a1.buttonSurface}
                )
            end

            local friendsCallingService = a1.friendsCallingService

            if not friendsCallingService then
                friendsCallingService = game:GetService("FriendsCallingService")
            end

            if FFlagFriendsCallingDebugTraceLua then
                logFriendsCallingTelemetry(
                    FriendsCallingTelemetrySurface.Profile,
                    FriendsCallingTelemetryEvent.UserStartCall,
                    FriendsCallingTelemetryEventType.UserAction,
                    nil,
                    {buttonSurface = a1.buttonSurface}
                )
            end

            local success, err = pcall(function() -- Line: 54; upvalues: friendsCallingService (val), a1 (upval)
                friendsCallingService:StartCall({participantIds = {(tonumber(a1.profileId))}})
            end)

            if not success then
                if FFlagFriendsCallingDebugTraceLua then
                    logFriendsCallingTelemetry(
                        FriendsCallingTelemetrySurface.Profile,
                        FriendsCallingTelemetryEvent.UserStartCallFailed,
                        FriendsCallingTelemetryEventType.Error,
                        nil,
                        {buttonSurface = a1.buttonSurface, error = tostring(err)}
                    )
                end

                u41:debug("FriendsCallingService:StartCall failed: {}", err)
            end
        end

        v1.onActivated = v2

        return v1
    end

return v1