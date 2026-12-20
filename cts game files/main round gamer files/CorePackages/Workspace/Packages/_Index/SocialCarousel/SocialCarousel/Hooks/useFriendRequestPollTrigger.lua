-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Hooks.useFriendRequestPollTrigger
-- Decompile time: 2.64 ms

local Parent = (script:FindFirstAncestor("SocialCarousel")).Parent
local React = require(Parent.React)
local u18 = math.max(game:DefineFastInt("SocialCarouselFriendRequestPresencePollInterval", 60), 1)

return function(a1, a2, a3, a4)
    -- Line: 23
    -- upvalues: React (val), u18 (val)
    -- types: a1: function, a2: function, a3: table?, a4: table?
    local u7 = React.useRef(nil)
    local v1 = {a2}
    local u13 = React.useCallback(
        function() -- Line: 31; upvalues: u7 (val), a2 (val)
            u7.current = os.clock()
            a2()
        end,
        v1
    )
    local v2 = {a1, u13}
    local u20 = React.useCallback(
        function() -- Line: 37; upvalues: a1 (val), u7 (val), u18 (upval), u13 (val)
            if not a1() then
                return
            end

            local current = u7.current

            if current and os.clock() - current < u18 then
                return
            end

            u13()
        end,
        v2
    )
    local v3 = {u20}

    React.useEffect(
        function() -- Line: 50; upvalues: u20 (val), u7 (val), u18 (upval)
            local schedulePoll
            u20()

            local u2 = nil

            function schedulePoll()
                -- Line: 54
                -- upvalues: u7 (upval), u18 (upval), u2 (ref), u20 (upval), schedulePoll (val)
                local current = u7.current
                local v1 = if not current then 0 else u18 - (os.clock() - current)
                u2 = task.delay(
                    if not (v1 > 0) then u18 else v1,
                    function() -- Line: 59; upvalues: u20 (upval), schedulePoll (upval)
                        u20()
                        schedulePoll()
                    end
                )
            end

            schedulePoll()

            return function() -- Line: 66; upvalues: u2 (ref)
                task.cancel(u2)
            end
        end,
        v3
    )

    v3 = {a1, u13, u20, a3, a4}
    React.useEffect(
        function() -- Line: 73; upvalues: a1 (val), u13 (val), a3 (val), a4 (val), u20 (val)
            local u7 = if not a3 then
                nil
            else
                a3:connect(function() -- Line: 74; upvalues: a1 (upval), u13 (upval)
                    if a1() then
                        u13()
                    end
                end)
            local u14 = if not a4 then nil else a4:connect(u20)

            return function() -- Line: 85; upvalues: u7 (val), u14 (val)
                if u7 then
                    u7:disconnect()
                end

                if u14 then
                    u14:disconnect()
                end
            end
        end,
        v3
    )
end