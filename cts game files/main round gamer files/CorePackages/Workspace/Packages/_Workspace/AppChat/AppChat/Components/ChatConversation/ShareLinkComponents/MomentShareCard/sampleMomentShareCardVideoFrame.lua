-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.sampleMomentShareCardVideoFrame
-- Decompile time: 2.06 ms

local VideoService = game:GetService("VideoService")
local Full = Enum.VideoSampleSize.Full

return function(a1, a2) -- Line: 6; upvalues: VideoService (val), Full (val); types: a1: userdata
    local u3 = a2

    if not u3 then
        u3 = VideoService
    end

    local u4 = nil
    local success, err = pcall(function() -- Line: 9; upvalues: u4 (ref), u3 (val), a1 (val), Full (upval)
        u4 = u3:CreateVideoSamplerAsync(
            a1,
            {Size = Full}
        )
        return u4:GetSamplesAtTimesAsync({0})
    end)

    if u4 ~= nil then
        pcall(function() -- Line: 16; upvalues: u4 (ref)
            u4:Destroy()
        end)
    end

    if not success then
        return nil
    end

    local v1 = err[1]

    return if v1 == nil then nil else v1.Image
end