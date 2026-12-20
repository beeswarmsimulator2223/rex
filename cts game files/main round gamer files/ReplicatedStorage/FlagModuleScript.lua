-- Script path: game:GetService("ReplicatedStorage").FlagModuleScript
-- Decompile time: 18.74 ms

return {
    kooky = function(a1) -- Line: 5
        local RootPart = a1:FindFirstChild("RootPart", true)
        local Base = a1:FindFirstChild("Base", true)
        local u15 = a1:FindFirstChild("1", true)
        local u20 = a1:FindFirstChild("2", true)
        local u25 = a1:FindFirstChild("3", true)

        if RootPart and Base and u15 and u20 and u25 then
            local function angleLerp(a1, a2, a3) -- Line: 17
                local v1 = (a2 - a1) % 6.283185307179586

                if v1 > 3.141592653589793 then
                    v1 = v1 - 6.283185307179586
                end

                return a1 + v1 * a3
            end

            local u27 = 0
            local u28 = 0
            local u29 = nil
            u29 = (game:GetService("RunService").Heartbeat:Connect(function(a1)
                -- Line: 36
                -- upvalues: RootPart (val), u27 (ref), Base (val), u28 (ref), u15 (val), u20 (val), u25 (val)
                -- upvalues: u29 (ref)
                local AssemblyLinearVelocity = RootPart.AssemblyLinearVelocity
                local v1 = AssemblyLinearVelocity.Magnitude + workspace.GlobalWind.Magnitude
                local Y = AssemblyLinearVelocity.Y
                local v2 = RootPart.CFrame:VectorToObjectSpace(RootPart.Orientation)
                local v3 = math.min(v1 / 10, 10)
                local v4 = (math.atan2(-workspace.GlobalWind.X + AssemblyLinearVelocity.X, workspace.GlobalWind.Z - AssemblyLinearVelocity.Z))
                    * math.min(v1 / 10, 1)
                local v5 = u27
                local v6 = (v4 - v5) % 6.283185307179586

                if v6 > 3.141592653589793 then
                    v6 = v6 - 6.283185307179586
                end

                u27 = v5 + v6 * 0.1
                Base.Transform = CFrame.Angles(0, 0, (math.rad(v2.Y)) + u27)
                v4 = math.exp(-v1 / 5)
                v2 = math.clamp(1 - Y / 10, 0.5, 1.5)
                local v7 = v4 * 0.7853981633974483 * v2
                u28 = u28 + a1 * 5 * math.sqrt(v1) / 4

                if u28 >= 6.283185307179586 then
                    u28 = u28 - 6.283185307179586
                end

                u15.Transform = CFrame.Angles(v7 * 1.5, v3 * 0.008726646259971648 * math.sin(u28 * 2), v3 * 0.008726646259971648 * math.sin(u28 * 1))
                u20.Transform = CFrame.Angles(v7 * 1, v3 * 0.008726646259971648 * math.sin(u28 * 3), v3 * 0.008726646259971648 * math.sin(u28 * 2))
                u25.Transform = CFrame.Angles(v7 * 0.5, v3 * 0.008726646259971648 * math.sin(u28 * 4), v3 * 0.008726646259971648 * math.sin(u28 * 3))

                if RootPart:IsDescendantOf(workspace) then
                    return
                end

                if u29 then
                    u29:Disconnect()

                    u29 = nil
                end
            end))
        end
    end,
}