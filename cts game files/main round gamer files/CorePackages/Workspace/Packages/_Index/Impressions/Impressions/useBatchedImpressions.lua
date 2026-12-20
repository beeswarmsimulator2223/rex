-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Impressions.Impressions.useBatchedImpressions
-- Decompile time: 3.10 ms

local Parent = (script:FindFirstAncestor("Impressions")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 17; upvalues: React (val); types: a1: table
    local u4 = React.useRef({})
    local u8 = React.useRef(nil)
    local u12 = React.useRef({})
    local u16 = React.useRef({})
    local u20 = React.useRef(0)
    local u24 = React.useRef(a1.onFlush)
    u24.current = a1.onFlush
    local u30 = React.useCallback(
        function() -- Line: 26; upvalues: u4 (val), u24 (val), u16 (val), u12 (val), u20 (val)
            if #u4.current == 0 then
                return
            end

            local current = u24.current

            if not current then
                u4.current = {}
                u16.current = {}

                return
            end

            local v1 = {}

            for i, j in u4.current do
                u12.current[j.key] = true
                table.insert(v1, j.item)
            end

            if #v1 > 0 then
                u20.current = u20.current + 1
                current(v1, u20.current)
            end

            u4.current = {}
            u16.current = {}
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v1 = {a1.batchTimeMs, a1.mapItem, u30}
    local u38 = useCallback_2(
        function(a1_2, a2, a3)
            -- Line: 53
            -- upvalues: u12 (val), u16 (val), a1 (val), u4 (val), u8 (val), u30 (val)
            -- types: a1_2: string, a2: number, a3: userdata?
            if a1_2 and a2 and not u12.current[a1_2] and not u16.current[a1_2] then
                local v1 = a1.mapItem(a1_2, a2, a3)

                if not v1 then
                    return
                end

                u16.current[a1_2] = true
                table.insert(
                    u4.current,
                    {key = a1_2, item = v1}
                )

                if u8.current then
                    pcall(task.cancel, u8.current)
                end

                u8.current = task.delay(a1.batchTimeMs * 0.001, u30)
            end
        end,
        v1
    )
    local v2 = {u30}

    React.useEffect(
        function() -- Line: 75; upvalues: u8 (val), u30 (val)
            return function() -- Line: 76; upvalues: u8 (upval), u30 (upval)
                if u8.current then
                    pcall(task.cancel, u8.current)
                end

                u8.current = nil
                u30()
            end
        end,
        v2
    )

    return React.useMemo(
        function() -- Line: 85; upvalues: u38 (val)
            return {addImpression = u38}
        end,
        {u38}
    )
end