-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ErrorReporters.ErrorReporters
-- Decompile time: 2.19 ms

local SentryReporter = require(script.Sentry.SentryReporter)
return {
    ["jest.config"] = script["jest.config"],
    BacktraceReporter = require(script.Backtrace.BacktraceReporter),
    SentryReporter = SentryReporter,
    ErrorReport = require(script.Sentry.ErrorReport),
    ErrorQueue = require(script.ErrorQueue),
    TokenBucketRateLimiter = require(script.TokenBucketRateLimiter),
    FFlagLuaAppEnableBacktraceSessionInfo = require(script.Backtrace.Flags.FFlagLuaAppEnableBacktraceSessionInfo),
}