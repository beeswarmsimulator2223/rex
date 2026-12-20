-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MessageListV2.useDelayedScrollToStart
-- Decompile time: 1.64 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)

require(Parent.ViewRecycler)

local FIntAppChatOsaAutoScrollDelayMs = require(AppChat.Flags.FIntAppChatOsaAutoScrollDelayMs)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: React (val), FIntAppChatOsaAutoScrollDelayMs (val)
    -- types: a1: boolean, a2: boolean, a3: table
    local u6 = React.useRef(false)
    local v1 = {a1, a2}

    React.useEffect(
        function()
            -- Line: 18
            -- upvalues: a2 (val), u6 (val), a1 (val), FIntAppChatOsaAutoScrollDelayMs (upval), a3 (val)
            if a2 then
                u6.current = false
                return nil
            end

            if a1 and not u6.current then
                u6.current = true
                local u9 = nil
                u9 = task.delay(
                    FIntAppChatOsaAutoScrollDelayMs / 1000,
                    function() -- Line: 29; upvalues: u9 (ref), a3 (upval)
                        u9 = nil
                        local current = a3.current

                        if current ~= nil then
                            current.scrollToStart()
                        end
                    end
                )

                return function() -- Line: 36; upvalues: u9 (ref), u6 (upval)
                    if u9 ~= nil then
                        task.cancel(u9)

                        u9 = nil
                        u6.current = false
                    end
                end
            end

            return nil
        end,
        v1
    )
end