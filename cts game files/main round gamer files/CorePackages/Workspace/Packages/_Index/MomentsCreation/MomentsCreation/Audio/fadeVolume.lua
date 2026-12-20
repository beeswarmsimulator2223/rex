-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Audio.fadeVolume
-- Decompile time: 1.49 ms

local TweenService = game:GetService("TweenService")
local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local audioDuckingFastInts = require(Parent.MomentsCommon).Media.audioDuckingFastInts
local u19 = setmetatable(
    {},
    {__mode = "k"}
)

return function(a1, a2, a3)
    -- Line: 22
    -- upvalues: u19 (val), audioDuckingFastInts (val), TweenService (val)
    -- types: a2: number, a3: boolean?
    local attack
    local v1 = u19[a1]

    if v1 ~= nil then
        v1:Cancel()

        u19[a1] = nil
    end

    local v2 = audioDuckingFastInts.getCompressorParams()

    if (if not a3 then if not (a2 < a1.Volume) then v2.release else v2.attack else 0) <= 0 then
        a1.Volume = a2
        return
    end

    local v3 = TweenService:Create(
        a1,
        TweenInfo.new(attack, Enum.EasingStyle.Linear),
        {Volume = a2}
    )
    u19[a1] = v3

    v3:Play()
end