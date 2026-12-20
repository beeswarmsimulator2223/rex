-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.EventManager
-- Decompile time: 24.75 ms

local HttpService = game:GetService("HttpService")
local CrossExperience = script:FindFirstAncestor("CrossExperience")
local dependencies = require(CrossExperience.dependencies)

require(CrossExperience.Types)

local Communication = require(CrossExperience.Communication)
local Constants = require(CrossExperience.Constants)
local Actions = require(CrossExperience.Actions)
local Models = require(CrossExperience.Models)
local Utils = require(CrossExperience.Utils)
local EventQueue = require(CrossExperience.Utils.EventQueue)
local createPersistenceMiddleware = require(CrossExperience.Middlewares.createPersistenceMiddleware)
local u44 = game:DefineFastFlag("EnableCrossExpEventLogging", false)
local SharedFlags = dependencies.SharedFlags
local FFlagPartyVoiceBlockSync = SharedFlags.FFlagPartyVoiceBlockSync
local FFlagEnablePartyVoiceChangersInLua = SharedFlags.FFlagEnablePartyVoiceChangersInLua
local Cryo = dependencies.Cryo
local u49 = 0
local u53 = HttpService:GenerateGUID(false)
local u54 = {}
u54.__index = u54

function u54.new(a1, a2) -- Line: 105; upvalues: EventQueue (val), u54 (val); types: a2: boolean
    local v1 = {
        isSubscribed = false,
        observers = {},
        experienceType = a1,
        eventQueue = EventQueue.new(a2),
    }
    setmetatable(v1, u54)

    return v1
end

local function v1(a1) -- Line: 116
    return {userId = tonumber(a1.userId) or -1, isLocalUser = a1.isLocalUser}
end

function u54.notify(a1, a2, a3) -- Line: 123; upvalues: u49 (ref), u53 (val), Communication (val)
    if not a3 then
        a3 = {}
    end

    u49 = u49 + 1
    a3._seq = u49
    a3._origin = u53

    Communication.notify(a2, a3)
end

function u54:removeObserver(a2, a3) -- Line: 134; upvalues: Communication (val); types: self: table, a2: string
    Communication.removeObserver(self.experienceType, a3, a2)
end

function u54:addObserver(a2, a3) -- Line: 138; upvalues: Communication (val); types: self: table, a3: function
    table.insert(
        self.observers,
        {
            id = Communication.addObserver(
                self.experienceType,
                a2,
                function(a1) -- Line: 139; upvalues: self (val), a2 (val), a3 (val)
                    self.eventQueue:process(a2, a1, a3)
                end
            ),
            event = a2,
        }
    )
end

local u63 = createPersistenceMiddleware({storeKey = Constants.STORAGE_CEV_STORE_KEY})

