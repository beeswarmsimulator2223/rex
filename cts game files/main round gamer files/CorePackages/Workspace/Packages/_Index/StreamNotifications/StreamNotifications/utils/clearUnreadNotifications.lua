-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.utils.clearUnreadNotifications
-- Decompile time: 2.87 ms

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local Promise = require(Parent.Promise)
local Url = (require(Parent.Http)).Url
local u20 = (require(Parent.UrlBuilder)).UrlBuilder.new({path = "v2/stream-notifications/clear-unread", base = Url.NOTIFICATION_URL})

return function(a1) -- Line: 13; upvalues: u20 (val), Promise (val)
    return (a1(
        u20(),
        "POST",
        {postBody = "{}"}
    )):andThen(
        function(a1) -- Line: 16; upvalues: Promise (upval)
            if a1.responseCode == 200 then
                return Promise.resolve()
            end

            return Promise.reject()
        end,
        function(a1) -- Line: 22; upvalues: Promise (upval)
            return Promise.reject(a1)
        end
    )
end