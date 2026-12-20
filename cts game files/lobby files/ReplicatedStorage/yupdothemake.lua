-- Script path: game:GetService("ReplicatedStorage").yupdothemake
-- Decompile time: 133.77 ms

return {
    YUH = function(a1) -- Line: 3
        local v1, v2

        if a1:FindFirstChild("WheelsFolder") then
            a1.WheelsFolder:Destroy()
        end

        if a1:FindFirstChild("Left") then
            a1.Left:Destroy()
        end

        if a1:FindFirstChild("Right") then
            a1.Right:Destroy()
        end

        local v3 = Instance.new("Folder", a1)
        v3.Name = "WheelsFolder"
        local v4 = Instance.new("Folder", v3)
        v4.Name = "Left"
        v4 = Instance.new("Folder", v3)
        v4.Name = "Right"
        local Value = a1.Config.WheelCount.Value
        local Value_2 = a1.Config.ChassisWidth.Value
        local Value_3 = a1.Config.WheelSpacing.Value
        local Value_4 = a1.Config.WheelTypeRoad.Value
        local Value_5 = a1.Config.SpringLength.Value
        local Value_6 = a1.Config.TrackWidth.Value
        local Value_7 = a1.Config.WheelSize.Value
        local Value_8 = a1.Config.TrackThickness.Value
        local Value_9 = a1.Config.WheelTypeIdle.Value
        local Value_10 = a1.Config.WheelTypeDrive.Value
        local Value_11 = a1.Config.FrontWheelHeight.Value
        local Value_12 = a1.Config.FrontWheelDistance.Value
        local Value_13 = a1.Config.RearWheelHeight.Value
        local Value_14 = a1.Config.RearWheelDistance.Value
        local Value_15 = a1.Config.FrontWheelSize.Value
        local Value_16 = a1.Config.RearWheelSize.Value

        for i = 1, Value do
            v1 = game.ReplicatedStorage.Wheels.Road:FindFirstChild(Value_4):Clone()
            v1.Material = Enum.Material.Metal
            v1.BrickColor = BrickColor.new("Sand green")
            v1.Parent = (a1:WaitForChild("WheelsFolder")):WaitForChild("Left")
            v1.Anchored = true
            v1.Orientation = Vector3.new(0, 0, 180)
            v1.Position = a1.HullNode.Position
                + Vector3.new(-Value_2 / 2, 0, -Value_3 * Value / 2 + Value_3 / 2 + Value_3 * (i - 1))
                + Vector3.new(0, -Value_5 * 0.85, 0)
            v1.Name = "LeftWheel" .. i
            v1.Size = Vector3.new(Value_6 * 0.8, Value_7 - Value_8 * 2, Value_7 - Value_8 * 2)
            v2 = game.ReplicatedStorage.Wheels.Road:FindFirstChild(Value_4):Clone()
            v2.Material = Enum.Material.Metal
            v2.BrickColor = BrickColor.new("Sand green")
            v2.Parent = (a1:WaitForChild("WheelsFolder")):WaitForChild("Right")
            v2.Anchored = true
            v2.Orientation = Vector3.new(0, 0, 0)
            v2.Position = a1.HullNode.Position
                + Vector3.new(Value_2 / 2, 0, -Value_3 * Value / 2 + Value_3 / 2 + Value_3 * (i - 1))
                + Vector3.new(0, -Value_5 * 0.85, 0)
            v2.Name = "RightWheel" .. i
            v2.Size = Vector3.new(Value_6 * 0.8, Value_7 - Value_8 * 2, Value_7 - Value_8 * 2)
        end

        local v5 = game.ReplicatedStorage.Wheels.Idle:FindFirstChild(Value_9):Clone()
        v5.Material = Enum.Material.Metal
        v5.BrickColor = BrickColor.new("Sand green")
        v5.Parent = (a1:WaitForChild("WheelsFolder")):WaitForChild("Right")
        v5.Position = a1.HullNode.Position
            + Vector3.new(Value_2 / 2, -Value_5 + Value_11, -Value_3 * Value / 2 + Value_3 / 2 - Value_12)
        v5.Orientation = Vector3.new(0, 0, 0)
        v5.Size = Value_15 * Vector3.new(1, 0.8999999761581421, 0.8999999761581421)
        local v6 = game.ReplicatedStorage.Wheels.Drive:FindFirstChild(Value_10):Clone()
        v6.Material = Enum.Material.Metal
        v6.BrickColor = BrickColor.new("Sand green")
        v6.Parent = (a1:WaitForChild("WheelsFolder")):WaitForChild("Right")
        v6.Position = a1.HullNode.Position
            + Vector3.new(Value_2 / 2, -Value_5 + Value_13, Value_3 * Value / 2 - Value_3 / 2 + Value_14)
        v6.Orientation = Vector3.new(0, 0, 0)
        v6.Size = Value_16 * Vector3.new(1, 0.8999999761581421, 0.8999999761581421)
        local v7 = ((a1:WaitForChild("WheelsFolder")):WaitForChild("Right")):FindFirstChild("RightWheel" .. Value)
        v6 = ((a1:WaitForChild("WheelsFolder")):WaitForChild("Right")):FindFirstChild("RightWheel1")
        v5 = math.deg((math.atan((Value_13 - Value_5 * 0.15 + Value_8) / Value_14)) - (math.sin((math.atan(Value_16.Y / 2 + Value_8 - Value_7 / 2)) / (math.sqrt(Value_14 ^ 2 + (Value_13 - Value_5 * 0.15 + Value_8) ^ 2)))))
            + -90
        v2 = a1.HullNode.Position
            + Vector3.new(0, (Value_16.Y / 2 - Value_8 / 2) * math.sin((math.rad(v5))), (Value_16.Y / 2 - Value_8 / 2) * (math.cos((math.rad(v5)))))
            + Vector3.new(Value_2 / 2, -Value_5 * 1.15 + Value_13, Value_3 * Value / 2 - Value_3 / 2 + Value_14)
        v1 = v7.Position
            + Vector3.new(0, (Value_7 / 2 - Value_8 / 2) * math.sin((math.rad(v5))), (Value_7 / 2 - Value_8 / 2) * (math.cos((math.rad(v5)))))
        v7 = Instance.new("Part", (a1:WaitForChild("WheelsFolder")):WaitForChild("Right"))
        v7.Anchored = true
        v7.Material = Enum.Material.Metal
        v7.BrickColor = BrickColor.new("Flint")
        v7.Size = Vector3.new(Value_6, (v2 - v1).Magnitude, Value_8)
        v7.Position = (v1 + v2) / 2
        v7.Orientation = Vector3.new(-v5, 0, 0)
        v7 = 90
            - math.deg((math.atan((Value_11 - Value_5 * 0.15 + Value_8) / Value_12)) - (math.sin((math.atan(Value_15.Y / 2 + Value_8 - Value_7 / 2)) / (math.sqrt(Value_12 ^ 2 + (Value_11 - Value_5 * 0.15 + Value_8) ^ 2)))))
        v5 = a1.HullNode.Position
            + Vector3.new(0, (-Value_15.Y / 2 + Value_8 / 2) * math.sin((math.rad(v7))), (-Value_15.Y / 2 + Value_8 / 2) * (math.cos((math.rad(v7)))))
            + Vector3.new(Value_2 / 2, -Value_5 * 1.15 + Value_11, -Value_3 * Value / 2 + Value_3 / 2 - Value_12)
        v2 = v6.Position
            + Vector3.new(0, (-Value_7 / 2 + Value_8 / 2) * math.sin((math.rad(v7))), (-Value_7 / 2 + Value_8 / 2) * (math.cos((math.rad(v7)))))
        v6 = Instance.new("Part", (a1:WaitForChild("WheelsFolder")):WaitForChild("Right"))
        v6.Anchored = true
        v6.Material = Enum.Material.Metal
        v6.BrickColor = BrickColor.new("Flint")
        v6.Size = Vector3.new(Value_6, (v5 - v2).Magnitude, Value_8)
        v6.Position = (v2 + v5) / 2
        v6.Orientation = Vector3.new(-v7, 0, 0)
        local v8 = Value - 1

        for j = 1, v8 do
            v7 = Instance.new("Part", (a1:WaitForChild("WheelsFolder")):WaitForChild("Right"))
            v7.Size = Vector3.new(Value_6, Value_8, Value_3)
            v7.Material = Enum.Material.Metal
            v7.BrickColor = BrickColor.new("Flint")
            v7.Position = ((((a1:WaitForChild("WheelsFolder")):WaitForChild("Right")):WaitForChild("RightWheel" .. j)).Position
                + ((a1:WaitForChild("WheelsFolder")):WaitForChild("Right")):WaitForChild("RightWheel" .. j + 1).Position)
                / 2
                - Vector3.new(0, Value_7 / 2 + Value_8 / 2, 0)
        end

        local v9 = game.ReplicatedStorage.Wheels.Idle:FindFirstChild(Value_9):Clone()
        v9.Material = Enum.Material.Metal
        v9.BrickColor = BrickColor.new("Sand green")
        v9.Parent = (a1:WaitForChild("WheelsFolder")):WaitForChild("Left")
        v9.Position = a1.HullNode.Position
            + Vector3.new(-Value_2 / 2, -Value_5 + Value_11, -Value_3 * Value / 2 + Value_3 / 2 - Value_12)
        v9.Orientation = Vector3.new(0, 0, 0)
        v9.Size = Value_15 * Vector3.new(1, 0.8999999761581421, 0.8999999761581421)
        local v10 = game.ReplicatedStorage.Wheels.Drive:FindFirstChild(Value_10):Clone()
        v10.Material = Enum.Material.Metal
        v10.BrickColor = BrickColor.new("Sand green")
        v10.Parent = (a1:WaitForChild("WheelsFolder")):WaitForChild("Left")
        v10.Position = a1.HullNode.Position
            + Vector3.new(-Value_2 / 2, -Value_5 + Value_13, Value_3 * Value / 2 - Value_3 / 2 + Value_14)
        v10.Orientation = Vector3.new(0, 0, 0)
        v10.Size = Value_16 * Vector3.new(1, 0.8999999761581421, 0.8999999761581421)
        local v11 = ((a1:WaitForChild("WheelsFolder")):WaitForChild("Left")):FindFirstChild("LeftWheel" .. Value)
        local v12 = ((a1:WaitForChild("WheelsFolder")):WaitForChild("Left")):FindFirstChild("LeftWheel1")
        v6 = math.deg((math.atan((Value_13 - Value_5 * 0.15 + Value_8) / Value_14)) - (math.sin((math.atan(Value_16.Y / 2 + Value_8 - Value_7 / 2)) / (math.sqrt(Value_14 ^ 2 + (Value_13 - Value_5 * 0.15 + Value_8) ^ 2)))))
            + -90
        v5 = a1.HullNode.Position
            + Vector3.new(0, (Value_16.Y / 2 - Value_8 / 2) * math.sin((math.rad(v6))), (Value_16.Y / 2 - Value_8 / 2) * (math.cos((math.rad(v6)))))
            + Vector3.new(-Value_2 / 2, -Value_5 * 1.15 + Value_13, Value_3 * Value / 2 - Value_3 / 2 + Value_14)
        local v13 = v11.Position
            + Vector3.new(0, (Value_7 / 2 - Value_8 / 2) * math.sin((math.rad(v6))), (Value_7 / 2 - Value_8 / 2) * (math.cos((math.rad(v6)))))
        local v14 = Instance.new("Part", (a1:WaitForChild("WheelsFolder")):WaitForChild("Left"))
        v14.Anchored = true
        v14.Material = Enum.Material.Metal
        v14.BrickColor = BrickColor.new("Flint")
        v14.Size = Vector3.new(Value_6, (v5 - v13).Magnitude, Value_8)
        v14.Position = (v13 + v5) / 2
        v14.Orientation = Vector3.new(-v6, 0, 0)
        v13 = 90
            - math.deg((math.atan((Value_11 - Value_5 * 0.15 + Value_8) / Value_12)) - (math.sin((math.atan(Value_15.Y / 2 + Value_8 - Value_7 / 2)) / (math.sqrt(Value_12 ^ 2 + (Value_11 - Value_5 * 0.15 + Value_8) ^ 2)))))
        v14 = a1.HullNode.Position
            + Vector3.new(0, (-Value_15.Y / 2 + Value_8 / 2) * math.sin((math.rad(v13))), (-Value_15.Y / 2 + Value_8 / 2) * (math.cos((math.rad(v13)))))
            + Vector3.new(-Value_2 / 2, -Value_5 * 1.15 + Value_11, -Value_3 * Value / 2 + Value_3 / 2 - Value_12)
        local v15 = v12.Position
            + Vector3.new(0, (-Value_7 / 2 + Value_8 / 2) * math.sin((math.rad(v13))), (-Value_7 / 2 + Value_8 / 2) * (math.cos((math.rad(v13)))))
        local v16 = Instance.new("Part", (a1:WaitForChild("WheelsFolder")):WaitForChild("Left"))
        v16.Anchored = true
        v16.Material = Enum.Material.Metal
        v16.BrickColor = BrickColor.new("Flint")
        v16.Size = Vector3.new(Value_6, (v14 - v15).Magnitude, Value_8)
        v16.Position = (v15 + v14) / 2
        v16.Orientation = Vector3.new(-v13, 0, 0)
        v8 = Value - 1

        for k = 1, v8 do
            v13 = Instance.new("Part", (a1:WaitForChild("WheelsFolder")):WaitForChild("Left"))
            v13.Size = Vector3.new(Value_6, Value_8, Value_3)
            v13.Material = Enum.Material.Metal
            v13.BrickColor = BrickColor.new("Flint")
            v13.Position = ((((a1:WaitForChild("WheelsFolder")):WaitForChild("Left")):WaitForChild("LeftWheel" .. k)).Position
                + ((a1:WaitForChild("WheelsFolder")):WaitForChild("Left")):WaitForChild("LeftWheel" .. k + 1).Position)
                / 2
                - Vector3.new(0, Value_7 / 2 + Value_8 / 2, 0)
        end
    end,
}