-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.GamePlayButtonShareLinkAnalytics
-- Decompile time: 0.85 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local t = require(Parent.t)
local mutedError = require(Parent.Loggers).mutedError
local u18 = t.strictInterface({placeId = t.string, playButtonState = t.string, universeId = t.string})

return function(a1, a2) -- Line: 16; upvalues: u18 (val), mutedError (val)
    local v1, v2 = u18(a2)

    if not v1 then
        mutedError(v2)
    end

    a1.EventStream:setRBXEventStream("GamePlayButton", "shareLinkGameJoin", a2)
    a1.Diag:reportCounter("shareLinkGameJoin", 1)
end