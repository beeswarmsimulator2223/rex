-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Components.onClickedCameraIndicator
-- Decompile time: 1.01 ms

local FaceAnimatorService = game:GetService("FaceAnimatorService")
local Modules = game:GetService("CoreGui").RobloxGui.Modules
local u17 = (require(Modules.SelfView.Analytics)).new()
local publicApi = require(Modules.SelfView.publicApi)
local toggleSelfViewSignal = require(Modules.SelfView.toggleSelfViewSignal)

return function()
    -- Line: 9
    -- upvalues: FaceAnimatorService (val), u17 (val), publicApi (val), toggleSelfViewSignal (val)
    if FaceAnimatorService and FaceAnimatorService:IsStarted() then
        FaceAnimatorService.VideoAnimationEnabled = not FaceAnimatorService.VideoAnimationEnabled
        u17:setLastCtx("bubbleChatToggle")

        local v1 = publicApi.getSelfViewIsOpenAndVisible()

        if FaceAnimatorService.VideoAnimationEnabled and not v1 then
            toggleSelfViewSignal:fire()
        end
    end
end