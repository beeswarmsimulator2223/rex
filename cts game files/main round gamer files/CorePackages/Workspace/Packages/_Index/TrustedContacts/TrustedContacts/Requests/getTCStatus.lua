-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Requests.getTCStatus
-- Decompile time: 1.05 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local Url = require(Parent.Http).Url
local myHttpRequest = require(TrustedContacts.Networking.myHttpRequest)

return function(a1) -- Line: 8; upvalues: Url (val), myHttpRequest (val)
    return (myHttpRequest(string.format("%s/my/trusted-friends/%s/status", Url.FRIEND_URL, (tostring(a1))), "GET")):andThen(function(a1)
        -- Line: 11
        return a1 and a1.responseBody and a1.responseBody.status
    end)
end