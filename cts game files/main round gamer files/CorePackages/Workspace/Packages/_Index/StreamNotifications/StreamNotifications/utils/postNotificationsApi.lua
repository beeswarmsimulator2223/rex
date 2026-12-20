-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.utils.postNotificationsApi
-- Decompile time: 1.50 ms

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local Promise = require(Parent.Promise)
local Url = (require(Parent.Http)).Url
local u20 = (require(Parent.UrlBuilder)).UrlBuilder.new({
    path = "v2/stream-notifications/action/{notificationId}/{actionPath}",
    base = Url.NOTIFICATION_URL,
})

return function(a1, a2, a3) -- Line: 13; upvalues: Promise (val), u20 (val)
    if a2 ~= nil and a2 ~= "" and a3 ~= nil and a3 ~= "" then
        return (a1(
            u20({notificationId = a2, actionPath = a3}),
            "POST",
            {postBody = "{}"}
        )):andThen(
            function(a1) -- Line: 23; upvalues: Promise (upval)
                if a1.responseCode == 200 then
                    return Promise.resolve()
                end

                return Promise.reject()
            end,
            function(a1) -- Line: 29; upvalues: Promise (upval)
                return Promise.reject()
            end
        )
    end

    return Promise.reject()
end