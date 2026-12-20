-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.HumanoidReadyUtil
-- Decompile time: 5.62 ms

local Players = game:GetService("Players")

local function waitForFirst(...) -- Line: 5
    local BindableEvent = Instance.new("BindableEvent")
    local u3 = {}
    u3[1] = ...
    local v1 = #u3

    for i = 1, v1 do
        u3[i] = (u3[i]:Connect(function(...) -- Line: 9; upvalues: u3 (val), BindableEvent (val)
            local v1 = #u3

            for i = 1, v1 do
                u3[i]:Disconnect()
            end

            return BindableEvent:Fire(...)
        end))
    end

    return BindableEvent.Event:Wait()
end

return {
    registerHumanoidReady = function(a1) -- Line: 37; upvalues: waitForFirst (val), Players (val)
        local function characterAdded(a1_2, a2) -- Line: 39; upvalues: waitForFirst (upval), a1 (val)
            if not a2.Parent then
                waitForFirst(a2.AncestryChanged, a1_2.CharacterAdded)
            end

            if a1_2.Character == a2 and a2.Parent then
                local Humanoid = a2:FindFirstChildOfClass("Humanoid")

                while a2:IsDescendantOf(game) do
                    if Humanoid then
                        break
                    end

                    waitForFirst(a2.ChildAdded, a2.AncestryChanged, a1_2.CharacterAdded)

                    Humanoid = a2:FindFirstChildOfClass("Humanoid")
                end

                if a1_2.Character == a2 and a2:IsDescendantOf(game) then
                    local HumanoidRootPart = a2:FindFirstChild("HumanoidRootPart")

                    while a2:IsDescendantOf(game) do
                        if HumanoidRootPart then
                            break
                        end

                        waitForFirst(a2.ChildAdded, a2.AncestryChanged, Humanoid.AncestryChanged, a1_2.CharacterAdded)

                        HumanoidRootPart = a2:FindFirstChild("HumanoidRootPart")
                    end

                    if HumanoidRootPart
                        and Humanoid:IsDescendantOf(game)
                        and a2:IsDescendantOf(game)
                        and a1_2.Character == a2 then
                        a1(a1_2, a2, Humanoid)
                    end
                end
            end
        end

        local function playerAdded(a1) -- Line: 79; upvalues: characterAdded (val)
            local u5 = a1.CharacterAdded:Connect(function(a1_2)
                -- Line: 80
                -- upvalues: characterAdded (upval), a1 (val)
                characterAdded(a1, a1_2)
            end)
            local u6 = nil
            u6 = (a1.AncestryChanged:Connect(function(a1, a2) -- Line: 86; upvalues: u6 (ref), u5 (val)
                if not game:IsAncestorOf(a2) then
                    u6:Disconnect()
                    u5:Disconnect()
                end
            end))
            local Character = a1.Character

            if Character then
                characterAdded(a1, Character)
            end
        end

        Players.PlayerAdded:Connect(playerAdded)

        for k, v in pairs(Players:GetPlayers()) do
            playerAdded(v)
        end
    end,
}