-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.Tooltips.TooltipProvider
-- Decompile time: 3.98 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local TooltipContext = require(script.Parent.TooltipContext)

function TooltipProvider(a1) -- Line: 29; upvalues: React (val), TooltipContext (val)
    local u4, u5 = React.useState(nil)
    local u9 = React.useRef(nil)
    local u13 = React.useRef(nil)
    local u17 = React.useRef(nil)
    local u21 = React.useRef({})
    local u26 = React.useCallback(
        function(a1) -- Line: 40; upvalues: u5 (val), u9 (val), u13 (val); types: a1: table?
            u5(a1)

            u9.current = a1

            if u9.current and u13.current and u9.current.id == u13.current.id then
                u13.current = nil
            end
        end,
        {}
    )
    local v1 = {u4}
    local u32 = React.useCallback(
        function(a1) -- Line: 52; upvalues: u9 (val), u26 (val), u13 (val), u21 (val); types: a1: string
            if u9 and u9.current and u9.current.id == a1 then
                u26(nil)
            end

            if u13 and u13.current and u13.current.id == a1 then
                u13.current = nil
            end

            local v1 = nil

            for k, v in pairs(u21.current) do
                if v.id == a1 then
                    v1 = v
                    break
                end
            end

            if v1 and v1.priority and u21.current[v1.priority] then
                u21.current[v1.priority] = nil
            end
        end,
        v1
    )
    local v2 = {u4}
    u17.current = React.useCallback(
        function() -- Line: 73; upvalues: u9 (val), u13 (val), u21 (val), u26 (val), u32 (val), u17 (val)
            if not u9.current and not u13.current then
                local v1 = {}

                for k, v in pairs(u21.current) do
                    table.insert(v1, v)
                end

                table.sort(
                    v1,
                    function(a1, a2) -- Line: 85; types: a1: table, a2: table
                        return a2.priority < a1.priority
                    end
                )

                local u24 = v1[1]

                if not u24 then
                    return
                end

                u13.current = u24
                task.delay(
                    u24.showDelay / 1000,
                    function() -- Line: 96; upvalues: u26 (upval), u24 (val), u32 (upval), u17 (upval)
                        u26(u24)

                        task.delay(
                            u24.dismissDelay / 1000,
                            function() -- Line: 99; upvalues: u32 (upval), u24 (upval), u17 (upval)
                                u32(u24.id)

                                if u17.current then
                                    u17.current()
                                end
                            end
                        )
                    end
                )
            end
        end,
        v2
    )

    local function v3() -- Line: 108; upvalues: u17 (val)
        if u17.current then
            u17.current()
        end
    end

    return React.createElement(
        TooltipContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 114; upvalues: u21 (val), u17 (val), u32 (val), u4 (val)
                    return {
                        registerTooltip = function(a1, a2, a3, a4)
                            -- Line: 116
                            -- upvalues: u21 (upval), u17 (upval)
                            -- types: a1: string, a2: number, a3: number, a4: number
                            if not u21.current[a2] then
                                table.insert(
                                    u21.current,
                                    a2,
                                    {id = a1, priority = a2, showDelay = a3, dismissDelay = a4}
                                )

                                if u17.current then
                                    u17.current()
                                end
                            end
                        end,
                        unregisterTooltip = function(a1) -- Line: 127; upvalues: u32 (upval), u17 (upval); types: a1: string
                            u32(a1)

                            if u17.current then
                                u17.current()
                            end
                        end,
                        dismissTooltip = function(a1, a2)
                            -- Line: 131
                            -- upvalues: u32 (upval), u17 (upval)
                            -- types: a1: string, a2: string?
                            u32(a1)

                            if u17.current then
                                u17.current()
                            end
                        end,
                        isCurrentTooltip = function(a1) -- Line: 135; upvalues: u4 (upval); types: a1: string
                            return u4 and u4.id == a1
                        end,
                    }
                end,
                {u4}
            ),
        },
        a1.children
    )
end

return TooltipProvider