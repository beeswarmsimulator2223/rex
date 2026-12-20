-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Resources.MicrophoneDevicePermissionsLogging
-- Decompile time: 3.36 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local AvatarChatService = game:GetService("AvatarChatService")
local u15 = game:DefineFastString("MicrophoneDevicePermissionsLoggingEventName", "microphoneDevicePermissionPrompted")

return {
    _initialized = false,
    placeId = 0,
    universeId = 0,
    placeVoiceEnabled = false,
    universeVoiceEnabled = false,
    clientSessionId = "",
    UIType = {EXPERIENCE_JOIN = 0, PROMPT_IMPRESSION = 1, PROMPT_INTERACTION = 2},
    _init = function(self, a2, a3) -- Line: 56; upvalues: AvatarChatService (val)
        self._initialized = true
        self.placeId = game.PlaceId
        self.universeId = game.GameId
        self.placeVoiceEnabled = AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.PlaceAudio)
        self.universeVoiceEnabled = AvatarChatService:IsEnabled(a2, Enum.AvatarChatServiceFeature.UniverseAudio)

        self:logExperienceJoin({didAuthorize = a3})
    end,
    _getEventPayload = function(self, a2, a3) -- Line: 68
        return {
            uiType = a2,
            uiContext = a3.uiContext,
            didAuthorize = a3.didAuthorize,
            placeId = self.placeId,
            universeId = self.universeId,
            placeVoiceEnabled = self.placeVoiceEnabled,
            universeVoiceEnabled = self.universeVoiceEnabled,
            clientSessionId = self.clientSessionId,
        }
    end,
    _isReady = function(self) -- Line: 81
        return self._initialized
    end,
    init = function(a1, a2) -- Line: 85; upvalues: AvatarChatService (val)
        if AvatarChatService.ClientFeaturesInitialized then
            a1:_init(AvatarChatService.ClientFeatures, a2)
            return
        end

        local u10 = nil
        u10 = ((AvatarChatService:GetPropertyChangedSignal("ClientFeatures")):Connect(function()
            -- Line: 90
            -- upvalues: a1 (val), AvatarChatService (upval), a2 (val), u10 (ref)
            a1:_init(AvatarChatService.ClientFeatures, a2)
            u10:Disconnect()
        end))
    end,
    logExperienceJoin = function(self, a2) -- Line: 97; upvalues: RbxAnalyticsService (val), u15 (val)
        if not self:_isReady() then
            return
        end

        RbxAnalyticsService:SendEventDeferred("client", "voice", u15, (self:_getEventPayload(self.UIType.EXPERIENCE_JOIN, a2)))
    end,
    logPromptImpression = function(a1, a2) -- Line: 110; upvalues: RbxAnalyticsService (val), u15 (val)
        if not a1:_isReady() then
            return
        end

        RbxAnalyticsService:SendEventDeferred("client", "voice", u15, (a1:_getEventPayload(a1.UIType.PROMPT_IMPRESSION, a2)))
    end,
    logPromptInteraction = function(a1, a2) -- Line: 123; upvalues: RbxAnalyticsService (val), u15 (val)
        if not a1:_isReady() then
            return
        end

        RbxAnalyticsService:SendEventDeferred("client", "voice", u15, (a1:_getEventPayload(a1.UIType.PROMPT_INTERACTION, a2)))
    end,
    setClientSessionId = function(a1, a2) -- Line: 136
        if a1:_isReady() and a1.clientSessionId ~= a2 then
            a1.clientSessionId = a2
        end
    end,
}