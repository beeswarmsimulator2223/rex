-- Script path: game:GetService("ReplicatedStorage").LocalFuncs
-- Decompile time: 1.69 ms

return {
    PlaySound = function(a1) -- Line: 3
        local u6 = game.ReplicatedStorage[a1]:Clone()
        u6.Parent = game.SoundService
        u6.Playing = true

        spawn(function() -- Line: 7; upvalues: u6 (val)
            wait(u6.TimeLength + 1)
            u6:Destroy()
        end)
    end,
}