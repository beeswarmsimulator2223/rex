-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LinkingProtocol.LinkingProtocol.LinkingProtocol
-- Decompile time: 10.34 ms

local Parent = script.Parent.Parent
local MessageBusService = game:GetService("MessageBusService")

require(Parent.MessageBus)

local Promise = require(Parent.Promise)
local getFFlagEnableToSwitchToSettingsAppWithRouteLua = require(script.Parent.Flags.getFFlagEnableToSwitchToSettingsAppWithRouteLua)

require(script.Parent.LinkingProtocolTypes)

local DeepLinkSource = require(script.Parent.Enums.DeepLinkSource)
require(script.Parent.Enums.SettingsRoute)

local LinkingService = require(Parent.MockableProxyServices).LinkingService
local u41 = {}
u41.__index = u41
u41.DeepLinkSource = DeepLinkSource

local function getEngineFeature(a1) -- Line: 34; types: a1: string
    return game:GetEngineFeature(a1)
end

function u41.new(a1) -- Line: 38; upvalues: getEngineFeature (val), u41 (val); types: a1: function?
    return (setmetatable(
        {isListeningForURLs = false, _getEngineFeature = a1 or getEngineFeature},
        u41
    ))
end

function u41.registerURL(a1, a2, a3) -- Line: 55; upvalues: LinkingService (val); types: a1: table, a2: string
    local engineHandlingPolicy = if not a3 then nil else a3.engineHandlingPolicy

    if engineHandlingPolicy and a1._getEngineFeature("ExternalOriginOnlyUrlRegistration") then
        LinkingService:RegisterLuaUrlWithPolicy(a2, engineHandlingPolicy)
        return
    end

    LinkingService:RegisterLuaUrl(a2)
end

function u41.getUID(a1) -- Line: 75; upvalues: Promise (val), MessageBusService (val)
    if not game:GetEngineFeature("EnableAppflyerUIDReporting") then
        return Promise.resolve("")
    end

    return Promise.new(function(a1, a2) -- Line: 80; upvalues: MessageBusService (upval)
        MessageBusService:MakeRequest(
            "Linking",
            "getUID",
            {},
            function(a1_2) -- Line: 81; upvalues: a1 (val); types: a1_2: table
                a1(a1_2.uid)
            end,
            {}
        )
    end)
end

function u41.detectURL(a1, a2) -- Line: 95; upvalues: LinkingService (val); types: a1: table, a2: string
    LinkingService:DetectUrl(a2)
end

function u41.isInternalDlicEnabled(a1) -- Line: 102
    return a1._getEngineFeature("EnableDLICInternalIngressSeeding")
end

function u41.createInternalDlic(a1, a2, a3)
    -- Line: 113
    -- upvalues: LinkingService (val)
    -- types: a1: table, a2: string
    return LinkingService:CreateInternalDlic(a2, a3)
end

function u41.detectDeeplinkIntent(a1, a2) -- Line: 123; upvalues: LinkingService (val); types: a1: table, a2: string
    LinkingService:DetectDlic(a2)
end

function u41.adConsentResolved(a1, a2) -- Line: 141; upvalues: MessageBusService (val); types: a1: table, a2: table
    MessageBusService:Publish("Linking.adConsentResolved", a2)
end

function u41.getLastLuaURL(a1) -- Line: 154; upvalues: LinkingService (val)
    return LinkingService:GetLastLuaUrl()
end

function u41.listenForLuaURLs(a1, a2, a3)
    -- Line: 166
    -- upvalues: LinkingService (val)
    -- types: a1: table, a2: function, a3: boolean?
    a1:stopListeningForLuaURLs()

    a1.urlConnection = LinkingService.OnLuaUrl:Connect(function(a1, a2_2, a3) -- Line: 168; upvalues: a2 (val)
        a2(a1, a3)
    end)
    a1.isListeningForURLs = true
    local v1 = LinkingService:StartLuaUrlDelivery()

    if v1 and v1.url then
        a2(v1.url, v1.attributionUrl)
    end
end

function u41:stopListeningForLuaURLs() -- Line: 183; upvalues: LinkingService (val)
    if self.isListeningForURLs then
        self.urlConnection:Disconnect()
        LinkingService:StopLuaUrlDelivery()

        self.isListeningForURLs = false
    end
end

function u41.openURL(a1, a2)
    -- Line: 207
    -- upvalues: Promise (val), LinkingService (val)
    -- types: a1: table, a2: string
    return Promise.new(function(a1, a2_2) -- Line: 208; upvalues: LinkingService (upval), a2 (val)
        a1(LinkingService:OpenUrl(a2))
    end)
end

function u41.isURLRegistered(a1, a2)
    -- Line: 236
    -- upvalues: Promise (val), LinkingService (val)
    -- types: a1: table, a2: string
    return Promise.new(function(a1, a2_2) -- Line: 237; upvalues: LinkingService (upval), a2 (val)
        a1(LinkingService:IsUrlRegistered(a2))
    end)
end

function u41.getAndClearLastPendingURL(a1) -- Line: 251; upvalues: Promise (val), LinkingService (val)
    if not game:GetEngineFeature("LinkingProtocolGetLastPendingUrlEnabled") then
        return Promise.resolve({hasPendingUrl = false})
    end

    return Promise.new(function(a1, a2) -- Line: 258; upvalues: LinkingService (upval)
        a1(LinkingService:GetAndClearLastPendingUrl())
    end)
end

function u41.switchToSettingsApp(a1, a2)
    -- Line: 269
    -- upvalues: getFFlagEnableToSwitchToSettingsAppWithRouteLua (val), Promise (val), LinkingService (val)
    local u5 = if not getFFlagEnableToSwitchToSettingsAppWithRouteLua() then nil else a2
    return Promise.new(function(a1, a2) -- Line: 271; upvalues: LinkingService (upval), u5 (val)
        a1(LinkingService:SwitchToSettingsApp(u5))
    end)
end

function u41.supportsSwitchToSettingsApp(a1, a2) -- Line: 283; upvalues: Promise (val), LinkingService (val)
    return Promise.new(function(a1, a2) -- Line: 284; upvalues: LinkingService (upval)
        a1(LinkingService:SupportsSwitchToSettingsApp())
    end)
end

u41.default = u41.new()

return u41