-- Script path: game:GetService("ReplicatedFirst").RemotePrewarm
-- Decompile time: 3.49 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local function prewarm(a1) -- Line: 3
    task.spawn(function() -- Line: 4; upvalues: a1 (val)
        local success, err = pcall(a1)

        if success and err then
            if err:IsA("RemoteEvent") or err:IsA("UnreliableRemoteEvent") then
                err.OnClientEvent:Connect(function() -- Line: 7
                end)
            end
        end
    end)
end

local function u6() -- Line: 12; upvalues: ReplicatedStorage (val)
    return ReplicatedStorage:WaitForChild("ReplicateDmgInd", 30)
end

task.spawn(function() -- Line: 4; upvalues: u6 (val)
    local success, err = pcall(u6)

    if success and err then
        if err:IsA("RemoteEvent") or err:IsA("UnreliableRemoteEvent") then
            err.OnClientEvent:Connect(function() -- Line: 7
            end)
        end
    end
end)

local function u10() -- Line: 13; upvalues: ReplicatedStorage (val)
    return ReplicatedStorage:WaitForChild("ReplicatorChassis", 30)
end

task.spawn(function() -- Line: 4; upvalues: u10 (val)
    local success, err = pcall(u10)

    if success and err then
        if err:IsA("RemoteEvent") or err:IsA("UnreliableRemoteEvent") then
            err.OnClientEvent:Connect(function() -- Line: 7
            end)
        end
    end
end)

local function u14() -- Line: 14; upvalues: ReplicatedStorage (val)
    return ReplicatedStorage:WaitForChild("ReplicatorATGMPos", 30)
end

task.spawn(function() -- Line: 4; upvalues: u14 (val)
    local success, err = pcall(u14)

    if success and err then
        if err:IsA("RemoteEvent") or err:IsA("UnreliableRemoteEvent") then
            err.OnClientEvent:Connect(function() -- Line: 7
            end)
        end
    end
end)

local function u18() -- Line: 15; upvalues: ReplicatedStorage (val)
    return (ReplicatedStorage:WaitForChild("SyncedPhysicsClock", 30)):WaitForChild("Ping", 30)
end

task.spawn(function() -- Line: 4; upvalues: u18 (val)
    local success, err = pcall(u18)

    if success and err then
        if err:IsA("RemoteEvent") or err:IsA("UnreliableRemoteEvent") then
            err.OnClientEvent:Connect(function() -- Line: 7
            end)
        end
    end
end)