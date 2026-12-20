-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Hooks.BuildCredentialsProtocolHook
-- Decompile time: 5.50 ms

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local HttpService = game:GetService("HttpService")
local Parent = GenericChallenges.Parent
local default = require(Parent.CredentialsProtocol).CredentialsProtocol.default
local JavascriptHybrid = require(GenericChallenges.Types.JavascriptHybrid)

require(GenericChallenges.Middleware.BuildHybridCallback)

local GetFFlagLuaAppEnableCredentialsProtocol = require(Parent.CredentialsProtocol).Flags.GetFFlagLuaAppEnableCredentialsProtocol
local GetFIntLuaAppCredentialsProtocolAvailableTimeout = require(Parent.CredentialsProtocol).Flags.GetFIntLuaAppCredentialsProtocolAvailableTimeout
local GetFIntLuaAppCredentialsProtocolTimeout = require(Parent.CredentialsProtocol).Flags.GetFIntLuaAppCredentialsProtocolTimeout
local u44 = game:DefineFastFlag("EnableGetCredentialsInCredentialsProtocolHook", false)
local ExecuteJavaScriptInWebView = require(GenericChallenges.Utils.ExecuteJavaScriptInWebView)

return function(a1)
    -- Line: 19
    -- upvalues: default (val), ExecuteJavaScriptInWebView (val), GetFFlagLuaAppEnableCredentialsProtocol (val)
    -- upvalues: JavascriptHybrid (val), GetFIntLuaAppCredentialsProtocolAvailableTimeout (val), u44 (val)
    -- upvalues: GetFIntLuaAppCredentialsProtocolTimeout (val), HttpService (val)
    -- types: a1: table?
    local defaultCredentialsProtocol = default
    local defaultExecuteJavaScriptInWebView = ExecuteJavaScriptInWebView
    local defaultCredentialsProtocolEnabled = GetFFlagLuaAppEnableCredentialsProtocol()

    if a1 ~= nil and a1.defaultExecuteJavaScriptInWebView ~= nil then
        defaultExecuteJavaScriptInWebView = a1.defaultExecuteJavaScriptInWebView
    end

    if a1 ~= nil and a1.defaultCredentialsProtocol ~= nil then
        defaultCredentialsProtocol = a1.defaultCredentialsProtocol
    end

    if a1 ~= nil and a1.defaultCredentialsProtocolEnabled ~= nil then
        defaultCredentialsProtocolEnabled = a1.defaultCredentialsProtocolEnabled
    end

    return function(a1)
        -- Line: 36
        -- upvalues: defaultCredentialsProtocolEnabled (ref), JavascriptHybrid (upval), defaultCredentialsProtocol (ref)
        -- upvalues: default (upval), GetFIntLuaAppCredentialsProtocolAvailableTimeout (upval)
        -- upvalues: defaultExecuteJavaScriptInWebView (ref), u44 (upval)
        -- upvalues: GetFIntLuaAppCredentialsProtocolTimeout (upval), HttpService (upval)
        if defaultCredentialsProtocolEnabled then
            if a1.feature == JavascriptHybrid.Feature.CredentialsProtocolAvailable then
                ((defaultCredentialsProtocol:isAvailable(default.CredentialsTypes.FIDO2, (GetFIntLuaAppCredentialsProtocolAvailableTimeout()))):andThen(function(a1_2)
                    -- Line: 44
                    -- upvalues: defaultExecuteJavaScriptInWebView (upval), a1 (val)
                    local v1 = a1_2.isAvailable or false
                    defaultExecuteJavaScriptInWebView.Execute(a1.data.callId, (tostring(v1)))
                end)):catch(function() -- Line: 48; upvalues: defaultExecuteJavaScriptInWebView (upval), a1 (val)
                    defaultExecuteJavaScriptInWebView.Execute(a1.data.callId, "false")
                end)
            elseif u44 and a1.feature == JavascriptHybrid.Feature.GetCredentials then
                ((defaultCredentialsProtocol:getCredentials(default.CredentialsTypes.FIDO2, a1.data.authenticationOptionsJSON, (GetFIntLuaAppCredentialsProtocolTimeout()))):andThen(function(a1_2)
                    -- Line: 61
                    -- upvalues: defaultExecuteJavaScriptInWebView (upval), a1 (val), HttpService (upval)
                    defaultExecuteJavaScriptInWebView.Execute(a1.data.callId, if not a1_2 then "" else HttpService:JSONEncode(a1_2))
                end)):catch(function() -- Line: 67; upvalues: defaultExecuteJavaScriptInWebView (upval), a1 (val)
                    defaultExecuteJavaScriptInWebView.Execute(a1.data.callId, "")
                end)
            end
        end

        return false
    end
end