-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters.Sentry.SentryReporter
-- Decompile time: 30.95 ms

local Parent = script:FindFirstAncestor("ErrorReporters").Parent
local Client = require(Parent.SentrySdk).Client
local RunService = game:GetService("RunService")
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local ErrorQueue = require(script.Parent.Parent.ErrorQueue)
local FIntOldestUAVersionToReportErrors = require(script.Parent.Parent.FIntOldestUAVersionToReportErrors)
local FIntSentryErrorLevelQueueTimeLimitSeconds = require(script.Parent.Parent.FIntSentryErrorLevelQueueTimeLimitSeconds)
local FIntSentryDebugLevelQueueTimeLimitSeconds = require(script.Parent.Parent.FIntSentryDebugLevelQueueTimeLimitSeconds)
local ErrorReport = require(script.Parent.ErrorReport)
local SentryReporterUtility = require(script.Parent.SentryReporterUtility)
local Constants = require(script.Parent.Constants)
local FFlagLuaAppSentryReportIxpLayersAsFeatureFlags = require(script.Parent.Flags.FFlagLuaAppSentryReportIxpLayersAsFeatureFlags)
local buildIxpFeatureFlagsContext = require(script.Parent.buildIxpFeatureFlagsContext)
local IAttributes = ErrorReport.IAttributes
local IAnnotations = ErrorReport.IAnnotations
local isDevelopmentMode = require(script.Parent.isDevelopmentMode)
local u83 = game:DefineFastFlag("SentryReportBreadcrumbs", false)

local function latestBreadcrumbs(a1) -- Line: 56; types: a1: table
    local v1 = #a1

    if v1 <= 100 then
        return a1
    end

    local v2 = {}

    for i = v1 - 100 + 1, v1 do
        table.insert(v2, a1[i])
    end

    return v2
end

local function truncateLog(a1) -- Line: 76; types: a1: string
    local v1 = string.len(a1)

    if v1 <= 20971520 then
        return a1, false
    end

    local v2 = string.format("[LOG TRUNCATED - Original size: %.2f MB, kept latest %.2f MB]\n\n", v1 / 1048576, 20)

    return v2 .. string.sub(a1, v1 - (20971520 - (string.len(v2))) + 1), true
end

local u86 = {}
u86.__index = u86

local function createSentryClient(a1, a2, a3, a4)
    -- Line: 111
    -- upvalues: Client (val)
    -- types: a1: string, a2: string?, a3: string?, a4: userdata
    return Client:new(
        {dsn = a1, environment = a2, release = a3},
        a4
    )
end

local function buildErrorKey(a1, a2) -- Line: 159; types: a1: string, a2: string
    return string.format("%s | %s", a1 or "", a2 or "")
end

local u157 = t.strictInterface({
    httpService = t.some(
        t.instanceOf("HttpService"),
        t.interface({
            JSONEncode = t.callback,
            JSONDecode = t.callback,
            RequestInternal = t.callback,
        })
    ),
    processErrorReportMethod = t.optional(t.callback),
    debugQueueOptions = t.optional(t.table),
    errorQueueOptions = t.optional(t.table),
    generateLogMethod = t.optional(t.callback),
    logIntervalInSeconds = t.optional(t.numberPositive),
    dsn = t.string,
    environment = t.optional(t.string),
    release = t.optional(t.string),
    errorQueuedCallback = t.optional(t.callback),
    errorFlushedCallback = t.optional(t.callback),
    sentryClientSuccessCallback = t.optional(t.callback),
    sentryClientFailureCallback = t.optional(t.callback),
    logAttachmentSuccessCallback = t.optional(t.callback),
    logAttachmentFailureCallback = t.optional(t.callback),
    disableDevelopmentLogging = t.optional(t.boolean),
    ixpService = t.optional(
        t.some(
            t.instanceOf("IXPService"),
            t.interface({
                GetRegisteredUserLayersToStatus = t.callback,
                GetUserLayerVariables = t.callback,
            })
        )
    ),
})

