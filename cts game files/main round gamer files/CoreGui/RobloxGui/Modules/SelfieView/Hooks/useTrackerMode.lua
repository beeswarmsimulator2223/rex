-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Hooks.useTrackerMode
-- Decompile time: 3.61 ms

local Packages = (game:GetService("CorePackages")).Packages
local React = require(Packages.React)
local VideoCaptureService = game:GetService("VideoCaptureService")
local FaceAnimatorService = game:GetService("FaceAnimatorService")
local FaceChatUtils = require(script.Parent.Parent.Utils.FaceChatUtils)
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local u41 = require(RobloxGui.Modules.SelfView.Analytics).new()
local TrackerMode = Enum.TrackerMode
local v1 = FaceChatUtils.getTrackerMode()
local u49 = true

if v1 ~= TrackerMode.Video then
    u49 = v1 == TrackerMode.AudioVideo
end

local u56 = true

if v1 ~= TrackerMode.Audio then
    u56 = v1 == TrackerMode.AudioVideo
end

return function()
    -- Line: 23
    -- upvalues: React (val), TrackerMode (val), FaceChatUtils (val), u49 (ref), u41 (val), u56 (ref)
    -- upvalues: VideoCaptureService (val), FaceAnimatorService (val)
    local v1, u5 = React.useState(TrackerMode.None)
    local u9 = React.useCallback(function()
        -- Line: 26
        -- upvalues: FaceChatUtils (upval), TrackerMode (upval), u49 (upval), u41 (upval), u56 (upval), u5 (val)
        local v1 = FaceChatUtils.getTrackerMode()
        local v2 = true

        if v1 ~= TrackerMode.Video then
            v2 = v1 == TrackerMode.AudioVideo
        end

        if v2 ~= u49 then
            u41:reportCamState(v2)

            u49 = v2
        end

        local v3 = true

        if v1 ~= TrackerMode.Audio then
            v3 = v1 == TrackerMode.AudioVideo
        end

        if v3 ~= u56 then
            u41:reportMicState(v3)

            u56 = v3
        end

        u5(v1)
    end)

    React.useEffect(
        function() -- Line: 45; upvalues: VideoCaptureService (upval), u9 (val), FaceAnimatorService (upval)
            if not VideoCaptureService then
                return function() -- Line: 63
                end
            end

            u9()

            local u8 = VideoCaptureService.Started:Connect(u9)
            local u14 = VideoCaptureService.Stopped:Connect(u9)
            local u20 = VideoCaptureService.DevicesChanged:Connect(u9)
            local u29 = (FaceAnimatorService:GetPropertyChangedSignal("VideoAnimationEnabled")):Connect(u9)
            local u38 = (FaceAnimatorService:GetPropertyChangedSignal("AudioAnimationEnabled")):Connect(u9)

            return function() -- Line: 55; upvalues: u8 (val), u14 (val), u20 (val), u29 (val), u38 (val)
                u8:Disconnect()
                u14:Disconnect()
                u20:Disconnect()
                u29:Disconnect()
                u38:Disconnect()
            end
        end,
        {}
    )

    return v1
end