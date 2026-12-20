-- Script path: game:GetService("ReplicatedStorage").CharacterIK.Net
-- Decompile time: 2.40 ms

local v1 = {}
local u1 = {
    IKGrab = "RemoteEvent",
    IKAim = "UnreliableRemoteEvent",
    IKChoose = "RemoteEvent",
    IKState = "UnreliableRemoteEvent",
    IKGun = "RemoteEvent",
    IKGunFx = "RemoteEvent",
    IKLaunch = "RemoteEvent",
    IKMissile = "RemoteEvent",
}

local function folder() -- Line: 26
    return script.Parent:FindFirstChild("Remotes")
end

function v1.make() -- Line: 31; upvalues: u1 (val)
    local v1
    local Remotes = script.Parent:FindFirstChild("Remotes")

    if not Remotes then
        Remotes = Instance.new("Folder")
        Remotes.Name = "Remotes"
        Remotes.Parent = script.Parent
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in u1, v3, v4 do
        v1 = Remotes:FindFirstChild(i)

        if not v1 then
            v1 = Instance.new(j)
            v1.Name = i
            v1.Parent = Remotes
        end

        v2[i] = v1
    end

    return v2
end

local u4 = {}

function v1.get(a1) -- Line: 53; upvalues: u4 (val); types: a1: string
    local v1 = u4[a1]

    if v1 and v1.Parent then
        return v1
    end

    local Remotes = script.Parent:FindFirstChild("Remotes")
    v1 = Remotes and Remotes:FindFirstChild(a1)
    u4[a1] = v1

    return v1
end

return v1