-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders._Utils.loadAsset
-- Decompile time: 1.85 ms

local InsertService = game:GetService("InsertService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

return {
    PREVIEW_REMOTE_NAME = "PreviewLoadAsset",
    loadAsset = function(a1)
        -- Line: 31
        -- upvalues: RunService (val), ReplicatedStorage (val), InsertService (val)
        -- types: a1: number
        if RunService:IsStudio() and RunService:IsClient() then
            local PreviewLoadAsset = ReplicatedStorage:FindFirstChild("PreviewLoadAsset")

            if PreviewLoadAsset ~= nil and PreviewLoadAsset:IsA("RemoteFunction") then
                local v1 = PreviewLoadAsset:InvokeServer(a1)

                if v1 == nil or typeof(v1) ~= "Instance" then
                    error((("loadAsset: PreviewLoadAsset returned nil for %*"):format(a1)))
                end

                local v2 = v1:Clone()
                v1:Destroy()

                return v2
            end
        end

        return InsertService:LoadAsset(a1)
    end,
    takePreviewResult = function(a1, a2) -- Line: 22; types: a1: userdata?, a2: number
        if a1 == nil or typeof(a1) ~= "Instance" then
            error((("loadAsset: PreviewLoadAsset returned nil for %*"):format(a2)))
        end

        local v1 = a1:Clone()
        a1:Destroy()

        return v1
    end,
}