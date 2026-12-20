-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.ConversationHeaderFadeLayout
-- Decompile time: 3.92 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local React = require(Parent.React)

return {
    getHeaderOverlapPadding = function(a1) -- Line: 19
        return a1:map(function(a1) -- Line: 20; types: a1: number
            return UDim.new(0, -a1)
        end)
    end,
    getHeaderVisibleHeight = function(a1, a2) -- Line: 27; upvalues: React (val)
        if type(a2) == "number" then
            local u10 = 1 - math.clamp(a2, 0, 1)
            return a1:map(function(a1) -- Line: 30; upvalues: u10 (val); types: a1: number
                return a1 * u10
            end)
        end

        if a2 ~= nil then
            return React.joinBindings({height = a1, fade = a2}):map(function(a1) -- Line: 37; types: a1: table
                return a1.height * (1 - math.clamp(a1.fade, 0, 1))
            end)
        end

        return a1
    end,
    getContentTopPadding = function(a1, a2, a3) -- Line: 49; upvalues: React (val)
        return React.joinBindings({height = a1, visibleHeight = a2, canvasY = a3}):map(function(a1)
            -- Line: 58
            -- types: a1: table
            local v1 = math.max(a1.height - a1.canvasY, 0)
            return a1.height - (math.min(a1.height - a1.visibleHeight, v1))
        end)
    end,
    getHeaderInteractable = function(a1) -- Line: 66
        if type(a1) == "number" then
            return a1 < 1
        end

        if a1 ~= nil then
            return a1:map(function(a1) -- Line: 70; types: a1: number
                return a1 < 1
            end)
        end

        return true
    end,
}