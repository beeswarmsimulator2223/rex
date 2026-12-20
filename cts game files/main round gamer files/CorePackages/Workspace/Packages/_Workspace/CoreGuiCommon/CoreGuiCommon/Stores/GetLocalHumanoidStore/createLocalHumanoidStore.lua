-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Stores.GetLocalHumanoidStore.createLocalHumanoidStore
-- Decompile time: 3.58 ms

local Players = game:GetService("Players")
local Parent = script:FindFirstAncestor("CoreGuiCommon").Parent
local Signals = require(Parent.Signals)
local Cryo = require(Parent.Cryo)
local createSignal = Signals.createSignal

return function() -- Line: 24; upvalues: createSignal (val), Cryo (val), Players (val)
    local observeHumanoid
    local u2, u3 = createSignal(nil)
    local v1, u10 = createSignal(
        {},
        Cryo.Dictionary.equals
    )
    local u11 = nil
    local u12 = nil
    local u13 = nil
    local LocalPlayer = Players.LocalPlayer

    while not LocalPlayer do
        Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

        LocalPlayer = Players.LocalPlayer
    end

    local u27 = LocalPlayer

    local function updateHealthValue() -- Line: 41; upvalues: u2 (val), u10 (val)
        local v1
        local v2 = u2(false)

        if not v2 then
            v1 = {}
        else
            v1 = {health = v2.Health, maxHealth = v2.MaxHealth}
            v1.isDead = v2.Health <= 0
        end

        u10(v1)
    end

    local function unobserveHumanoid() -- Line: 52; upvalues: u13 (ref), u11 (ref), u12 (ref), u3 (val)
        if u13 then
            u13:Disconnect()

            u13 = nil
        end

        if u11 then
            u11:Disconnect()

            u11 = nil
        end

        if u12 then
            u12:Disconnect()

            u12 = nil
        end

        u3(nil)
    end

    function observeHumanoid()
        -- Line: 69
        -- upvalues: u13 (ref), u11 (ref), u12 (ref), u3 (val), u27 (val), updateHealthValue (val)
        -- upvalues: observeHumanoid (val)
        if u13 then
            u13:Disconnect()

            u13 = nil
        end

        if u11 then
            u11:Disconnect()

            u11 = nil
        end

        if u12 then
            u12:Disconnect()

            u12 = nil
        end

        u3(nil)

        local Character = u27.Character

        if Character then
            local Humanoid = Character:FindFirstChildOfClass("Humanoid")

            if not Humanoid then
                u13 = Character.ChildAdded:Connect(function(a1)
                    -- Line: 79
                    -- upvalues: observeHumanoid (upval)
                    -- types: a1: userdata
                    if a1:IsA("Humanoid") then
                        observeHumanoid()
                    end
                end)
            else
                u3(Humanoid)

                u11 = Humanoid.HealthChanged:Connect(updateHealthValue)
                u12 = Humanoid.Died:Connect(updateHealthValue)
            end
        end

        updateHealthValue()
    end

    local u41 = u27.CharacterAdded:Connect(observeHumanoid)
    local u46 = u27.CharacterRemoving:Connect(observeHumanoid)

    observeHumanoid()

    return {
        getLocalHumanoid = u2,
        getHealthValue = v1,
        cleanup = function() -- Line: 93; upvalues: u41 (val), u46 (val), u13 (ref), u11 (ref), u12 (ref), u3 (val)
            u41:Disconnect()
            u46:Disconnect()

            if u13 then
                u13:Disconnect()

                u13 = nil
            end

            if u11 then
                u11:Disconnect()

                u11 = nil
            end

            if u12 then
                u12:Disconnect()

                u12 = nil
            end

            u3(nil)
        end,
    }
end