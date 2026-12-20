-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared.ReactSharedInternals
-- Decompile time: 0.96 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.LuauPolyfill).console

local function onlyInTestError(a1) -- Line: 28; upvalues: console (val); types: a1: string
    return function() -- Line: 29; upvalues: console (upval), a1 (val)
        console.error(a1 .. " is only available in tests, not in production")
    end
end

local ReactCurrentDispatcher = require(script.ReactCurrentDispatcher)
local ReactCurrentBatchConfig = require(script.ReactCurrentBatchConfig)
local ReactCurrentOwner = require(script.ReactCurrentOwner)
local ReactDebugCurrentFrame = require(script.ReactDebugCurrentFrame)

return {
    ReactCurrentDispatcher = ReactCurrentDispatcher,
    ReactCurrentBatchConfig = ReactCurrentBatchConfig,
    ReactCurrentOwner = ReactCurrentOwner,
    IsSomeRendererActing = require(script.IsSomeRendererActing),
    ReactDebugCurrentFrame = if not ReactGlobals.__DEV__ then
        {
            setExtraStackFrame = function(a1) -- Line: 52; types: a1: string?
            end,
        }
    else
        ReactDebugCurrentFrame,
}