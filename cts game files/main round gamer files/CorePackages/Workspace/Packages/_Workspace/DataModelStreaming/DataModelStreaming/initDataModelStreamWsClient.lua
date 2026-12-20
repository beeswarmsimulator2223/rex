-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataModelStreaming.DataModelStreaming.initDataModelStreamWsClient
-- Decompile time: 11.05 ms

local startDataModelStreamWsClient
game:DefineFastFlag("LuaAppEnableCompactDataModelPayload", false)
game:DefineFastFlag("LuaAppEnableWebViewStateTrackerInDataModelStreaming", false)

local u17 = game:DefineFastFlag("LuaAppDisableDataModelStreamingInStudio", false)
local RunService = game:GetService("RunService")
local Parent = script.Parent.Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppEnableInExperienceDataModelStreamStarter = SharedFlags.FFlagLuaAppEnableInExperienceDataModelStreamStarter
local FFlagEnableWebViewStateTracker = SharedFlags.FFlagEnableWebViewStateTracker
local u38 = require(Parent.Loggers).Logger:new("DataModelStreaming")
local HttpService = game:GetService("HttpService")
local getDataModelStreamAllowedHosts = require(script.Parent.getDataModelStreamAllowedHosts)
local getDataModelRoot = require(script.Parent.getDataModelRoot)
local compactDataModelPayload = require(script.Parent.compactDataModelPayload)
local WebViewStateTracker = require(Parent.WebViewUtils).WebViewStateTracker
local u64 = getDataModelStreamAllowedHosts()
local u65 = 0
local u66 = nil
local u67 = nil

if not (pcall(function() -- Line: 30; upvalues: u67 (ref)
    u67 = game:GetService("WebSocketService")
end)) then
    return function(a1) -- Line: 35; upvalues: u38 (val); types: a1: string?
        u38:error("WebSocketService is not available...")
    end
end

local function splitIntoChunks(a1, a2) -- Line: 40
    local v1
    local v2 = {}
    local v3 = #a1

    for i = 1, v3, a2 do
        v1 = i + a2 - 1
        table.insert(v2, (string.sub(a1, i, v1)))
    end

    return v2
end

local function streamDataModel(a1, a2, a3)
    -- Line: 48
    -- upvalues: WebViewStateTracker (val), FFlagEnableWebViewStateTracker (val), HttpService (val)
    -- upvalues: compactDataModelPayload (val), getDataModelRoot (val), u38 (val), splitIntoChunks (val)
    local success, err = pcall(function()
        -- Line: 49
        -- upvalues: WebViewStateTracker (upval), FFlagEnableWebViewStateTracker (upval), HttpService (upval)
        -- upvalues: compactDataModelPayload (upval), getDataModelRoot (upval), a3 (val)
        if WebViewStateTracker
            and FFlagEnableWebViewStateTracker
            and game:GetFastFlag("LuaAppEnableWebViewStateTrackerInDataModelStreaming")
            and WebViewStateTracker.isOpen() then
            return HttpService:JSONEncode({type = "webview", webViewMetadata = WebViewStateTracker.getWebViewMetadata()})
        end

        if game:GetFastFlag("LuaAppEnableCompactDataModelPayload") then
            return HttpService:JSONEncode((compactDataModelPayload((getDataModelRoot(a3)))))
        end

        return HttpService:JSONEncode((getDataModelRoot(a3)))
    end)

    if not success then
        u38:error((("Error encoding data model: %*"):format(err)))
        return
    end

    u38:info((("Streaming data model, total size: %*"):format(#err)))

    local v1 = splitIntoChunks(err, 262144)
    local v2 = #v1

    for i, v in ipairs(v1) do
        a1:Send((("DM_STREAM_CHUNK:%*:%*:%*:%*"):format(a2, v2, i, v)))
    end
end

local function getHostToTry() -- Line: 83; upvalues: u66 (ref), u65 (ref), u64 (val)
    if u66 then
        return u66
    end

    u65 = u65 + 1
    local v1 = u65

    if #u64 < v1 then
        return nil
    end

    return u64[u65]
end

function startDataModelStreamWsClient(a1)
    -- Line: 96
    -- upvalues: u66 (ref), u65 (ref), u64 (val), u67 (ref), u38 (val), startDataModelStreamWsClient (val)
    -- upvalues: HttpService (val), streamDataModel (val)
    -- types: a1: string?
    local u11

    if not u66 then
        u65 = u65 + 1
        local v1 = u65
        u11 = if not (#u64 < v1) then u64[u65] else nil
    else
        u11 = u66
    end

    if not u11 then
        return
    end

    local u18 = u11

    if a1 then
        u18 = u18 .. "/?source=" .. a1
    end

    local success, err = pcall(function() -- Line: 109; upvalues: u67 (upval), u18 (ref)
        return u67:CreateClient(u18)
    end)

    if success and err then
        local u25 = err
        u25.Closed:Connect(function() -- Line: 118; upvalues: startDataModelStreamWsClient (upval), a1 (val)
            startDataModelStreamWsClient(a1)
        end)

        u25.MessageReceived:Connect(function(a1)
            -- Line: 122
            -- upvalues: u66 (upval), u11 (val), HttpService (upval), streamDataModel (upval), u25 (ref)
            u66 = u11

            if a1:match("%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x") then
                print("[" .. "DataModelStreaming" .. "] uuid[" .. a1 .. "]")
            end

            local success, err = pcall(function() -- Line: 133; upvalues: HttpService (upval), a1 (val)
                return HttpService:JSONDecode(a1)
            end)

            if success and err.type == "data_model" then
                local request_id = HttpService:GenerateGUID(false)

                if err.request_id then
                    request_id = err.request_id
                end

                streamDataModel(u25, request_id, err.properties)
            end
        end)

        return
    end

    u38:error("Failed to create WebSocket client")
end

local function initDataModelStreamWsClientWithVPNGate(a1)
    -- Line: 147
    -- upvalues: u67 (ref), startDataModelStreamWsClient (val)
    -- types: a1: string?
    local success, err = pcall(function() -- Line: 148; upvalues: u67 (upval)
        return u67:CreateClient("ws://10.110.101.222:5052")
    end)

    if success and err then
        err.MessageReceived:Connect(function(a1_2)
            -- Line: 155
            -- upvalues: err (val), startDataModelStreamWsClient (upval), a1 (val)
            pcall(function() -- Line: 156; upvalues: err (upval)
                err:Close()
            end)

            startDataModelStreamWsClient(a1)
        end)
    end
end

return function(a1)
    -- Line: 163
    -- upvalues: FFlagLuaAppEnableInExperienceDataModelStreamStarter (val), u17 (val), RunService (val)
    -- upvalues: initDataModelStreamWsClientWithVPNGate (val)
    -- types: a1: string?
    if u17 and RunService:IsStudio() then
        return
    end

    initDataModelStreamWsClientWithVPNGate(if not FFlagLuaAppEnableInExperienceDataModelStreamStarter then nil else a1 or "ua")
end