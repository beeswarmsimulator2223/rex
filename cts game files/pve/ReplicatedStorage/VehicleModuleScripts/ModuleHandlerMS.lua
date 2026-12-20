-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.ModuleHandlerMS
-- Decompile time: 13.98 ms

local v1 = {}
game.ReplicatedStorage:WaitForChild("ModuleHandler").OnClientEvent:Connect(function(...) -- Line: 3
    local v1 = {...}
    local v2 = v1[2]

    if v2 ~= "KO" and v2 ~= "Fix" then
        return
    end

    local v3 = v1[1]

    if typeof(v3) == "Instance" and v3.Parent then
        local Tracks = v3:FindFirstChild("Tracks")
        v3 = Tracks

        if v3 then
            v3 = false

            if typeof(v1[3]) == "string" then
                v3 = Tracks:FindFirstChild(v1[3])
            end
        end

        if not v3 or v2 ~= "KO" then
            return
        end

        local _next = next
        local Children, Children_2 = v3:GetChildren()

        for k, v in _next, Children, Children_2 do
            if v:IsA("BasePart") then
                v.Transparency = 1
            end
        end
    end
end)

function v1.LeftTrackAction(a1, a2, a3) -- Line: 31
    local v1 = (a1.Hull["Left Track"]:GetAttributeChangedSignal("Health")):Connect(function()
        -- Line: 32
        -- upvalues: a1 (val), a2 (val)
        if not ((a1.Hull["Left Track"]:GetAttribute("Health")) <= 0) then
            shared.leftTrackDestroyedMult = 1
            shared.counterL = 0

            return
        end

        local _shared = shared
        _shared.counterL = _shared.counterL + 1

        if not (shared.counterL <= 1) then
            return
        end

        if not shared.repairing then
            game.ReplicatedStorage.yoomZ:FireServer(true)
        end

        game.ReplicatedStorage.ModuleHandler:FireServer(a1.Hull["Left Track"], "KO")

        shared.leftTrackDestroyedMult = 0
        local u38, u39, u40, u41, u42, u43 = shared.makeRepairGui("rbxassetid://6667217566")
        u38.Name = "Track"

        task.defer(function()
            -- Line: 41
            -- upvalues: a2 (upval), u41 (val), u42 (val), u43 (val), u38 (val), a1 (upval), u40 (val), u39 (val)
            local RunService = game:GetService("RunService")
            local u5 = 0
            local _shared = shared
            _shared.ltrackr = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 44
                -- upvalues: a2 (upval), u5 (ref), u41 (upval), u42 (upval), u43 (upval), u38 (upval), a1 (upval)
                -- upvalues: u40 (upval), u39 (upval)
                local v1 = 1 / (a2 * 0.2)
                local counterCrew = shared.counterCrew or shared.totalCrew
                local v2 = v1 * ((counterCrew + shared.otherRepairing + 1) * 0.6)
                u5 = u5 + a1_2 * v2
                u41.Rotation = math.clamp(u5 * 6, 0, 180)
                u42.Rotation = math.clamp(u5 * 6, 180, 360)

                u43((60 - u5) / v2)

                if u5 >= 60 then
                    shared.ltrackr:Disconnect()

                    task.delay(
                        0.5,
                        function() -- Line: 52; upvalues: u38 (upval)
                            u38:Destroy()
                        end
                    )

                    if a1:FindFirstChild("Hull") then
                        local TweenService_4, v3
                        game.ReplicatedStorage.ModuleHandler:FireServer(a1.Hull["Left Track"], "Fix")

                        if not shared.repairing then
                            game.ReplicatedStorage.yoomZ:FireServer(false)
                        end

                        ;(game:GetService("TweenService")):Create(
                            u38,
                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageTransparency = 1}
                        ):Play()

                        ;(game:GetService("TweenService")):Create(
                            u40,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        ;(game:GetService("TweenService")):Create(
                            u39,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        local _next = next
                        local Descendants, Descendants_2 = u38:GetDescendants()

                        for k, v in _next, Descendants, Descendants_2 do
                            if v:IsA("ImageLabel") then
                                TweenService_4 = game:GetService("TweenService")
                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                TweenService_4:Create(
                                    v,
                                    v3,
                                    {ImageTransparency = 1}
                                ):Play()
                            end
                        end

                        return
                    end

                    shared.ltrackr:Disconnect()

                    task.delay(
                        0.5,
                        function() -- Line: 66; upvalues: u38 (upval)
                            u38:Destroy()
                        end
                    )
                end
            end)
        end)
    end)
    table.insert(shared.chassisConns, v1)
