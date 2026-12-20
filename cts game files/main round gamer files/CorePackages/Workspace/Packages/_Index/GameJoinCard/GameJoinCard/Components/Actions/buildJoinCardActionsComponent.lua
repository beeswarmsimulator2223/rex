-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.buildJoinCardActionsComponent
-- Decompile time: 1.72 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
require(Parent.React)

local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local FFlagCoplayHistoryGameJoinCard = require(Parent.SharedFlags).FFlagCoplayHistoryGameJoinCard

require(script.Parent.Types)

return function(a1, a2, a3, a4, a5)
    -- Line: 20
    -- upvalues: FFlagCoplayHistoryGameJoinCard (val), UserCtaAction (val)
    -- types: a1: table, a2: table, a3: function, a4: function, a5: boolean?
    local v1, v2, v3
    local v4 = {}
    local v5 = nil

    if FFlagCoplayHistoryGameJoinCard and a5 then
        v5 = {title = a2.recentCoplay}
    end

    local v6 = nil
    local v7 = nil
    local v8 = a2

    for i, j in a1, v6, v7 do
        if v5 == nil then
            if j.id == UserCtaAction.JoinExperience then
                v5 = {title = v8.playTogether}
            elseif j.id == UserCtaAction.PlayExperience then
                v5 = {title = v8.playTogetherSoon, subtitle = v8.differentServer}
            end
        end

        v1 = j

        if not j.keepOpenOnActivate then
            v1 = table.clone(j)

            function v1.onActivated(...) -- Line: 52; upvalues: j (val), a3 (val)
                j.onActivated(...)
                a3()
            end
        end

        v2 = ("Action_%*"):format(i)
        v3 = if v1.render == nil then v9(v1, i) else v1.render(v1, i)
        v4[v2] = v3
    end

    return v4, v5
end