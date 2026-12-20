-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.OdpVerification.VerificationDiagnostics
-- Decompile time: 3.23 ms

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

require(script.Parent.Types)

local function boundedIdentifier(a1) -- Line: 12
    if typeof(a1) == "string" and #a1 <= 128 and string.match(a1, "^[%w_%-]+$") then
        return a1
    end

    return nil
end

local function boundedMessage(a1) -- Line: 16
    if typeof(a1) == "string" and a1 ~= "" then
        if #a1 <= 2048 then
            return a1, false
        end

        return (string.sub(a1, 1, (utf8.offset(a1, 0, 2049)) - 1)), true
    end

    return nil, nil
end

return {
    beginAttempt = function(a1, a2, a3, a4, a5)
        -- Line: 29
        -- upvalues: Players (val), HttpService (val)
        -- types: a1: string, a3: string, a4: string?, a5: string?
        local LocalPlayer = Players.LocalPlayer
        local v1 = {schemaVersion = 1, attemptId = HttpService:GenerateGUID(false)}
        v1.flowId = if typeof(a4) ~= "string" then
            nil
        else
            if not (#a4 <= 128) then
                nil
            else
                if not string.match(a4, "^[%w_%-]+$") then nil else a4
        v1.analyticsSessionId = if typeof(a5) ~= "string" then
            nil
        else
            if not (#a5 <= 128) then
                nil
            else
                if not string.match(a5, "^[%w_%-]+$") then nil else a5
        v1.odpSessionId = if typeof(a1) ~= "string" then
            nil
        else
            if not (#a1 <= 128) then
                nil
            else
                if not string.match(a1, "^[%w_%-]+$") then nil else a1
        v1.childUserIdAtStart = if not LocalPlayer then
            nil
        else
            if not (0 < LocalPlayer.UserId) then nil else LocalPlayer.UserId
        v1.method = a2
        v1.presentation = a3

        return v1
    end,
    completeFailure = function(a1, a2, a3, a4, a5, a6) -- Line: 49; types: a2: string, a3: string?, a4: number?
        local v1, v2
        local v3 = table.clone(a1)
        v3.clientOccurredAtMs = DateTime.now().UnixTimestampMillis
        v3.failureOrigin = a2
        v3.inquiryId = if typeof(a3) ~= "string" then
            nil
        else
            if not (#a3 <= 128) then
                nil
            else
                if not string.match(a3, "^[%w_%-]+$") then nil else a3

        if a4 then
            v3.elapsedSinceNativeLaunchMs = math.max(0, (math.floor(((os.clock()) - a4) * 1000)))
        end

        if typeof(a5) == "EnumItem" then
            v3.nativeResultType = a5.Name
        end

        if typeof(a6) ~= "string" or a6 == "" then
            v1 = nil
            v2 = nil
        elseif not (#a6 <= 2048) then
            v1 = string.sub(a6, 1, (utf8.offset(a6, 0, 2049)) - 1)
            v2 = true
        else
            v1 = a6
            v2 = false
        end

        v3.debugMessage = v1
        v3.debugMessageTruncated = v2

        return v3
    end,
}