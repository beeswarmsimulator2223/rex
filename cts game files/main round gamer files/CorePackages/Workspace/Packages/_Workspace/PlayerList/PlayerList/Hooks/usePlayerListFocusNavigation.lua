-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.usePlayerListFocusNavigation
-- Decompile time: 6.41 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)

require(Parent_2.Signals)

local useFocusGuiObject = (require(Parent_2.ReactFocusNavigation)).useFocusGuiObject
local FocusNavHelper = require(Parent.Common.FocusNavHelper)

require(Parent_2.LeaderboardStore)

local Constants = require(Parent.Common.Constants)

return function()
    -- Line: 57
    -- upvalues: useFocusGuiObject (val), React (val), FocusNavHelper (val), Constants (val), GuiService (val)
    local u1 = useFocusGuiObject()
    local u5 = React.useRef(nil)
    local u9 = React.useRef(nil)
    local u13 = React.useRef({})
    local u18 = React.useCallback(
        function(a1, a2) -- Line: 66; upvalues: FocusNavHelper (upval), u13 (val), u1 (val), u5 (val)
            local v1 = FocusNavHelper.getNextPlayerInstance(u13.current, a1, a2)

            if v1 then
                u1(v1.object)
                return
            end

            u1(u5.current)
        end,
        {}
    )
    local u23 = React.useCallback(
        function()
            -- Line: 78
            -- upvalues: u9 (val), Constants (upval), u13 (val), u1 (val), u5 (val), FocusNavHelper (upval)
            if u9.current and u9.current ~= Constants.SELECTED_TITLE_PLAYER_ID then
                local v1 = nil
                local v2 = nil

                for i, j in u13.current, v1, v2 do
                    for k, n in j.players do
                        if n.userId == u9.current then
                            u1(n.object)
                            return
                        end
                    end
                end
            end

            if u5.current then
                u1(u5.current)
                return
            end

            local v3 = FocusNavHelper.getFirstPlayerInstance(u13.current)

            if v3 then
                u1(v3.object)
            end
        end,
        {}
    )
    local u28 = React.useCallback(
        function(a1) -- Line: 104; upvalues: u13 (val)
            return function(a1_2, a2, a3)
                -- Line: 105
                -- upvalues: u13 (upval), a1 (val)
                -- types: a1_2: number, a2: userdata?
                if a2 and u13.current[a1] then
                    local players = u13.current[a1].players
                    players[a1_2] = {userId = a1_2, object = a2, order = a3}
                end
            end
        end,
        {}
    )
    local u33 = React.useCallback(
        function(a1) -- Line: 118; upvalues: u13 (val), GuiService (upval), u18 (val)
            return function(a1_2)
                -- Line: 119
                -- upvalues: u13 (upval), a1 (val), GuiService (upval), u18 (upval)
                -- types: a1_2: number
                local v1 = u13.current[a1]

                if not v1 then
                    return
                end

                local v2 = v1.players[a1_2]

                if not v2 then
                    return
                end

                if GuiService.SelectedCoreObject == v2.object then
                    u18(v2, a1)
                end

                u13.current[a1].players[a1_2] = nil
            end
        end,
        {}
    )
    local u38 = React.useCallback(
        function(a1, a2) -- Line: 138; upvalues: u28 (val), u33 (val), u13 (val)
            local v1 = {
                teamId = a1,
                order = a2,
                players = {},
                registerPlayerInstance = u28(a1),
                unregisterPlayerInstance = u33(a1),
            }
            u13.current[a1] = v1

            return v1
        end,
        {}
    )
    local u43 = React.useCallback(
        function(a1) -- Line: 152; upvalues: u13 (val)
            u13.current[a1] = nil
        end,
        {}
    )
    local u48 = React.useCallback(
        function(a1) -- Line: 156; upvalues: u5 (val); types: a1: userdata?
            u5.current = a1
        end,
        {}
    )
    local u53 = React.useCallback(
        function(a1) -- Line: 160; upvalues: u9 (val); types: a1: number?
            u9.current = a1
        end,
        {}
    )
    local u58 = React.useCallback(
        function(a1) -- Line: 164; upvalues: u1 (val), u5 (val), u9 (val), u13 (val); types: a1: boolean?
            if a1 then
                u1(nil)
            end

            u5.current = nil
            u9.current = nil
            u13.current = {}
        end,
        {}
    )

    return React.useMemo(
        function() -- Line: 175; upvalues: u23 (val), u38 (val), u43 (val), u48 (val), u53 (val), u58 (val)
            return {
                getFocus = u23,
                registerTeamInstance = u38,
                unregisterTeamInstance = u43,
                setTitlePlayerInstance = u48,
                setSelectedPlayerId = u53,
                cleanup = u58,
            }
        end,
        {u23, u38, u43, u48, u53, u58}
    )
end