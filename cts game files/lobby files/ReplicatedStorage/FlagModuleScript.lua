-- Script path: game:GetService("ReplicatedStorage").FlagModuleScript
-- Decompile time: 5.73 ms

return {
    kooky = function(a1) -- Line: 5
        local RootPart = a1:WaitForChild("RootPart")
        local Base = RootPart:WaitForChild("Base")
        local u12 = Base:WaitForChild("1")
        local u16 = u12:WaitForChild("2")
        local u20 = u16:WaitForChild("3")

        if RootPart and Base and u12 and u16 and u20 then
            local function angleLerp(a1, a2, a3) -- Line: 17
                local v1 = (a2 - a1) % 6.283185307179586

                if v1 > 3.141592653589793 then
                    v1 = v1 - 6.283185307179586
                end

                return a1 + v1 * a3
            end

            local u22 = 0
            local u23 = 0
            local u24 = nil
            u24 = (game:GetService("RunService").Heartbeat:Connect(function(a1)
                -- Line: 36
                -- upvalues: RootPart (val), u22 (ref), Base (val), u23 (ref), u12 (val), u16 (val), u20 (val)
                -- upvalues: u24 (ref)
                local AssemblyLinearVelocity = RootPart.AssemblyLinearVelocity
                local v1 = AssemblyLinearVelocity.Magnitude + workspace.GlobalWind.Magnitude
                local Y = AssemblyLinearVelocity.Y
                local v2 = RootPart.CFrame:VectorToObjectSpace(RootPart.Orientation)
                local v3 = math.min(v1 / 10, 10)
                local v4 = (math.atan2(-workspace.GlobalWind.X + AssemblyLinearVelocity.X, workspace.GlobalWind.Z - AssemblyLinearVelocity.Z))
                    * math.min(v1 / 10, 1)
                local v5 = u22
                local v6 = (v4 - v5) % 6.283185307179586

                if v6 > 3.141592653589793 then
                    v6 = v6 - 6.283185307179586
                end

                u22 = v5 + v6 * 0.1
                Base.Transform = CFrame.Angles(0, 0, (math.rad(v2.Y)) + u22)
                v4 = math.exp(-v1 / 5)
                v2 = math.clamp(1 - Y / 10, 0.5, 1.5)
                local v7 = v4 * 0.7853981633974483 * v2
                u23 = u23 + a1 * 5 * math.sqrt(v1) / 4

                if u23 >= 6.283185307179586 then
                    u23 = u23 - 6.283185307179586
                end

                u12.Transform = CFrame.Angles(v7 * 1.5, v3 * 0.008726646259971648 * math.sin(u23 * 2), v3 * 0.008726646259971648 * math.sin(u23 * 1))
                u16.Transform = CFrame.Angles(v7 * 1, v3 * 0.008726646259971648 * math.sin(u23 * 3), v3 * 0.008726646259971648 * math.sin(u23 * 2))
                u20.Transform = CFrame.Angles(v7 * 0.5, v3 * 0.008726646259971648 * math.sin(u23 * 4), v3 * 0.008726646259971648 * math.sin(u23 * 3))

                if RootPart:IsDescendantOf(workspace) then
                    return
                end

                if u24 then
                    u24:Disconnect()

                    u24 = nil
                end
            end))

            return
        end

        error("Flag components not found")
    end,
}