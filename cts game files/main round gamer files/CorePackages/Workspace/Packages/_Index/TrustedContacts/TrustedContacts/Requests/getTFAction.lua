-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.Requests.getTFAction
-- Decompile time: 3.39 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local HttpService = game:GetService("HttpService")
local Http = require(Parent.Http)
local myHttpRequest = require(TrustedContacts.Networking.myHttpRequest)

require(TrustedContacts.TrustedFriendActions.TFActionsEnum)

local FFlagTFPassQRCodeSource = require(TrustedContacts.Flags.FFlagTFPassQRCodeSource)

return function(a1, a2)
    -- Line: 17
    -- upvalues: Http (val), FFlagTFPassQRCodeSource (val), HttpService (val), myHttpRequest (val)
    -- types: a2: table
    local v1 = string.format("%s/profile-platform-api/v1/profiles/get", Http.Url.APIS_URL)
    local v2 = nil
    local v3 = nil

    if FFlagTFPassQRCodeSource then
        local v4 = {friendRequestToken = a2 and a2.friendRequestToken or nil}
        v4.isQrCodeFlow = if not a2 then nil else if not a2.sentFromQrCode then nil else true

        if next(v4) then
            v2 = HttpService:JSONEncode(v4)
        end
    else
        v3 = if not a2 or not a2.friendRequestToken then
            nil
        else
            if type(a2.friendRequestToken) ~= "table" then
                nil
            else
                table.concat(a2.friendRequestToken, ",")
    end

    return (myHttpRequest(
        v1,
        "POST",
        {
            postBody = {
                profileType = "User",
                profileId = a1,
                components = {
                    {
                        component = "TrustedFriendActions",
                        context = if not FFlagTFPassQRCodeSource then v3 else v2,
                    },
                },
            },
        }
    )):andThen(function(a1) -- Line: 50
        return a1
            and a1.responseBody
                and a1.responseBody.components
                    and a1.responseBody.components.TrustedFriendActions
                        and a1.responseBody.components.TrustedFriendActions.action
            or nil
    end)
end