function u54.subscribe(a1, a2, a3)
    -- Line: 154
    -- upvalues: u44 (val), Constants (val), Actions (val), Cryo (val), Models (val)
    -- upvalues: FFlagEnablePartyVoiceChangersInLua (val), FFlagPartyVoiceBlockSync (val)
    if a1.isSubscribed then
        return
    end

    a1.isSubscribed = true

    if a3 and u44 then
        a3:info("{}: Subscribing to the CEV Store", a1.experienceType)
    end

    a1:addObserver(
        Constants.EVENTS.PARTY_VOICE_GAME_JOIN_FAILED,
        function(a1_2)
            -- Line: 167
            -- upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval), Constants (upval)
            if a3 and u44 then
                a3:info("{}: Experience Party Voice Game Join Failed: {}", a1.experienceType, a1_2.state)
            end

            a2:dispatch(
                (Actions.VoiceStatusChanged({status = Constants.VOICE_STATUS.ERROR_RCC_CONNECTING}))
            )
        end
    )

    a1:addObserver(
        Constants.EVENTS.PARTY_VOICE_STATUS_CHANGED,
        function(a1_2)
            -- Line: 180
            -- upvalues: a3 (val), u44 (upval), a1 (val), Constants (upval), a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Experience Voice Status Changed: {}, {}, {}, {}", a1.experienceType, a1_2.status, a1_2.detail, a1_2.voiceChannelId, a1_2.voiceSessionId)
            end

            if a1_2.status == Constants.VOICE_STATUS.VOICE_CONNECTED then
                if not a1_2.voiceChannelId and a3 then
                    a3:warning("Voice channel id is expected")
                end

                if not a1_2.voiceSessionId then
                    a3:warning("Voice session id is expected")
                end
            end

            a2:dispatch(
                (Actions.VoiceStatusChanged({
                    status = a1_2.status,
                    voiceChannelId = a1_2.voiceChannelId,
                    voiceSessionId = a1_2.voiceSessionId,
                }))
            )
        end
    )

    a1:addObserver(
        Constants.EVENTS.PARTY_VOICE_EXPERIENCE_JOINED,
        function(a1_2)
            -- Line: 212
            -- upvalues: a3 (val), u44 (upval), a1 (val), Cryo (upval), a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Experience joined JobID: {}, GameID: {}, PlaceId: {}", a1.experienceType, a1_2.jobId, a1_2.gameId, a1_2.placeId)
            end

            local v1 = a1:getBackgroundStateSnapshot()
            local v2 = a1_2

            if v1 and v1.Participants then
                v2 = Cryo.Dictionary.join(v2, v1.Participants)
            end

            a2:dispatch((Actions.ExperienceJoined(v2)))
        end
    )

    a1:addObserver(
        Constants.EVENTS.PARTY_VOICE_PARTICIPANT_AUDIO_FOCUS_CHANGED,
        function(a1_2) -- Line: 234; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Participant Audio Focus Changed {} = {}", a1.experienceType, a1_2.userId, a1_2.contextId)
            end

            a2:dispatch(
                (Actions.ParticipantAudioFocusChanged({
                    userId = a1_2.userId,
                    contextId = a1_2.contextId,
                    contextIds = a1_2.contextIds,
                }))
            )
        end
    )

    a1:addObserver(
        Constants.EVENTS.PARTY_VOICE_PARTICIPANT_ADDED,
        function(a1_2)
            -- Line: 254
            -- upvalues: a3 (val), u44 (upval), a1 (val), Models (upval), FFlagEnablePartyVoiceChangersInLua (upval)
            -- upvalues: a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Participant added {}", a1.experienceType, a1_2.userId)
            end

            local v1 = Models.ParticipantModel.format({
                isActive = false,
                isMuted = false,
                isMutedLocally = false,
                userId = a1_2.userId,
                isLocalUser = a1_2.isLocalUser,
                username = a1_2.username,
                displayname = a1_2.displayname,
                isVoiceChangerActive = if not FFlagEnablePartyVoiceChangersInLua then nil else false,
                isVoiceChangerHearMyselfActive = if not FFlagEnablePartyVoiceChangersInLua then nil else false,
                selectedVoicePack = if not FFlagEnablePartyVoiceChangersInLua then nil else a1_2.selectedVoicePack,
            })
            a2:dispatch((Actions.ParticipantAdded(v1)))
        end
    )

    a1:addObserver(
        Constants.EVENTS.PARTY_VOICE_PARTICIPANT_REMOVED,
        function(a1_2) -- Line: 276; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Participant removed {}", a1.experienceType, a1_2.userId)
            end

            a2:dispatch(
                (Actions.ParticipantRemoved({
                    userId = tonumber(a1_2.userId) or -1,
                    isLocalUser = a1_2.isLocalUser,
                }))
            )
        end
    )

    a1:addObserver(
        Constants.EVENTS.PARTY_VOICE_PARTICIPANT_IS_ACTIVE,
        function(a1_2) -- Line: 286; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Participant is active {}", a1.experienceType, a1_2.userId)
            end

            a2:dispatch(
                (Actions.ParticipantIsActive({
                    userId = tonumber(a1_2.userId) or -1,
                    isLocalUser = a1_2.isLocalUser,
                }))
            )
        end
    )

    a1:addObserver(
        Constants.EVENTS.PARTY_VOICE_PARTICIPANT_IS_INACTIVE,
        function(a1_2) -- Line: 296; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Participant is inactive {}", a1.experienceType, a1_2.userId)
            end

            a2:dispatch(
                (Actions.ParticipantIsInactive({
                    userId = tonumber(a1_2.userId) or -1,
                    isLocalUser = a1_2.isLocalUser,
                }))
            )
        end
    )

    a1:addObserver(
        Constants.EVENTS.PARTY_VOICE_PARTICIPANT_WAS_MUTED,
        function(a1_2) -- Line: 306; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Participant is was muted {}", a1.experienceType, a1_2.userId)
            end

            a2:dispatch(
                (Actions.ParticipantWasMuted({
                    userId = tonumber(a1_2.userId) or -1,
                    isLocalUser = a1_2.isLocalUser,
                }))
            )
        end
    )

    a1:addObserver(
        Constants.EVENTS.PARTY_VOICE_PARTICIPANT_WAS_UNMUTED,
        function(a1_2) -- Line: 316; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Participant is was unmuted {}", a1.experienceType, a1_2.userId)
            end

            a2:dispatch(
                (Actions.ParticipantWasUnmuted({
                    userId = tonumber(a1_2.userId) or -1,
                    isLocalUser = a1_2.isLocalUser,
                }))
            )
        end
    )

    if FFlagEnablePartyVoiceChangersInLua then
        a1:addObserver(
            Constants.EVENTS.PARTY_VOICE_CHANGER_WAS_ENABLED,
            function(a1_2) -- Line: 327; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
                if a3 and u44 then
                    a3:info("{}: Participant voice changer was enabled {}", a1.experienceType, a1_2.userId)
                end

                a2:dispatch(
                    (Actions.VoiceChangerWasEnabled({
                        userId = tonumber(a1_2.userId) or -1,
                        isLocalUser = a1_2.isLocalUser,
                    }))
                )
            end
        )

        a1:addObserver(
            Constants.EVENTS.PARTY_VOICE_CHANGER_WAS_DISABLED,
            function(a1_2) -- Line: 337; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
                if a3 and u44 then
                    a3:info("{}: Participant voice changer was disabled {}", a1.experienceType, a1_2.userId)
                end

                a2:dispatch(
                    (Actions.VoiceChangerWasDisabled({
                        userId = tonumber(a1_2.userId) or -1,
                        isLocalUser = a1_2.isLocalUser,
                    }))
                )
            end
        )

        a1:addObserver(
            Constants.EVENTS.PARTY_VOICE_PACK_WAS_SET,
            function(a1_2) -- Line: 347; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
                if a3 and u44 then
                    a3:info("{}: Participant {} voice pack was set to {}", a1.experienceType, a1_2.userId, a1_2.voicePackName)
                end

                a2:dispatch(
                    (Actions.VoicePackWasSet({
                        userId = tonumber(a1_2.userId) or -1,
                        isLocalUser = a1_2.isLocalUser,
                        voicePackName = a1_2.voicePackName,
                    }))
                )
            end
        )

        a1:addObserver(
            Constants.EVENTS.PARTY_VOICE_CHANGER_FEEDBACK_WAS_ENABLED,
            function(a1_2) -- Line: 366; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
                if a3 and u44 then
                    a3:info("{}: Participant voice changer feedback was enabled {}", a1.experienceType, a1_2.userId)
                end

                a2:dispatch(
                    (Actions.VoiceChangerFeedbackWasEnabled({
                        userId = tonumber(a1_2.userId) or -1,
                        isLocalUser = a1_2.isLocalUser,
                    }))
                )
            end
        )

        a1:addObserver(
            Constants.EVENTS.PARTY_VOICE_CHANGER_FEEDBACK_WAS_DISABLED,
            function(a1_2) -- Line: 380; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
                if a3 and u44 then
                    a3:info("{}: Participant voice changer feedback was disabled {}", a1.experienceType, a1_2.userId)
                end

                a2:dispatch(
                    (Actions.VoiceChangerFeedbackWasDisabled({
                        userId = tonumber(a1_2.userId) or -1,
                        isLocalUser = a1_2.isLocalUser,
                    }))
                )
            end
        )
    end

    a1:addObserver(
        Constants.EVENTS.MUTE_PARTY_VOICE_PARTICIPANT,
        function(a1_2) -- Line: 395; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Participant is muted locally {}", a1.experienceType, a1_2.userId)
            end

            a2:dispatch(
                (Actions.MuteParticipant({
                    userId = tonumber(a1_2.userId) or -1,
                    isLocalUser = a1_2.isLocalUser,
                }))
            )
        end
    )

    a1:addObserver(
        Constants.EVENTS.UNMUTE_PARTY_VOICE_PARTICIPANT,
        function(a1_2) -- Line: 405; upvalues: a3 (val), u44 (upval), a1 (val), a2 (val), Actions (upval)
            if a3 and u44 then
                a3:info("{}: Participant is unmuted locally {}", a1.experienceType, a1_2.userId)
            end

            a2:dispatch(
                (Actions.UnmuteParticipant({
                    userId = tonumber(a1_2.userId) or -1,
                    isLocalUser = a1_2.isLocalUser,
                }))
            )
        end
    )

    if FFlagPartyVoiceBlockSync then
        a1:addObserver(
            Constants.EVENTS.PARTY_VOICE_BLOCK_PARTICIPANT,
            function(a1_2) -- Line: 416; upvalues: a3 (val), u44 (upval), a1 (val)
                if a3 and u44 then
                    a3:info("{}: Participant was blocked {} from party voice", a1.experienceType, a1_2.userId)
                end
            end
        )

        a1:addObserver(
            Constants.EVENTS.PARTY_VOICE_UNBLOCK_PARTICIPANT,
            function(a1_2) -- Line: 425; upvalues: a3 (val), u44 (upval), a1 (val)
                if a3 and u44 then
                    a3:info("{}: Participant was unblocked {} from party voice", a1.experienceType, a1_2.userId)
                end
            end
        )
    end
