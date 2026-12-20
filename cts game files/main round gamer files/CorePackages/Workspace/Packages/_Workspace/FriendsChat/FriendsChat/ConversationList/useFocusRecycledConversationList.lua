-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.useFocusRecycledConversationList
-- Decompile time: 7.91 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local RunService = game:GetService("RunService")
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local Signals = require(Parent.Signals)
local GetFriendsChatNavigationStore = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local isFocusRequestFresh = require(FriendsChat.Focus.isFocusRequestFresh)
local useClearFocusOnReusedRow = require(script.Parent.useClearFocusOnReusedRow)
local FocusNavigationContext = ReactFocusNavigation.FocusNavigationContext

return function(a1, a2)
    -- Line: 33
    -- upvalues: React (val), FocusNavigationContext (val), useClearFocusOnReusedRow (val)
    -- upvalues: GetFriendsChatNavigationStore (val), Signals (val), isFocusRequestFresh (val), RunService (val)
    -- types: a1: string?, a2: function
    local u5 = React.useContext(FocusNavigationContext)
    local u9 = React.useRef(nil)
    local u13 = React.useRef(a1)
    u13.current = a1
    local u17 = React.useRef(nil)

    useClearFocusOnReusedRow(u9, u17)

    local u25 = React.useRef(nil)
    local u30 = React.useCallback(
        function() -- Line: 46; upvalues: u9 (val), u13 (val)
            local current = u9.current
            local current_2 = u13.current

            if current ~= nil and current_2 ~= nil then
                return current.findRow(current_2)
            end

            return nil
        end,
        {}
    )
    local v1 = {u5, u30, a2}

    React.useEffect(
        function()
            -- Line: 55
            -- upvalues: GetFriendsChatNavigationStore (upval), u5 (val), Signals (upval), u25 (val)
            -- upvalues: isFocusRequestFresh (upval), u30 (val), a2 (val), RunService (upval)
            local u2 = GetFriendsChatNavigationStore(false)

            local function getFocused() -- Line: 57; upvalues: u5 (upval)
                if u5 ~= nil then
                    return (u5.focusedGuiObject:getValue())
                end

                return nil
            end

            local u4 = nil

            local function stopWaiting() -- Line: 61; upvalues: u4 (ref)
                if u4 ~= nil then
                    u4:Disconnect()

                    u4 = nil
                end
            end

            local u9 = Signals.createEffect(function(a1)
                -- Line: 67
                -- upvalues: u4 (ref), u2 (val), u25 (upval), u5 (upval), isFocusRequestFresh (upval), u30 (upval)
                -- upvalues: a2 (upval), RunService (upval)
                local focused

                if u4 ~= nil then
                    u4:Disconnect()

                    u4 = nil
                end

                local u11 = u2.getConversationListFocusRequestTime(a1)

                if u11 == nil then
                    return
                end

                local current = u25.current

                if current == nil or current.requestTime ~= u11 then
                    focused = if u5 == nil then nil else u5.focusedGuiObject:getValue()
                    u25.current = {requestTime = u11, focused = focused}
                else
                    focused = current.focused
                end

                local function tryConsume()
                    -- Line: 82
                    -- upvalues: u5 (upval), isFocusRequestFresh (upval), u11 (val), focused (ref), u30 (upval)
                    -- upvalues: a2 (upval), u2 (upval)
                    local v1 = if u5 == nil then nil else u5.focusedGuiObject:getValue()
                    local v2 = isFocusRequestFresh(u11, os.clock(), 5)

                    if v2 then
                        v2 = true

                        if v1 ~= nil then
                            v2 = v1 == focused
                        end
                    end

                    local v3 = if not v2 then nil else u30()

                    if v2 and v3 == nil then
                        return false
                    end

                    if v3 ~= nil then
                        a2(v3)
                    end

                    u2.clearConversationListFocusRequest()

                    return true
                end

                if not tryConsume() then
                    u4 = RunService.Heartbeat:Connect(function() -- Line: 97; upvalues: tryConsume (val), u4 (upval)
                        if tryConsume() and u4 ~= nil then
                            u4:Disconnect()

                            u4 = nil
                        end
                    end)
                end
            end)

            return function() -- Line: 104; upvalues: u9 (val), u4 (ref)
                u9()

                if u4 ~= nil then
                    u4:Disconnect()

                    u4 = nil
                end
            end
        end,
        v1
    )

    v1 = {u30}

    return u9,
        (React.useCallback(
            function() -- Line: 110; upvalues: u9 (val), u17 (val), u30 (val)
                local current = u9.current

                if current == nil then
                    return {}
                end

                local current_2 = u17.current
                local v1 = (if current_2 == nil then nil else current.findRow(current_2)) or u30()

                if v1 ~= nil then
                    return {v1}
                end

                return {}
            end,
            v1
        ))
end