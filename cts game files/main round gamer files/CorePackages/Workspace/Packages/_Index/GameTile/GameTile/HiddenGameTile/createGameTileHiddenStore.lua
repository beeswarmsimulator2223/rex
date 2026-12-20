-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.HiddenGameTile.createGameTileHiddenStore
-- Decompile time: 1.77 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local Signals = require(Parent.Signals)
local FFlagLuaAppNotInterestedTileFeedbackButton = (require(Parent.SharedFlags)).FFlagLuaAppNotInterestedTileFeedbackButton

return function() -- Line: 26; upvalues: Signals (val), FFlagLuaAppNotInterestedTileFeedbackButton (val)
    local u3, u4 = Signals.createSignal({})
    local u13 = nil
    local u14 = nil

    if FFlagLuaAppNotInterestedTileFeedbackButton then
        local v1, v2 = Signals.createSignal({})
        u13 = v1
        u14 = v2
    end

    return {
        setGameHidden = function(a1, a2) -- Line: 33; upvalues: u3 (val), u4 (val); types: a1: string, a2: boolean
            local v1 = table.clone(u3(false))
            v1[a1] = a2

            u4(v1)
        end,
        getHiddenGames = u3,
        setGameFeedbackOpener = if not FFlagLuaAppNotInterestedTileFeedbackButton then
            nil
        else
            function(a1, a2) -- Line: 43; upvalues: u13 (ref), u14 (ref); types: a1: string, a2: function?
                local v1 = table.clone(u13(false))

                if not a2 then
                    v1[a1] = nil
                else
                    v1[a1] = a2
                end

                u14(v1)
            end,
        getFeedbackOpeners = if not FFlagLuaAppNotInterestedTileFeedbackButton then nil else u13,
    }
end