function u86.new(self)
    -- Line: 204
    -- upvalues: u157 (val), isDevelopmentMode (val), FFlagLuaAppSentryReportIxpLayersAsFeatureFlags (val), Client (val)
    -- upvalues: u86 (val), Cryo (val), FIntSentryDebugLevelQueueTimeLimitSeconds (val), ErrorQueue (val)
    -- upvalues: FIntSentryErrorLevelQueueTimeLimitSeconds (val)
    local v1, v2 = u157(self)

    if not v1 then
        if not isDevelopmentMode then
            return nil
        else
            error("invalid arguments for SentryReporter: " .. v2)
        end
    end

    local u12 = {_isEnabled = true, _lastLogTime = 0, _httpService = self.httpService}
    u12._ixpService = if not FFlagLuaAppSentryReportIxpLayersAsFeatureFlags then nil else self.ixpService
    u12._processErrorReportMethod = self.processErrorReportMethod
    u12._sharedAttributes = {}
    u12._sharedAnnotations = {}
    u12._generateLogMethod = self.generateLogMethod
    u12._logIntervalInSeconds = self.logIntervalInSeconds or 5
    u12._dsn = self.dsn
    u12._environment = self.environment
    u12._release = self.release
    u12._sentryClient = Client:new(
        {dsn = self.dsn, environment = self.environment, release = self.release},
        self.httpService
    )
    u12._errorQueuedCallback = self.errorQueuedCallback or nil
    u12._errorFlushedCallback = self.errorFlushedCallback or nil
    u12._sentryClientSuccessCallback = self.sentryClientSuccessCallback or nil
    u12._sentryClientFailureCallback = self.sentryClientFailureCallback or nil
    u12._logAttachmentSuccessCallback = self.logAttachmentSuccessCallback or nil
    u12._logAttachmentFailureCallback = self.logAttachmentFailureCallback or nil
    u12._shouldLogDevelopmentInfo = isDevelopmentMode and self.disableDevelopmentLogging ~= true

    setmetatable(u12, u86)

    local function reportQueuedError(a1, a2, a3)
        -- Line: 252
        -- upvalues: u12 (val)
        -- types: a1: string, a2: table, a3: number
        if u12:sendErrorReport(a2.errorReport, a2.log) and u12._errorFlushedCallback ~= nil then
            u12._errorFlushedCallback(a3)
        end
    end

    local v3 = ErrorQueue.new(
        reportQueuedError,
        (Cryo.Dictionary.join(
            {queueTimeLimit = FIntSentryDebugLevelQueueTimeLimitSeconds},
            self.debugQueueOptions or {}
        ))
    )
    u12._debugLevelQueue = v3

    v3:startTimer()

    local v4 = ErrorQueue.new(
        reportQueuedError,
        Cryo.Dictionary.join(
            {flushImmediately = true, queueTimeLimit = FIntSentryErrorLevelQueueTimeLimitSeconds},
            self.errorQueueOptions or {}
        )
    )
    u12._errorLevelQueue = v4

    v4:startTimer()

    return u12
end

function u86.isTooOldToReportErrors(a1)
    -- Line: 291
    -- upvalues: RunService (val), FIntOldestUAVersionToReportErrors (val)
    local v1 = tonumber((string.match(RunService:GetRobloxVersion(), ".(%d+).")))

    if not v1 then
        return false
    end

    if v1 < FIntOldestUAVersionToReportErrors then
        return true
    end

    return false
end

function u86:_sendLogAttachment(a2, a3) -- Line: 315; types: self: table, a2: string, a3: string
    local v1, v2, v3
    local v4 = string.len(a3)
    local v5 = string.len(a3)

    if not (v5 <= 20971520) then
        v3 = string.format("[LOG TRUNCATED - Original size: %.2f MB, kept latest %.2f MB]\n\n", v5 / 1048576, 20)
        v1 = v3 .. string.sub(a3, v5 - (20971520 - (string.len(v3))) + 1)
        v2 = true
    else
        v1 = a3
        v2 = false
    end

    if v2 and self._shouldLogDevelopmentInfo then
        v5 = string.format("Log attachment truncated: original %.2f MB, sending latest %.2f MB", v4 / 1048576, 20)
        print("[Sentry] " .. v5)
    end

    if self._shouldLogDevelopmentInfo and not v2 then
        v3 = string.format("Sending log attachment for event: %s (%.2f KB)", a2, v4 / 1024)
        print("[Sentry] " .. v3)
    end

    self._sentryClient:send_event_with_attachments(
        a2,
        {{filename = "app.log", content_type = "text/plain", data = v1}},
        function(a1, a2_2, a3) -- Line: 346; upvalues: self (val), a2 (val)
            if a1 then
                if self._shouldLogDevelopmentInfo then
                    print("[Sentry] Successfully attached log to event:", a2)
                end

                if self._logAttachmentSuccessCallback == nil then
                    return
                end

                self._logAttachmentSuccessCallback()

                return
            end

            if self._shouldLogDevelopmentInfo then
                local v1 = if type(a2_2) ~= "table" then
                    tostring(a2_2)
                else
                    a2_2.error or "unknown error"
                warn("[Sentry] Failed to attach log:", v1)
            end

            if self._logAttachmentFailureCallback ~= nil then
                self._logAttachmentFailureCallback(a2_2)
            end
        end
    )
