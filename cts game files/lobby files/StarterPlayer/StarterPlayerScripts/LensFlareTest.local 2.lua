-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["LensFlareTest.local 2"]
-- Decompile time: 1.79 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local LensFlare = require(ReplicatedStorage:WaitForChild("LensFlare"))
local u16 = {}

for i, v in ipairs(CollectionService:GetTagged("flare")) do
    if not u16[v] and v:IsA("BasePart") then
        LensFlare.loadSpritesFrom(v)

        u16[v] = (LensFlare.fromInstance(v))
    end
end

;(CollectionService:GetInstanceAddedSignal("flare")):Connect(function(a1)
    -- Line: 9
    -- upvalues: u16 (val), LensFlare (val)
    if not u16[a1] and a1:IsA("BasePart") then
        LensFlare.loadSpritesFrom(a1)

        u16[a1] = (LensFlare.fromInstance(a1))
    end
end)

;(CollectionService:GetInstanceRemovedSignal("flare")):Connect(function(a1) -- Line: 17; upvalues: u16 (val)
    local v1 = u16[a1]

    if v1 then
        u16[a1] = nil
        v1:Destroy()
    end
end)