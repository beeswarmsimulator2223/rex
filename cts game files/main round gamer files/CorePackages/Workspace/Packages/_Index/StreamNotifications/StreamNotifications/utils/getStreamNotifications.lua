-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.utils.getStreamNotifications
-- Decompile time: 1.89 ms

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local Promise = require(Parent.Promise)
local Url = (require(Parent.Http)).Url
local u21 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "v2/stream-notifications/get-recent",
    base = Url.NOTIFICATION_URL,
    query = {maxRows = "{maxRows}", startIndex = "{startIndex}"},
})

return function(a1, a2, a3) -- Line: 17; upvalues: u21 (val), Promise (val); types: a2: number?, a3: number?
    return (a1(
        u21({maxRows = a2 or 10, startIndex = a3 or 0}),
        "GET"
    )):andThen(
        function(a1) -- Line: 26; upvalues: Promise (upval)
            local v1 = a1.responseBody or nil

            if a1.responseCode == 200 and v1 ~= nil then
                return Promise.resolve(v1)
            end

            return Promise.reject()
        end,
        function(a1) -- Line: 33; upvalues: Promise (upval)
            return Promise.reject(a1)
        end
    )
end