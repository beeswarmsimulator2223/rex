-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Audio.startAudioOnLoad
-- Decompile time: 0.94 ms

return function(a1, a2) -- Line: 5; types: a1: userdata, a2: function
    local v1 = (a1:GetPropertyChangedSignal("IsReady")):Connect(function() -- Line: 6; upvalues: a1 (val), a2 (val)
        if not a1.IsReady then
            return
        end

        a1.TimePosition = a1.PlaybackRegion.Min

        if a2() then
            a1.PlaybackSpeed = 1

            if not a1.IsPlaying then
                a1:Play()
            end
        end
    end)

    if not a1.IsReady then
        return v1
    end

    a1.TimePosition = a1.PlaybackRegion.Min

    if a2() then
        a1.PlaybackSpeed = 1

        if not a1.IsPlaying then
            a1:Play()
        end
    end

    return v1
end