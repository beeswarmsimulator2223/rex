-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters.Backtrace.BacktraceReporter
-- Decompile time: 11.71 ms

local Parent = script:FindFirstAncestor("ErrorReporters").Parent
local RunService = game:GetService("RunService")
local Cryo = require(Parent.Cryo)
local t = require(Parent.t)
local BacktraceReport = require(script.Parent.BacktraceReport)
local ErrorQueue = require(script.Parent.Parent.ErrorQueue)
local FFlagLuaAppEnableBacktraceSessionInfo = require(script.Parent.Flags.FFlagLuaAppEnableBacktraceSessionInfo)
local u36 = RunService:IsStudio()
local FIntOldestUAVersionToReportErrors = require(script.Parent.Parent.FIntOldestUAVersionToReportErrors)
local u43 = {}
u43.__index = u43
local u70 = t.strictInterface({
    httpService = t.some(
        t.instanceOf("HttpService"),
        t.interface({
            JSONEncode = t.callback,
            JSONDecode = t.callback,
            RequestInternal = t.callback,
        })
    ),
    token = t.string,
    processErrorReportMethod = t.optional(t.callback),
    queueOptions = t.optional(t.table),
    generateLogMethod = t.optional(t.callback),
    logIntervalInSeconds = t.optional(t.numberPositive),
})

function u43.new(a1) -- Line: 42; upvalues: u70 (val), u36 (val), u43 (val), ErrorQueue (val)
    local v1, v2 = u70(a1)
    local u27 = nil

    if v1 then
        u27 = {
            _isEnabled = true,
            _lastLogTime = 0,
            _httpService = a1.httpService,
            _reportUrl = (game:GetFastString("ErrorUploadToBacktraceBaseUrl")) .. "token=" .. a1.token,
            _processErrorReportMethod = a1.processErrorReportMethod,
            _sharedAttributes = {},
            _sharedAnnotations = {},
            _generateLogMethod = a1.generateLogMethod,
            _logIntervalInSeconds = a1.logIntervalInSeconds or 60,
        }
    elseif u36 then
        error("invalid arguments for BacktraceReporter: " .. v2)
    elseif not _G.__DEV__ then
        u27 = {_isEnabled = false}
    else
        error("invalid arguments for BacktraceReporter: " .. v2)
    end

    local v3 = u27
    setmetatable(v3, u43)

    if u27._isEnabled then
        u27._errorQueue = ErrorQueue.new(
            function(...) -- Line: 72; upvalues: u27 (ref)
                u27:_reportErrorFromErrorQueue(...)
            end,
            a1.queueOptions
        )
        u27._errorQueue:startTimer()
    end

    return u27
end

function u43.isTooOldToReportErrors(a1)
    -- Line: 85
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

function u43:sendErrorReport(a2, a3) -- Line: 97; upvalues: u36 (val)
    if not self._isEnabled or self:isTooOldToReportErrors() then
        return
    end

    if u36 or _G.__DEV__ then
        assert((a2:validate()))
    end

    local success, err = pcall(function() -- Line: 113; upvalues: self (val), a2 (val)
        return self._httpService:JSONEncode(a2)
    end)

    if not success then
        warn("Cannot convert report to Json")
        return
    end

    pcall(function() -- Line: 122; upvalues: self (val), err (val), a3 (val)
        (self._httpService:RequestInternal({
            Method = "POST",
            Url = self._reportUrl .. "&format=json",
            Headers = {["Content-Type"] = "application/json"},
            Body = err,
        })):Start(function(a1, a2) -- Line: 132; upvalues: a3 (upval), self (upval)
            if a2.StatusCode == 200 and a3 ~= nil then
                local success, err = pcall(function() -- Line: 136; upvalues: self (upval), a2 (val)
                    return self._httpService:JSONDecode(a2.Body)
                end)

                if success and err._rxid ~= nil then
                    self:_sendLogToReport(err._rxid, a3)
                end
            end
        end)
    end)
end

