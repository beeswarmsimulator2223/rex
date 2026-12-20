-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetEmojiSetsStore.Requests.fetchEmojiSets
-- Decompile time: 0.94 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local decodeEmojiSets = require(script.Parent.Parent.decodeEmojiSets)
local u21 = Http.Url.APIS_URL .. "emoji-api/v1/get-emoji-sets?product=PlatformChat"

return function(a1) -- Line: 15; upvalues: HttpClient (val), u21 (val), decodeEmojiSets (val)
    return HttpClient.fetch({
        method = "GET",
        analyticsKey = "app-chat.get-emoji-sets",
        url = u21,
        network = a1,
        decode = decodeEmojiSets,
    })
end