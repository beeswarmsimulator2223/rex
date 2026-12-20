-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.EnhancedVideo.EnhancedVideo.serveEnhancedVideo
-- Decompile time: 0.68 ms

local Parent = script.Parent.Parent
local Url = require(Parent.Http).Url

return function(a1, a2) -- Line: 6; upvalues: Url (val); types: a2: number
    return a1(("%*enhanced-video-experience-service/v1/serve-enhanced-video?universeId=%*"):format(Url.APIS_URL, a2), "GET")
end