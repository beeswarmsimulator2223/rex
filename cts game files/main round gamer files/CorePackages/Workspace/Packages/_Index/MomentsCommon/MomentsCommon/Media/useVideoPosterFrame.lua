-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Media.useVideoPosterFrame
-- Decompile time: 2.30 ms

local Parent = (script:FindFirstAncestor("MomentsCommon")).Parent
local React = require(Parent.React)
local VideoService = game:GetService("VideoService")
local Full = Enum.VideoSampleSize.Full

return function(a1) -- Line: 18; upvalues: React (val), VideoService (val), Full (val); types: a1: userdata?
    local v1, u5 = React.useState(nil)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 21; upvalues: u5 (val), a1 (val), VideoService (upval), Full (upval)
            u5(nil)

            if a1 == nil then
                return
            end

            local u4 = false
            task.spawn(function()
                -- Line: 28
                -- upvalues: VideoService (upval), a1 (upval), Full (upval), u4 (ref), u5 (upval)
                local u0 = nil
                local success, err = pcall(function()
                    -- Line: 30
                    -- upvalues: u0 (ref), VideoService (upval), a1 (upval), Full (upval)
                    u0 = VideoService:CreateVideoSamplerAsync(
                        a1,
                        {Size = Full}
                    )
                    return u0:GetSamplesAtTimesAsync({0})
                end)

                if u0 ~= nil then
                    pcall(function() -- Line: 37; upvalues: u0 (ref)
                        u0:Destroy()
                    end)
                end

                if u4 then
                    return
                end

                local v1 = if not success then nil else err[1]

                if v1 ~= nil and v1.Image ~= nil then
                    u5(v1.Image)
                end
            end)

            return function() -- Line: 50; upvalues: u4 (ref)
                u4 = true
            end
        end,
        v2
    )

    return v1
end