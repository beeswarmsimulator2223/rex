-- Script path: game:GetService("CorePackages").Packages._Index.SignalsExperimental.SignalsExperimental
-- Decompile time: 0.36 ms

return {
    batch = (require(script.Parent.SignalsScheduler)).batch,
    createProxy = require(script.createProxy),
    createReducer = require(script.createReducer),
    onDisposed = require(script.onDisposed),
}