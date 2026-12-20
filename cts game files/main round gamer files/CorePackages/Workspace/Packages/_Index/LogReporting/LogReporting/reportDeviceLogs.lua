-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.LogReporting.LogReporting.reportDeviceLogs
-- Decompile time: 4.30 ms

local Parent = script:FindFirstAncestor("LogReporting").Parent
local FFlagEnableLuaLogReporterMultipleLogs = require(Parent.SharedFlags).FFlagEnableLuaLogReporterMultipleLogs
local Base64 = require(Parent.AuthCommon).Utils.Base64
local u16 = Random.new()

local function generateHexString(a1) -- Line: 10; upvalues: u16 (ref)
    local v1
    local v2 = ""

    for i = 1, a1 do
        v1 = u16:NextInteger(1, 16)
        v2 = v2 .. string.sub("0123456789abcdef", v1, v1)
    end

    return v2
end

local function setHexStringSeed(a1) -- Line: 20; upvalues: u16 (ref)
    u16 = Random.new(a1)
end

local function generateLogMetadata(a1, a2, a3, a4)
    -- Line: 24
    -- upvalues: u16 (ref), generateHexString (val), Base64 (val)
    -- types: a1: number, a2: number, a3: boolean, a4: boolean?
    local v1 = math.floor((tick()) * 1000 + a1)
    u16 = Random.new(v1)

    if a4 then
        u16 = Random.new()
    end

    local v2 = generateHexString(10)
    local v3 = string.format("%s-%s-%s-%s-%s", generateHexString(8), generateHexString(4), generateHexString(4), generateHexString(4), (generateHexString(12)))
    local v4 = generateHexString(64)
    local v5 = {reportId = v2}

    if not a4 then
        v5.userId = a1 and tostring(a1) or ""
    end

    v5.placeId = tostring(a2)
    v5.voiceEnabled = a3

    return {
        desc = "clientDump",
        url = string.format("https://console.backtrace.rbx.com/p/LogReports/debug?time=all&filters=%s", Base64.Encode("[[\"reportId\",\"equal\",\"" .. v2 .. "\"]]"):sub(0, -2)),
        reportId = v2,
        fingerprint = Base64.Encode(v4):sub(0, -2),
        uuid = v3,
        attributes = v5,
    }
end

return function(a1, a2, a3, a4, a5)
    -- Line: 81
    -- upvalues: generateLogMetadata (val), FFlagEnableLuaLogReporterMultipleLogs (val)
    -- types: a1: userdata, a2: number, a3: number, a4: boolean, a5: table?
    local v1 = generateLogMetadata(a2, a3, a4, a5 and a5.omitUserId)

    if not FFlagEnableLuaLogReporterMultipleLogs or not game:GetEngineFeature("LogReporterMultipleLogs") then
        a1:ReportLog(
            v1.fingerprint,
            v1.uuid,
            v1.desc,
            v1.attributes,
            {}
        )
    else
        a1:ReportMultipleLogs(
            v1.fingerprint,
            v1.uuid,
            v1.desc,
            v1.attributes,
            {},
            2
        )
    end

    return {url = v1.url, reportId = v1.reportId}
end