end

function v1.RightTrackAction(a1, a2, a3) -- Line: 80
    local v1 = (a1.Hull["Right Track"]:GetAttributeChangedSignal("Health")):Connect(function()
        -- Line: 81
        -- upvalues: a1 (val), a2 (val)
        if not ((a1.Hull["Right Track"]:GetAttribute("Health")) <= 0) then
            shared.rightTrackDestroyedMult = 1
            shared.counterR = 0

            return
        end

        local _shared = shared
        _shared.counterR = _shared.counterR + 1

        if not (shared.counterR <= 1) then
            return
        end

        if not shared.repairing then
            game.ReplicatedStorage.yoomZ:FireServer(true)
        end

        game.ReplicatedStorage.ModuleHandler:FireServer(a1.Hull["Right Track"], "KO")

        shared.rightTrackDestroyedMult = 0
        local u38, u39, u40, u41, u42, u43 = shared.makeRepairGui("rbxassetid://6667217711")
        u38.Name = "Track"

        task.defer(function()
            -- Line: 90
            -- upvalues: a2 (upval), u41 (val), u42 (val), u43 (val), u38 (val), a1 (upval), u40 (val), u39 (val)
            local RunService = game:GetService("RunService")
            local u5 = 0
            local _shared = shared
            _shared.rtrackr = RunService.Heartbeat:Connect(function(a1_2)
                -- Line: 93
                -- upvalues: a2 (upval), u5 (ref), u41 (upval), u42 (upval), u43 (upval), u38 (upval), a1 (upval)
                -- upvalues: u40 (upval), u39 (upval)
                local v1 = 1 / (a2 * 0.2)
                local counterCrew = shared.counterCrew or shared.totalCrew
                local v2 = v1 * ((counterCrew + shared.otherRepairing + 1) * 0.6)
                u5 = u5 + a1_2 * v2
                u41.Rotation = math.clamp(u5 * 6, 0, 180)
                u42.Rotation = math.clamp(u5 * 6, 180, 360)

                u43((60 - u5) / v2)

                if u5 >= 60 then
                    shared.rtrackr:Disconnect()

                    task.delay(
                        0.5,
                        function() -- Line: 101; upvalues: u38 (upval)
                            u38:Destroy()
                        end
                    )

                    if a1:FindFirstChild("Hull") then
                        local TweenService_4, v3
                        game.ReplicatedStorage.ModuleHandler:FireServer(a1.Hull["Right Track"], "Fix")

                        if not shared.repairing then
                            game.ReplicatedStorage.yoomZ:FireServer(false)
                        end

                        ;(game:GetService("TweenService")):Create(
                            u38,
                            TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageTransparency = 1}
                        ):Play()

                        ;(game:GetService("TweenService")):Create(
                            u40,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        ;(game:GetService("TweenService")):Create(
                            u39,
                            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0),
                            {ImageColor3 = Color3.fromRGB(155, 255, 0)}
                        ):Play()

                        local _next = next
                        local Descendants, Descendants_2 = u38:GetDescendants()

                        for k, v in _next, Descendants, Descendants_2 do
                            if v:IsA("ImageLabel") then
                                TweenService_4 = game:GetService("TweenService")
                                v3 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

                                TweenService_4:Create(
                                    v,
                                    v3,
                                    {ImageTransparency = 1}
                                ):Play()
                            end
                        end

                        return
                    end

                    shared.rtrackr:Disconnect()

                    task.delay(
                        0.5,
                        function() -- Line: 115; upvalues: u38 (upval)
                            u38:Destroy()
                        end
                    )
                end
            end)
        end)
    end)
    table.insert(shared.chassisConns, v1)
end

return v1