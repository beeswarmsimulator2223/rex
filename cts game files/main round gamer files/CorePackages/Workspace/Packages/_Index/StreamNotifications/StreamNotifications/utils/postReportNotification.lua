-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.utils.postReportNotification
-- Decompile time: 2.57 ms

local Parent = script:FindFirstAncestor("StreamNotifications").Parent
local Promise = require(Parent.Promise)
local HttpService = game:GetService("HttpService")
local Url = (require(Parent.Http)).Url
local u25 = (require(Parent.UrlBuilder)).UrlBuilder.new({path = "notifications/v1/report-notification", base = Url.APIS_URL})

return function(a1, a2) -- Line: 14; upvalues: Promise (val), u25 (val), HttpService (val)
    if a2 ~= nil and a2 ~= "" then
        return (a1(
            u25(),
            "POST",
            {postBody = HttpService:JSONEncode({notificationId = a2})}
        )):andThen(
            function(a1) -- Line: 28; upvalues: Promise (upval)
                if a1.responseCode == 200 then
                    return Promise.resolve()
                end

                return Promise.reject()
            end,
            function(a1) -- Line: 34; upvalues: Promise (upval)
                return Promise.reject()
            end
        )
    end

    return Promise.reject()
end