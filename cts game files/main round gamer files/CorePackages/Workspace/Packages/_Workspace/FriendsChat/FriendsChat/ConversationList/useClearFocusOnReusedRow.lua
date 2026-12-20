-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.ConversationList.useClearFocusOnReusedRow
-- Decompile time: 3.31 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local FocusNavigationContext = (require(Parent.ReactFocusNavigation)).FocusNavigationContext

local function noop() -- Line: 23
end

return function(a1, a2)
    -- Line: 25
    -- upvalues: React (val), FocusNavigationContext (val), noop (val)
    -- types: a1: table, a2: table
    local u5 = React.useContext(FocusNavigationContext)
    local v1 = {u5, a1, a2}

    React.useEffect(
        function() -- Line: 31; upvalues: u5 (val), noop (upval), a1 (val), a2 (val)
            if u5 == nil then
                return nil
            end

            local u2 = u5
            local u3 = noop

            local function onFocusChanged(a1_2)
                -- Line: 38
                -- upvalues: u3 (ref), noop (upval), a1 (upval), a2 (upval), u2 (val)
                -- types: a1_2: userdata?
                if a1_2 == nil then
                    return
                end

                u3()

                u3 = noop
                local current = a1.current
                local u9 = if current == nil then nil else current.getConversationId(a1_2)

                if current ~= nil and u9 ~= nil then
                    a2.current = nil
                    u3 = current.onRowReused(
                        a1_2,
                        function()
                            -- Line: 52
                            -- upvalues: u3 (upval), noop (upval), u2 (upval), a1_2 (val), a2 (upval), u9 (val)
                            u3()

                            u3 = noop
                            local v1 = u2.focusedGuiObject:getValue()

                            if v1 ~= a1_2 and v1 ~= nil then
                                return
                            end

                            a2.current = u9

                            if v1 == a1_2 then
                                u2:focusGuiObject(nil, false)
                            end
                        end
                    )
                end
            end

            local u9 = u2.focusedGuiObject:subscribe(onFocusChanged)

            onFocusChanged(u2.focusedGuiObject:getValue())

            return function() -- Line: 68; upvalues: u9 (val), u3 (ref)
                u9:unsubscribe()
                u3()
            end
        end,
        v1
    )
end