end

function u86:_handleSentryExceptionCallback(a2, a3, a4, a5)
    -- Line: 379
    -- types: self: table, a2: boolean, a4: string?, a5: string?
    if not a2 then
        if self._shouldLogDevelopmentInfo then
            local v1 = if type(a3) ~= "table" then tostring(a3) else a3.error or "unknown error"
            warn("[Sentry] Failed to report error to Sentry:", v1)
        end

        if self._sentryClientFailureCallback ~= nil then
            self._sentryClientFailureCallback(a3)
        end

        return
    end

    if self._shouldLogDevelopmentInfo then
        print("[Sentry] Successfully reported error to Sentry:", a4)
    end

    if self._sentryClientSuccessCallback ~= nil then
        self._sentryClientSuccessCallback()
    end

    if a5 and a4 then
        self:_sendLogAttachment(a4, a5)
    end
end

function u86:sendErrorReport(a2, a3)
    -- Line: 411
    -- upvalues: isDevelopmentMode (val), Constants (val), SentryReporterUtility (val)
    -- upvalues: FFlagLuaAppSentryReportIxpLayersAsFeatureFlags (val), buildIxpFeatureFlagsContext (val), u83 (val)
    -- types: self: table, a3: string?
    if not self._isEnabled or self:isTooOldToReportErrors() then
        return false
    end

    if isDevelopmentMode then
        assert((a2:validate()))
    end

    local v1 = a2.message or "Unknown error message"
    local level = a2.level or Constants.DEFAULT_ERROR_LEVEL
    local v2 = SentryReporterUtility.parseErrorToContext(a2)
    local v3 = SentryReporterUtility.parseThreadsToSentry(a2.threads)

    if FFlagLuaAppSentryReportIxpLayersAsFeatureFlags then
        v2.flags = buildIxpFeatureFlagsContext(self._ixpService or game:GetService("IXPService"))
    end

    local stacktrace = nil

    if v3 and v3.values then
        for i, v in ipairs(v3.values) do
            if v.main ~= true and v.crashed ~= true then
                continue
            end

            stacktrace = v.stacktrace
            break
        end
    end

    local v4 = nil

    if u83 and a2.breadcrumbs and #a2.breadcrumbs > 0 then
        local breadcrumbs = a2.breadcrumbs
        local v5 = #breadcrumbs

        if not (v5 <= 100) then
            local v6 = {}

            for i2 = v5 - 100 + 1, v5 do
                table.insert(v6, breadcrumbs[i2])
            end

            v4 = v6
        else
            v4 = breadcrumbs
        end
    end

    if self._shouldLogDevelopmentInfo then
        print("[Sentry] Report Context:", v2)
        print("[Sentry] Threads:", v3)
        print("[Sentry] Main Stacktrace:", stacktrace)
        print("[Sentry] Level:", level)
        print("[Sentry] Breadcrumbs:", v4)
    end

    local _sentryClient = self._sentryClient
    local timestamp = a2.timestamp
    local tags = a2.tags

    _sentryClient:capture_exception(
        {type = "LuaError", message = v1, stacktrace = stacktrace},
        level,
        v2,
        v3,
        function(a1, a2, a3_2) -- Line: 476; upvalues: self (val), a3 (val)
            self:_handleSentryExceptionCallback(a1, a2, a3_2, a3)
        end,
        v4,
        timestamp,
        tags
    )

    return true
end

function u86._sendLogToReport(a1, a2, a3) -- Line: 493; types: a1: table, a2: string, a3: string?
    if type(a3) == "string" and #a3 ~= 0 then
        pcall(function() -- Line: 498
        end)
    end
end

function u86:_generateLog() -- Line: 508
    if self._generateLogMethod ~= nil
        and self._logIntervalInSeconds < tick() - self._lastLogTime then
        self._lastLogTime = tick()
        local success, err = pcall(function() -- Line: 512; upvalues: self (val)
            return self._generateLogMethod()
        end)

        if success and type(err) == "string" and #err > 0 then
            return err
        end
    end

    return nil
