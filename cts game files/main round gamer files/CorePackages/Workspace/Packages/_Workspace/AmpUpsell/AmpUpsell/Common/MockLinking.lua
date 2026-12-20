-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Common.MockLinking
-- Decompile time: 1.61 ms

local Parent = (script:FindFirstAncestor("AmpUpsell")).Parent
local Promise = require(Parent.Promise)
local u9 = {}
u9.__index = u9

function u9.new() -- Line: 12; upvalues: u9 (val)
    return (setmetatable(
        {},
        u9
    ))
end

function u9.registerURL(a1, a2) -- Line: 16; types: a1: table, a2: string
end

function u9.detectURL(a1, a2) -- Line: 20; types: a1: table, a2: string
end

function u9.isInternalDlicEnabled(a1) -- Line: 24
    return false
end

function u9.createInternalDlic(a1, a2, a3) -- Line: 28; types: a1: table, a2: string, a3: string
    return "mock-deeplink-id"
end

function u9.detectDeeplinkIntent(a1, a2) -- Line: 32; types: a1: table, a2: string
end

function u9.listenForLuaURLs(a1, a2) -- Line: 34; types: a1: table, a2: function
end

function u9.stopListeningForLuaURLs(a1) -- Line: 38
end

function u9.openURL(a1, a2) -- Line: 42; upvalues: Promise (val); types: a1: table, a2: string
    a1.lastOpenedURL = a2
    return Promise.resolve(true)
end

function u9.isURLRegistered(a1, a2) -- Line: 47; upvalues: Promise (val); types: a1: table, a2: string
    return Promise.resolve(true)
end

return u9