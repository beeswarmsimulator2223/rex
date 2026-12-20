-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.makeVideoCaptureInProgressHandler
-- Decompile time: 4.22 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local default = require(Parent.VoiceChatCore).CoreVoiceManager.default
local default_2 = require(Parent.VoiceChat).GlobalVoiceManager.default
local EventNames = require(Parent_2.Analytics.EventNames)
local VideoCaptureStarted = require(Parent_2.Actions.VideoCaptureStarted)
local VideoCaptureStopped = require(Parent_2.Actions.VideoCaptureStopped)

require(Parent_2.Types)

local CaptureTriggerType = require(Parent_2.Enums.CaptureTriggerType)
local Constants = require(Parent_2.Constants)
local GetFFlagEnableVoiceChatMuteForVideoCaptures = require(Parent.SharedFlags).GetFFlagEnableVoiceChatMuteForVideoCaptures
local GetFFlagEnableCrossExperienceVoiceCaptureMute = require(Parent.SharedFlags).GetFFlagEnableCrossExperienceVoiceCaptureMute

local function maybeMuteVoiceChat(a1)
    -- Line: 22
    -- upvalues: GetFFlagEnableCrossExperienceVoiceCaptureMute (val), default_2 (val), default (val)
    -- upvalues: GetFFlagEnableVoiceChatMuteForVideoCaptures (val)
    -- types: a1: boolean
    if game:GetEngineFeature("ReenableMomentsVoice") then
        return
    end

    if GetFFlagEnableCrossExperienceVoiceCaptureMute() then
        if not a1 then
            default_2:UnmuteAll("Capture")
        else
            default_2:MuteAll("Capture")
        end
    end

    if default:UserVoiceEnabled() and default:IsInitialized() then
        if not GetFFlagEnableCrossExperienceVoiceCaptureMute() then
            default:MuteAll(a1, "Capture")
        end

        if GetFFlagEnableVoiceChatMuteForVideoCaptures then
            if a1 then
                default:RequestHidePublicVoiceUI()
                return
            end

            default:RequestShowPublicVoiceUI()
        end
    end
end

return function(a1, a2, a3)
    -- Line: 47
    -- upvalues: Constants (val), VideoCaptureStarted (val), CaptureTriggerType (val), maybeMuteVoiceChat (val)
    -- upvalues: EventNames (val), VideoCaptureStopped (val)
    -- types: a3: function
    return function(a1_2, a2)
        -- Line: 52
        -- upvalues: a1 (val), Constants (upval), VideoCaptureStarted (upval), CaptureTriggerType (upval)
        -- upvalues: maybeMuteVoiceChat (upval), a3 (val), EventNames (upval), VideoCaptureStopped (upval)
        -- types: a1_2: boolean
        local status = a1:getState()[Constants.RoduxKey].IsVideoCaptureActive.status

        if a1_2 and not status then
            a1:dispatch((VideoCaptureStarted(a2)))

            if a2 == CaptureTriggerType.UserCapture or a2 == CaptureTriggerType.DeveloperCapture then
                maybeMuteVoiceChat(true)
            end

            if a2 == CaptureTriggerType.DeveloperCapture then
                a3(EventNames.CapturesVideoCaptureDevApiStarted)
            end

            a3(
                EventNames.CapturesVideoCaptureStarted,
                {triggerType = a2}
            )

            return
        end

        if not a1_2 and status then
            a1:dispatch((VideoCaptureStopped(a2)))

            if a2 == CaptureTriggerType.UserCapture or a2 == CaptureTriggerType.DeveloperCapture then
                maybeMuteVoiceChat(false)
            end

            if a2 == CaptureTriggerType.DeveloperCapture then
                a3(EventNames.CapturesVideoCaptureDevApiEnded)
            end

            a3(
                EventNames.CapturesVideoCaptureStopped,
                {triggerType = a2}
            )
        end
    end
end