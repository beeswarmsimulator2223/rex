-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.getSduiTokensStore
-- Decompile time: 3.97 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Signals = require(Parent.Signals)

require(Parent.Foundation)

local FFlagLuaAppSduiFullTakeoverEnabled = require(Parent.SharedFlags).FFlagLuaAppSduiFullTakeoverEnabled
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local SduiLogger = require(SduiCoreSystem.SduiLogger)

local function createSduiTokensStore()
    -- Line: 32
    -- upvalues: Signals (val), FFlagLuaAppSduiFullTakeoverEnabled (val), SduiLogger (val), SduiErrors (val)
    local u3, v1 = Signals.createSignal(nil)
    local u7 = if not FFlagLuaAppSduiFullTakeoverEnabled then nil else {}

    local function getAppPageTokensSignal(a1, a2)
        -- Line: 42
        -- upvalues: Signals (upval), u3 (val)
        -- types: a1: table, a2: string
        local v1 = a1[a2]

        if v1 == nil then
            local u6, v2 = Signals.createSignal(nil)
            a1[a2] = {
                get = Signals.createComputed(function(a1) -- Line: 49; upvalues: u6 (val), u3 (upval)
                    return u6(a1) or u3(a1)
                end),
                setOverride = v2,
            }
        end

        return v1
    end

    return {
        getTokens = function(a1, a2)
            -- Line: 58
            -- upvalues: FFlagLuaAppSduiFullTakeoverEnabled (upval), u7 (val), getAppPageTokensSignal (val), u3 (val)
            -- upvalues: SduiLogger (upval), SduiErrors (upval)
            -- types: a2: string
            local v1 = if not FFlagLuaAppSduiFullTakeoverEnabled then
                u3(a1)
            else
                if not u7 then u3(a1) else getAppPageTokensSignal(u7, a2).get(a1)

            if v1 == nil then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.GetNilTokens,
                    {message = "Getting tokens before they were set"},
                    a2
                )
            end

            return v1
        end,
        setTokens = v1,
        setTokensForAppPage = function(a1, a2)
            -- Line: 70
            -- upvalues: FFlagLuaAppSduiFullTakeoverEnabled (upval), u7 (val), getAppPageTokensSignal (val)
            -- types: a1: string
            if FFlagLuaAppSduiFullTakeoverEnabled and u7 ~= nil then
                getAppPageTokensSignal(u7, a1).setOverride(a2)
            end
        end,
    }
end

local u23 = nil

return function() -- Line: 86; upvalues: u23 (ref), createSduiTokensStore (val)
    if u23 == nil then
        u23 = createSduiTokensStore()
    end

    return u23
end