end

function u86:_generateErrorReport(a2, a3, a4, a5, a6)
    -- Line: 534
    -- upvalues: Cryo (val), ErrorReport (val)
    -- types: self: table, a2: string, a3: string
    local v1

    if type(a4) ~= "table" then
        v1 = ErrorReport.fromMessageAndStack(a2, a3, a6)

        if type(a4) == "string" then
            v1:addAnnotations({stackDetails = a4})
        end
    else
        v1 = ErrorReport.fromDetails(
            if a6 == nil then a4 else Cryo.Dictionary.join(
                a4,
                {level = a6}
            )
        )
    end

    v1.timestamp = os.time()

    if a5 ~= nil then
        v1:addCustomMetadata(a5)
    end

    v1:addAttributes(self._sharedAttributes)

    if self._sharedAnnotations and next(self._sharedAnnotations) ~= nil then
        v1:addAnnotations(self._sharedAnnotations)
    end

    if self._processErrorReportMethod ~= nil then
        v1 = self._processErrorReportMethod(v1)
    end

    return v1, (self:_generateLog())
end

function u86.reportErrorImmediately(a1, a2, a3, a4, a5, a6) -- Line: 595; types: a1: table, a2: string, a3: string
    if not a1._isEnabled then
        return
    end

    local v1, v2 = a1:_generateErrorReport(a2, a3, a4, a5, a6)
    a1:sendErrorReport(v1, v2)
end

function u86:_getQueueForLevel(a2) -- Line: 611; upvalues: Constants (val)
    if self._errorLevelQueue ~= nil and (a2 or Constants.DEFAULT_ERROR_LEVEL) == "error" then
        return self._errorLevelQueue
    end

    return self._debugLevelQueue
end

function u86.reportErrorDeferred(a1, a2, a3, a4, a5, a6) -- Line: 629; types: a1: table, a2: string, a3: string
    if not a1._isEnabled then
        return
    end

    local v1 = string.format("%s | %s", a2 or "", a3 or "")
    local v2 = a1:_getQueueForLevel(a6)
    local v3 = {}

    if not v2:hasError(v1) then
        local v4, v5 = a1:_generateErrorReport(a2, a3, a4, a5, a6)
        v3 = {errorReport = v4, log = v5}
    end

    if a1._errorQueuedCallback ~= nil then
        a1._errorQueuedCallback()
    end

    v2:addError(v1, v3)
end

function u86:reportAllErrors() -- Line: 670
    if self._debugLevelQueue ~= nil then
        self._debugLevelQueue:reportAllErrors()
    end

    if self._errorLevelQueue ~= nil then
        self._errorLevelQueue:reportAllErrors()
    end
end

function u86.stop(a1) -- Line: 683
    a1._isEnabled = false

    if a1._debugLevelQueue ~= nil then
        a1:reportAllErrors()
        a1._debugLevelQueue:stopTimer()
    end

    if a1._errorLevelQueue ~= nil then
        a1._errorLevelQueue:stopTimer()
    end
end

function u86.updateSharedAttributes(a1, a2)
    -- Line: 705
    -- upvalues: Cryo (val), IAttributes (val), isDevelopmentMode (val)
    local v1 = Cryo.Dictionary.join(a1._sharedAttributes, a2)
    local v2, v3 = IAttributes(v1)

    if not v2 then
        if not isDevelopmentMode then
            return
        else
            assert(v2, v3)
        end
    end

    a1._sharedAttributes = v1
end

function u86.setTag(a1, a2, a3) -- Line: 729; types: a1: table, a2: string, a3: string
    a1._sentryClient:set_tag(a2, a3)
end

function u86.setUser(a1, a2) -- Line: 738
    a1._sentryClient:set_user(a2)
end

function u86.updateSharedAnnotations(a1, a2)
    -- Line: 747
    -- upvalues: Cryo (val), IAnnotations (val), isDevelopmentMode (val)
    local v1 = Cryo.Dictionary.join(a1._sharedAnnotations, a2)
    local v2, v3 = IAnnotations(v1)

    if not v2 then
        if not isDevelopmentMode then
            return
        else
            assert(v2, v3)
        end
    end

    a1._sharedAnnotations = v1
end

return u86