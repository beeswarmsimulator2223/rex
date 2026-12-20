-- Script path: game:GetService("CorePackages").Packages._Index["LuauPolyfill-31ab8d40-1.2.3"].LuauPolyfill
-- Decompile time: 1.36 ms

local Parent = script.Parent
local Boolean = require(Parent.Boolean)
local Collections = require(Parent.Collections)
local Console = require(Parent.Console)
local Math = require(Parent.Math)
local Number = require(Parent.Number)
local String = require(Parent.String)
local Symbol = require(Parent.Symbol)
local Timers = require(Parent.Timers)

require(Parent.ES7Types)

local AssertionError = require(script.AssertionError)
local Error = require(script.Error)

require(script.Promise)

return {
    Array = Collections.Array,
    AssertionError = AssertionError,
    Boolean = Boolean,
    console = Console,
    Error = Error,
    extends = require(script.extends),
    instanceof = require(Parent.InstanceOf),
    Math = Math,
    Number = Number,
    Object = Collections.Object,
    Map = Collections.Map,
    coerceToMap = Collections.coerceToMap,
    coerceToTable = Collections.coerceToTable,
    Set = Collections.Set,
    WeakMap = Collections.WeakMap,
    String = String,
    Symbol = Symbol,
    setTimeout = Timers.setTimeout,
    clearTimeout = Timers.clearTimeout,
    setInterval = Timers.setInterval,
    clearInterval = Timers.clearInterval,
    util = {inspect = Collections.inspect},
}