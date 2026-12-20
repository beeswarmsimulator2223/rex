-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSignals.UserSignals.PostSendUserSignal
-- Decompile time: 4.95 ms

local HttpService = game:GetService("HttpService")
local SessionService = game:GetService("SessionService")
local UserSignals = script:FindFirstAncestor("UserSignals")
local Parent = UserSignals.Parent
local SessionType = (require(Parent.RobloxAppSessionization)).SessionType
local Http = require(Parent.Http)

require(Parent.RobloxAppEnums)

local Url = Http.Url
require(UserSignals.UserSignalTypes)

local PostSendUserSignals = require(UserSignals.PostSendUserSignals)
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppAddSessionIdToUserSignals = SharedFlags.FFlagLuaAppAddSessionIdToUserSignals
local FFlagLuaAppSupportInterestTagCatcher = SharedFlags.FFlagLuaAppSupportInterestTagCatcher

return function(a1, a2, a3, a4, a5)
    -- Line: 84
    -- upvalues: FFlagLuaAppSupportInterestTagCatcher (val), PostSendUserSignals (val)
    -- upvalues: FFlagLuaAppAddSessionIdToUserSignals (val), SessionService (val), SessionType (val), Url (val)
    -- upvalues: HttpService (val)
    -- types: a2: table, a3: table
    if FFlagLuaAppSupportInterestTagCatcher then
        return PostSendUserSignals(
            a1,
            {{signalValue = a2, signalEntity = a3, signalValueType = a4, signalType = a5}}
        )
    end

    return a1(
        string.format("%suser-signal-http-gateway/v1/user-signal/ingest", Url.APIS_URL),
        "POST",
        {
            postBody = HttpService:JSONEncode({
                userSignalEvents = {
                    {
                        signalValue = a2,
                        timestampMs = tostring((DateTime.now()).UnixTimestampMillis),
                        signalValueType = a4,
                        signalEntity = a3,
                        signalType = a5,
                        omniSessionId = if not FFlagLuaAppAddSessionIdToUserSignals then
                            nil
                        else
                            if not FFlagLuaAppAddSessionIdToUserSignals then
                                nil
                            else
                                SessionService:GetMetadata(SessionType.StructuralIdentifier.HomePageSessionInfo, SessionType.Metadata.HomePageSessionInfo.OmniSessionId),
                    },
                },
            }),
        }
    )
end