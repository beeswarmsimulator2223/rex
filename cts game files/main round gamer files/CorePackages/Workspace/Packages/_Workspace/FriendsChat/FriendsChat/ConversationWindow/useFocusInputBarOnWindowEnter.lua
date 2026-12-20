-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationWindow.useFocusInputBarOnWindowEnter
-- Decompile time: 3.66 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local GetFriendsChatNavigationStore = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local FFlagFriendsChatConversationListFocusNav = (require(Parent.SharedFlags)).FFlagFriendsChatConversationListFocusNav

return function(a1, a2)
    -- Line: 19
    -- upvalues: React (val), ReactFocusNavigation (val), FFlagFriendsChatConversationListFocusNav (val)
    -- upvalues: GetFriendsChatNavigationStore (val)
    -- types: a1: table, a2: table
    local u6 = React.useContext(ReactFocusNavigation.FocusNavigationContext)
    local v1 = {u6}

    React.useEffect(
        function()
            -- Line: 24
            -- upvalues: FFlagFriendsChatConversationListFocusNav (upval), u6 (val)
            -- upvalues: GetFriendsChatNavigationStore (upval), a1 (val), a2 (val)
            if FFlagFriendsChatConversationListFocusNav and u6 ~= nil then
                local u4 = GetFriendsChatNavigationStore(false)

                local function isInsideWindow(a1_2)
                    -- Line: 29
                    -- upvalues: a1 (upval), a2 (upval)
                    -- types: a1_2: userdata?
                    local v1

                    if a1_2 == nil then
                        return false
                    end

                    local current = a1.current
                    local current_2 = a2.current

                    if current == nil then
                        v1 = false

                        if current_2 ~= nil then
                            v1 = a1_2:IsDescendantOf(current_2)
                        end
                    else
                        v1 = a1_2:IsDescendantOf(current)

                        if not v1 then
                            v1 = false

                            if current_2 ~= nil then
                                v1 = a1_2:IsDescendantOf(current_2)
                            end
                        end
                    end

                    return v1
                end

                local u10 = u6.focusedGuiObject:getValue()
                local u16 = u6.focusedGuiObject:subscribe(function(a1_2)
                    -- Line: 39
                    -- upvalues: a1 (upval), a2 (upval), u10 (ref), u4 (val)
                    local v1

                    if a1_2 ~= nil then
                        local current = a1.current
                        local current_2 = a2.current

                        if current == nil then
                            v1 = false

                            if current_2 ~= nil then
                                v1 = a1_2:IsDescendantOf(current_2)
                            end
                        else
                            v1 = a1_2:IsDescendantOf(current)

                            if not v1 then
                                v1 = false

                                if current_2 ~= nil then
                                    v1 = a1_2:IsDescendantOf(current_2)
                                end
                            end
                        end
                    else
                        v1 = false
                    end

                    if v1 and u10 ~= nil then
                        local v2 = u10

                        if v2 ~= nil then
                            local current_3 = a1.current
                            local current_4 = a2.current

                            if current_3 == nil then
                                v1 = false

                                if current_4 ~= nil then
                                    v1 = v2:IsDescendantOf(current_4)
                                end
                            else
                                v1 = v2:IsDescendantOf(current_3)

                                if not v1 then
                                    v1 = false

                                    if current_4 ~= nil then
                                        v1 = v2:IsDescendantOf(current_4)
                                    end
                                end
                            end
                        else
                            v1 = false
                        end

                        if not v1 then
                            u4.requestFocusInputBar()
                        end
                    end

                    u10 = a1_2
                end)

                return function() -- Line: 49; upvalues: u16 (val)
                    u16:unsubscribe()
                end
            end
        end,
        v1
    )
end