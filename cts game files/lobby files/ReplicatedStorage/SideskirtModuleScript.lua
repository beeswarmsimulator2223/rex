-- Script path: game:GetService("ReplicatedStorage").SideskirtModuleScript
-- Decompile time: 6.03 ms

return {
    createAntenna = function(a1, a2, a3) -- Line: 4
        local u3 = nil
        local _next = next
        local Children, Children_2 = a1:GetChildren()

        for k, v in _next, Children, Children_2 do
            if v:FindFirstChildWhichIsA("Bone") then
                u3 = v
                break
            end
        end

        if not u3 then
            error("CANNOT FIND ROOTPART WITH BONE")
        end

        local u39 = u3.Size.Y / u3.Size.X / u3.Size.X / 1000 * a3
        local u51 = (require(game.ReplicatedStorage.SpringModule)).new(u3.Bone["Bone.001"].Orientation, (Vector3.new(0, 0, 0)))
        u51.zeta = 0.1 / u39
        u51.omega = 20 / u39
        local AssemblyLinearVelocity = u3.AssemblyLinearVelocity
        local u60 = game:GetService("RunService")
        local u61 = nil

        local function onHeartbeat(a1)
            -- Line: 29
            -- upvalues: u3 (ref), AssemblyLinearVelocity (ref), u51 (val), u39 (val)
            if script.Parent and script.Parent.Parent then
                local AssemblyLinearVelocity_2 = u3.AssemblyLinearVelocity
                local v1 = (AssemblyLinearVelocity_2 - AssemblyLinearVelocity) / a1
                AssemblyLinearVelocity = AssemblyLinearVelocity_2
                local v2 = u3.CFrame:VectorToObjectSpace(AssemblyLinearVelocity_2)
                local v3 = (Vector3.new(workspace.Gravity * math.sin((math.rad(u3.Orientation.Z))), 0, -workspace.Gravity * (math.sin((math.rad(u3.Orientation.X))))))
                    * 10
                local v4 = u3.CFrame:VectorToObjectSpace(v1) + v3
                u51.target = (Vector3.new((math.sign(v2.X)) * math.sqrt((math.abs(v2.X))) * 0.5 + (math.sign(v4.X)) * math.sqrt((math.abs(v4.X))) * 0.5, 0, 0))
                    * u39

                u51:update(a1)

                u3.Bone["Bone.001"].Orientation = Vector3.new((math.clamp(u51.pos.X, -180, 60, 0, 0)))
            end
        end

        script.AncestryChanged:Connect(function()
            -- Line: 51
            -- upvalues: a2 (val), u61 (ref), u60 (val), onHeartbeat (val)
            if a2:IsDescendantOf(workspace) then
                u61 = u60.Heartbeat:Connect(onHeartbeat)
                return
            end

            if u61 then
                u61:Disconnect()

                u61 = nil
            end
        end)

        if a2:IsDescendantOf(workspace) then
            u61 = (u60.Heartbeat:Connect(onHeartbeat))
        elseif u61 then
            u61:Disconnect()

            u61 = nil
        end
    end,
}