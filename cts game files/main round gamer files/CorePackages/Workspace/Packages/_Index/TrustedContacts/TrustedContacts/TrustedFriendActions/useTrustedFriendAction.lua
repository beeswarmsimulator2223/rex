-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TrustedContacts.TrustedContacts.TrustedFriendActions.useTrustedFriendAction
-- Decompile time: 2.80 ms

local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local Parent = TrustedContacts.Parent
local React = require(Parent.React)
local getTFAction = require(TrustedContacts.Requests.getTFAction)

require(script.Parent.TFActionsEnum)

local FFlagTFPassQRCodeSource = require(TrustedContacts.Flags.FFlagTFPassQRCodeSource)

return function(a1)
    -- Line: 23
    -- upvalues: FFlagTFPassQRCodeSource (val), React (val), getTFAction (val)
    -- types: a1: table
    local userId = a1.userId
    local tokens = a1.tokens
    local sentFromQrCode = if not FFlagTFPassQRCodeSource then nil else a1.sentFromQrCode
    local v1, u10 = React.useState({isLoading = true})
    local v2 = {userId, tokens, if not FFlagTFPassQRCodeSource then nil else sentFromQrCode}

    React.useEffect(
        function()
            -- Line: 33
            -- upvalues: getTFAction (upval), userId (val), tokens (val), FFlagTFPassQRCodeSource (upval)
            -- upvalues: sentFromQrCode (val), u10 (val)
            ((getTFAction(
                userId,
                {
                    friendRequestToken = tokens,
                    sentFromQrCode = if not FFlagTFPassQRCodeSource then nil else sentFromQrCode,
                }
            )):andThen(function(a1) -- Line: 38; upvalues: u10 (upval)
                u10({isLoading = false, enum = a1})
            end)):catch(function(a1) -- Line: 44; upvalues: u10 (upval)
                u10({isLoading = false})
            end)
        end,
        v2
    )

    return v1
end