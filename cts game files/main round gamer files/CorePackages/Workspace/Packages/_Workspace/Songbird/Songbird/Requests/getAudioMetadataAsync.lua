-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Requests.getAudioMetadataAsync
-- Decompile time: 2.36 ms

local Songbird = script:FindFirstAncestor("Songbird")
local AssetService = game:GetService("AssetService")
local Cryo = require(Songbird.Parent.Cryo)

require(Songbird.types)

return function(a1) -- Line: 12; upvalues: AssetService (val), Cryo (val); types: a1: table
    return Cryo.List.map(
        AssetService:GetAudioMetadataAsync(a1),
        function(a1) -- Line: 15
            local v1 = table.clone(a1)
            v1.AlbumArt = "rbxassetid://11204867732"

            return v1
        end
    )
end