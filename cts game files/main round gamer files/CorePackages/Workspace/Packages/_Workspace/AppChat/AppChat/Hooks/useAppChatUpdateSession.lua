-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useAppChatUpdateSession
-- Decompile time: 2.51 ms

local SessionService = game:GetService("SessionService")
local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local useEffect = React.useEffect
local useRef = React.useRef
local ChatSessionRefCount = require(script.Parent.ChatSessionRefCount)

return function(a1, a2)
    -- Line: 12
    -- upvalues: SessionService (val), useRef (val), ChatSessionRefCount (val), useEffect (val)
    -- types: a1: boolean?, a2: userdata?
    local v1 = if a1 ~= nil then a1 else true
    local u6 = a2

    if not u6 then
        u6 = SessionService
    end

    local u9 = useRef(false)

    if not v1 then
        if u9.current then
            ChatSessionRefCount.release(u6)

            u9.current = false
        end
    elseif not u9.current then
        ChatSessionRefCount.acquire(u6)

        u9.current = true
    end

    useEffect(
        function() -- Line: 29; upvalues: u9 (val), ChatSessionRefCount (upval), u6 (val)
            return function() -- Line: 30; upvalues: u9 (upval), ChatSessionRefCount (upval), u6 (upval)
                if u9.current then
                    ChatSessionRefCount.release(u6)

                    u9.current = false
                end
            end
        end,
        {}
    )
end