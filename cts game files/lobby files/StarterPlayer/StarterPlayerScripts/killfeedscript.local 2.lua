-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["killfeedscript.local 2"]
-- Decompile time: 6.08 ms

local LocalPlayer = game:GetService("Players").LocalPlayer
local u11 = game:GetService("Debris")

game:GetService("RunService")

local u25 = game.ReplicatedStorage:WaitForChild("KillNotif"):Clone()
local temp = LocalPlayer.PlayerGui:WaitForChild("temp")
u25.Parent = temp
local u31 = 1

game.ReplicatedStorage.KillRemote.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6)
    -- Line: 14
    -- upvalues: u31 (ref), LocalPlayer (val), temp (val), u25 (val), u11 (val)
    local v1

    if a5[2] == "Main" then
        v1 = a4
    elseif a5[2] ~= "Missile" then
        v1 = a5[2] .. " " .. a5[3] .. "mm"
    else
        v1 = a5[3] .. "mm"
        a5[1] = "Missile"
    end

    u31 = u31 + 1
    local v2 = nil
    local v3 = nil

    if a1.Name == LocalPlayer.Name then
        v2 = " <font color=\"rgb(220, 140, 0)\">"
    elseif a1.Team == LocalPlayer.Team then
        v2 = " <font color=\"rgb(0, 128, 240)\">"
    elseif a1.Team ~= LocalPlayer.Team then
        v2 = " <font color=\"rgb(240, 70, 70)\">"
    end

    if a3 == "crew" then
        v3 = " 👤 "
    elseif a3 == "ammo" then
        v3 = " 💥 "
    end

    local u47 = game.ReplicatedStorage.KillFeed:Clone()
    u47.ZIndex = u31
    u47.TextSize = temp.AbsoluteSize.Y / 70
    u47.Text = v2
        .. a1.DisplayName
            .. "</font>"
                .. " <font color=\"rgb(200, 200, 200)\">"
                    .. v3
                        .. "</font>"
                            .. " <font color=\"rgb(240, 70, 70)\">"
                                .. a2
                                    .. " </font><br /> <font color=\"rgb(200, 200, 200)\">"
                                        .. v1
                                            .. "</font><font color=\"rgb(150, 255, 150)\"> "
                                                .. a5[1] .. "</font> "

    task.defer(function() -- Line: 51; upvalues: u25 (upval)
        local TweenService, TweenService_2, TweenService_3, v1, v2
        local _next = next
        local Children, Children_2 = u25:GetChildren()

        for k, v in _next, Children, Children_2 do
            if not (4 <= #u25:GetChildren() - k) then
                TweenService_3 = game:GetService("TweenService")
                v1 = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, 0)
                v2 = {
                    Position = UDim2.new(1, 0, 0.5 - (#u25:GetChildren() + 1 - k) * 1.2, 0),
                }

                TweenService_3:Create(v, v1, v2):Play()
            else
                TweenService = game:GetService("TweenService")
                v1 = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0)

                TweenService:Create(
                    v,
                    v1,
                    {BackgroundTransparency = 1}
                ):Play()

                TweenService_2 = game:GetService("TweenService")
                v1 = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0)

                TweenService_2:Create(
                    v,
                    v1,
                    {TextTransparency = 1}
                ):Play()

                task.delay(
                    0.1,
                    function() -- Line: 56; upvalues: v (val)
                        v:Destroy()
                    end
                )
            end
        end
    end)

    ;(game:GetService("TweenService")):Create(
        u47,
        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
        {BackgroundTransparency = 0.5}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        u47,
        TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
        {TextTransparency = 0}
    ):Play()

    u47.Parent = u25
    task.delay(
        9.9,
        function() -- Line: 69; upvalues: u47 (val)
            (game:GetService("TweenService")):Create(
                u47,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
                {BackgroundTransparency = 1}
            ):Play()

            ;(game:GetService("TweenService")):Create(
                u47,
                TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0),
                {TextTransparency = 1}
            ):Play()
        end
    )

    u11:AddItem(u47, 10)
end)