-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Fetch.Fetch
-- Decompile time: 1.41 ms

require(script.Parent.LuauPolyfill)

local Headers_3 = (require(script.Headers)).Headers
local Request_3 = (require(script.Request)).Request
local Response_3 = (require(script.Response)).Response
local Body_3 = (require(script.Body)).Body
local fetch = require(script.fetch)

return {
    Headers = Headers_3,
    Request = Request_3,
    Response = Response_3,
    Body = Body_3,
    fetch = fetch(game:GetService("HttpService")),
    buildFetch = fetch,
    AbortSignal = (require(script.AbortSignal)).AbortSignal,
}