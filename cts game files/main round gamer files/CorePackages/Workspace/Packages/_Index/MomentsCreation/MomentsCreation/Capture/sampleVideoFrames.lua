-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Capture.sampleVideoFrames
-- Decompile time: 1.94 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local GetFFlagMomentsTTSAudioOverlay = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)

return function(a1, a2, a3, a4, a5)
    -- Line: 25
    -- upvalues: GetFFlagMomentsTTSAudioOverlay (val)
    -- types: a1: userdata, a2: number, a3: function, a4: number?
    task.spawn(function()
        -- Line: 32
        -- upvalues: a5 (val), a1 (val), a4 (val), GetFFlagMomentsTTSAudioOverlay (upval), a2 (val), a3 (val)
        local success, err = pcall(function()
            -- Line: 33
            -- upvalues: a5 (upval), a1 (upval), a4 (upval), GetFFlagMomentsTTSAudioOverlay (upval), a2 (upval)
            local v1 = (a5 or game:GetService("VideoService")):CreateVideoSamplerAsync(a1)
            local v2 = a4 or 0
            local v3 = {}
            local v4 = if not GetFFlagMomentsTTSAudioOverlay then
                math.floor(a2)
            else
                math.max(1, (math.floor(a2)))
            local v5 = v4 - 1

            for i = 0, v5 do
                table.insert(v3, v2 + i)
            end

            return v1:GetSamplesAtTimesAsync(v3)
        end)

        if success then
            a3(err)
            return
        end

        a3({})
    end)
end