-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Network.GetOutfitName
-- Decompile time: 0.96 ms

local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local httpRequest = require(RobloxGui.Modules.Common.httpRequest)
local Url = require(CorePackages.Workspace.Packages.Http).Url
local u32 = httpRequest(HttpRbxApiService)

return function(a1) -- Line: 13; upvalues: Url (val), u32 (val)
    return (u32(string.format("%s/v3/outfits/%s/details", Url.AVATAR_URL, (tostring(a1))), "GET")):andThen(function(a1)
        -- Line: 16
        return a1.responseBody.name
    end)
end