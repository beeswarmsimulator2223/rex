-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSignals.UserSignals.PostSendUserSignals
-- Decompile time: 4.56 ms

local HttpService = game:GetService("HttpService")
local SessionService = game:GetService("SessionService")
local UserSignals = script:FindFirstAncestor("UserSignals")
local Parent = UserSignals.Parent
local SessionType = (require(Parent.RobloxAppSessionization)).SessionType
local Http = require(Parent.Http)

require(Parent.RobloxAppEnums)

local Url = Http.Url
require(UserSignals.UserSignalTypes)

local FFlagLuaAppAddSessionIdToUserSignals = require(Parent.SharedFlags).FFlagLuaAppAddSessionIdToUserSignals

return function(a1, a2)
    -- Line: 45
    -- upvalues: FFlagLuaAppAddSessionIdToUserSignals (val), SessionService (val), SessionType (val), Url (val)
    -- upvalues: HttpService (val)
    -- types: a2: table
    local Metadata_2 = if not FFlagLuaAppAddSessionIdToUserSignals then
        nil
    else
        SessionService:GetMetadata(SessionType.StructuralIdentifier.HomePageSessionInfo, SessionType.Metadata.HomePageSessionInfo.OmniSessionId)
    local v1 = tostring((DateTime.now()).UnixTimestampMillis)
    local v2 = {}

    for i, j in a2 do
        table.insert(
            v2,
            {
                signalValue = j.signalValue,
                timestampMs = v1,
                signalValueType = j.signalValueType,
                signalEntity = j.signalEntity,
                signalType = j.signalType,
                omniSessionId = Metadata_2,
            }
        )
    end

    return a1(
        string.format("%suser-signal-http-gateway/v1/user-signal/ingest", Url.APIS_URL),
        "POST",
        {postBody = HttpService:JSONEncode({userSignalEvents = v2})}
    )
end