end

function u54.getBackgroundStateSnapshot(a1) -- Line: 434; upvalues: u63 (val), Utils (val)
    local v1 = u63.restore()

    if v1 and v1.Squad and v1.Squad.CrossExperienceVoice then
        return {
            Experience = v1.Squad.CrossExperienceVoice.Experience,
            Participants = {
                participants = Utils.stringMapToNumberMap(v1.Squad.CrossExperienceVoice.Participants.participants),
                activeUserIds = v1.Squad.CrossExperienceVoice.Participants.activeUserIds,
                publicVoiceFocusedUserIds = Utils.stringMapToNumberMap(v1.Squad.CrossExperienceVoice.Participants.publicVoiceFocusedUserIds),
            },
        }
    end

    return nil
end

function u54.restoreStateFromBackground(a1, a2, a3)
    -- Line: 452
    -- upvalues: u44 (val), HttpService (val), Actions (val)
    local v1 = a1:getBackgroundStateSnapshot()

    if v1 then
        if a3 and u44 then
            a3:info("{}: Restoring state from background {}", a1.experienceType, (HttpService:JSONEncode(v1)))
        end

        a2:dispatch((Actions.RestoreState(v1)))
    end
end

function u54.unsubscribe(a1, a2, a3) -- Line: 462; upvalues: u44 (val), Actions (val)
    if a3 and u44 then
        a3:info("{}: Unsubscribing from the CEV Store", a1.experienceType)
    end

    a2:dispatch((Actions.ExperienceLeft()))

    for i, v in ipairs(a1.observers) do
        a1:removeObserver(v.id, v.event)
    end

    a1.isSubscribed = false
    a1.observers = {}

    a1.eventQueue:reset()
end

return u54