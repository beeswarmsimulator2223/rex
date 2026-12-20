-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UiShellEvents.UiShellEvents.Analytics.uiStatusBarTappedEvent
-- Decompile time: 0.92 ms

local UiShellEvents = script:FindFirstAncestor("UiShellEvents")
local Parent = UiShellEvents.Parent
local t = require(Parent.t)
local Logger = require(UiShellEvents.Logger)
local u15 = t.strictInterface({page = t.string})

return function(a1, a2, a3) -- Line: 14; upvalues: u15 (val), Logger (val); types: a2: string, a3: table
    local v1, v2 = u15(a3)

    if not v1 then
        Logger:error(v2)
    end

    a1:sendEventDeferred(a2, "uiShellStatusBarTapped", a3)
end