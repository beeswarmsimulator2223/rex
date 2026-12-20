-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.HeliHi.Rotors.rep
-- Decompile time: 5.78 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local u14 = TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.In)

ReplicatedStorage:WaitForChild("rotor_rep")

ReplicatedStorage.rotor_rep.OnClientEvent:Connect(function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 8
    -- upvalues: TweenService (val), u14 (val)
    if a1 then
        local DestroyedRotor, DestroyedRotor_3, v1
        local _pairs = pairs
        local v2, v3, v4, v5, v6, v7, v8 = a3, a4, a5, a6, a7, a8, a9

        for k, v in _pairs(
            a2 or {}
        ) do
            DestroyedRotor_3 = v:FindFirstChild("DestroyedRotor")

            if not v7 then
                if not v7 then
                    if not v7 then
                        TweenService:Create(
                            v,
                            u14,
                            {Transparency = v6}
                        ):Play()
                    end
                elseif DestroyedRotor_3 then
                    v.Transparency = 1
                elseif not v7 then
                    TweenService:Create(
                        v,
                        u14,
                        {Transparency = v6}
                    ):Play()
                end
            elseif not DestroyedRotor_3 then
                v.Transparency = 0
            elseif not v7 then
                if not v7 then
                    TweenService:Create(
                        v,
                        u14,
                        {Transparency = v6}
                    ):Play()
                end
            elseif DestroyedRotor_3 then
                v.Transparency = 1
            elseif not v7 then
                TweenService:Create(
                    v,
                    u14,
                    {Transparency = v6}
                ):Play()
            end

            if DestroyedRotor_3 then
                v1 = if not v7 then 1 else 0
                v.DestroyedRotor.Transparency = v1
            end
        end

        local _pairs_2 = pairs

        for k2, i in _pairs_2(
            v2 or {}
        ) do
            DestroyedRotor = i:FindFirstChild("DestroyedRotor")

            if not v7 then
                if not v7 then
                    if not v7 then
                        TweenService:Create(
                            i,
                            u14,
                            {Transparency = v6}
                        ):Play()
                    end
                elseif DestroyedRotor then
                    i.Transparency = 1
                elseif not v7 then
                    TweenService:Create(
                        i,
                        u14,
                        {Transparency = v6}
                    ):Play()
                end
            elseif not DestroyedRotor then
                i.Transparency = 0
            elseif not v7 then
                if not v7 then
                    TweenService:Create(
                        i,
                        u14,
                        {Transparency = v6}
                    ):Play()
                end
            elseif DestroyedRotor then
                i.Transparency = 1
            elseif not v7 then
                TweenService:Create(
                    i,
                    u14,
                    {Transparency = v6}
                ):Play()
            end

            if DestroyedRotor then
                v1 = if not v7 then 1 else 0
                i.DestroyedRotor.Transparency = v1
            end
        end

        local _pairs_3 = pairs

        for k3, j in _pairs_3(
            v3 or {}
        ) do
            if not v7 then
                TweenService:Create(
                    j,
                    u14,
                    {Transparency = v5}
                ):Play()
            else
                j.Transparency = 1
            end
        end

        local _pairs_4 = pairs

        for k4, k5 in _pairs_4(
            v4 or {}
        ) do
            if not v7 then
                TweenService:Create(
                    k5,
                    u14,
                    {Transparency = v5}
                ):Play()
            else
                k5.Transparency = 1
            end
        end

        local _pairs_5 = pairs

        for k6, n in _pairs_5(
            v8 or {}
        ) do
            TweenService:Create(
                n[1],
                u14,
                {Transform = CFrame.new(0, n[2], 0)}
            ):Play()
        end
    end
end)