-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.WaveScript
-- Decompile time: 1.86 ms

local u0 = nil
workspace.Map.ChildAdded:Connect(function(a1) -- Line: 3; upvalues: u0 (ref)
    if a1.Name == "Karelia" then
        u0 = (require(game.ReplicatedStorage.Wave)).new((((workspace.Map:WaitForChild("Karelia")):WaitForChild("WaveMesh")):WaitForChild("Plane")))
        u0:ConnectHeartbeat()
    end
end)

workspace.Map.ChildRemoved:Connect(function(a1) -- Line: 12; upvalues: u0 (ref)
    if u0 then
        u0:Destroy()
    end
end)