function u43._sendLogToReport(a1, a2, a3) -- Line: 148
    if type(a3) == "string" and #a3 ~= 0 then
        pcall(function() -- Line: 153; upvalues: a1 (val), a2 (val), a3 (val)
            a1._httpService:RequestInternal({
                Method = "POST",
                Url = a1._reportUrl .. "&object=" .. a2 .. "&attachment_name=log.txt",
                Headers = {["Content-Type"] = "text/plain"},
                Body = a3,
            }):Start(function(a1, a2) -- Line: 163
            end)
        end)
    end
end

function u43:_generateLog() -- Line: 169
    if self._generateLogMethod ~= nil
        and self._logIntervalInSeconds < tick() - self._lastLogTime then
        self._lastLogTime = tick()
        local success, err = pcall(function() -- Line: 173; upvalues: self (val)
            return self._generateLogMethod()
        end)

        if success and type(err) == "string" and #err > 0 then
            return err
        end
    end

    return nil
end

function u43:_generateErrorReport(a2, a3, a4, a5)
    -- Line: 185
    -- upvalues: BacktraceReport (val), FFlagLuaAppEnableBacktraceSessionInfo (val)
    local v1 = if type(a4) ~= "table" then
        BacktraceReport.fromMessageAndStack(a2, a3)
    else
        BacktraceReport.fromDetails(a4)

    if FFlagLuaAppEnableBacktraceSessionInfo and a5 ~= nil then
        v1:addAttributes(a5)
    end

    v1:addAttributes(self._sharedAttributes)
    v1:addAnnotations(self._sharedAnnotations)

    if type(a4) == "string" and a4 ~= "" then
        v1:addAnnotations({stackDetails = a4})
    end

    return v1
end

function u43.reportErrorImmediately(a1, a2, a3, a4, a5) -- Line: 211
    if not a1._isEnabled then
        return
    end

    local v1 = a1:_generateErrorReport(a2, a3, a4, a5)

    if a1._processErrorReportMethod ~= nil then
        v1 = a1._processErrorReportMethod(v1)
    end

    a1:sendErrorReport(v1, (a1:_generateLog()))
end

function u43.reportErrorDeferred(a1, a2, a3, a4, a5) -- Line: 228
    if not a1._isEnabled then
        return
    end

    local v1 = string.format("%s | %s", a2, a3)
    local v2 = {}

    if not a1._errorQueue:hasError(v1) then
        local v3 = a1:_generateErrorReport(a2, a3, a4, a5)

        if a1._processErrorReportMethod ~= nil then
            v3 = a1._processErrorReportMethod(v3)
        end

        v2 = {backtraceReport = v3, log = a1:_generateLog()}
    end

    a1._errorQueue:addError(v1, v2)
end

function u43:_reportErrorFromErrorQueue(a2, a3, a4) -- Line: 255
    local backtraceReport = a3.backtraceReport
    local log = a3.log

    backtraceReport:addAttributes({ErrorCount = a4})
    self:sendErrorReport(backtraceReport, log)
end

local IAttributes = BacktraceReport.IAttributes

function u43.updateSharedAttributes(a1, a2) -- Line: 269; upvalues: Cryo (val), IAttributes (val), u36 (val)
    local v1 = Cryo.Dictionary.join(a1._sharedAttributes, a2)
    local v2, v3 = IAttributes(v1)

    if not v2 then
        if not u36 and not _G.__DEV__ then
            return
        end

        assert(v2, v3)
    end

    a1._sharedAttributes = v1
end

local IAnnotations = BacktraceReport.IAnnotations

function u43.updateSharedAnnotations(a1, a2) -- Line: 288; upvalues: Cryo (val), IAnnotations (val), u36 (val)
    local v1 = Cryo.Dictionary.join(a1._sharedAnnotations, a2)
    local v2, v3 = IAnnotations(v1)

    if not v2 then
        if not u36 and not _G.__DEV__ then
            return
        end

        assert(v2, v3)
    end

    a1._sharedAnnotations = v1
end

function u43:reportAllErrors() -- Line: 305
    if self._errorQueue ~= nil then
        self._errorQueue:reportAllErrors()
    end
end

function u43.stop(a1) -- Line: 311
    a1._isEnabled = false

    if a1._errorQueue ~= nil then
        a1:reportAllErrors()
        a1._errorQueue:stopTimer()
    end
end

return u43