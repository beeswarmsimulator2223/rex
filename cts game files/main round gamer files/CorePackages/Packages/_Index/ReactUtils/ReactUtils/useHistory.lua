-- Script path: game:GetService("CorePackages").Packages._Index.ReactUtils.ReactUtils.useHistory
-- Decompile time: 5.22 ms

local ChangeHistoryService = game:GetService("ChangeHistoryService")
local ReactUtils = script:FindFirstAncestor("ReactUtils")
local Parent = ReactUtils.Parent
local React = require(Parent.React)
local LUAU_ANALYZE_ERROR = require(ReactUtils.LUAU_ANALYZE_ERROR)

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: React (val), ChangeHistoryService (val), LUAU_ANALYZE_ERROR (val)
    -- types: a2: function, a3: table
    local u6 = React.useRef(a1)
    local u10 = React.useRef({})
    local u14 = React.useRef({})

    React.useEffect(
        function()
            -- Line: 16
            -- upvalues: ChangeHistoryService (upval), u10 (val), u14 (val), LUAU_ANALYZE_ERROR (upval), u6 (val)
            -- upvalues: a2 (val)
            local u5 = ChangeHistoryService.OnUndo:Connect(function(a1)
                -- Line: 17
                -- upvalues: u10 (upval), u14 (upval), LUAU_ANALYZE_ERROR (upval), u6 (upval), a2 (upval)
                local current = u10.current
                local current_2 = u14.current
                local v1 = LUAU_ANALYZE_ERROR

                assert(current ~= nil, v1)

                v1 = LUAU_ANALYZE_ERROR
                assert(current_2 ~= nil, v1)

                if current[a1] and #current[a1] ~= 0 then
                    if not current_2[a1] then
                        current_2[a1] = {}
                    end

                    local v2 = #current[a1]
                    local v3 = current[a1][v2]

                    table.insert(current_2[a1], u6.current)
                    table.remove(current[a1], v2)

                    u6.current = v3
                    a2(v3)

                    u10.current = current
                    u14.current = current_2
                end
            end)
            local u11 = ChangeHistoryService.OnRedo:Connect(function(a1)
                -- Line: 48
                -- upvalues: u10 (upval), u14 (upval), LUAU_ANALYZE_ERROR (upval), u6 (upval), a2 (upval)
                local current = u10.current
                local current_2 = u14.current
                local v1 = LUAU_ANALYZE_ERROR

                assert(current ~= nil, v1)

                v1 = LUAU_ANALYZE_ERROR
                assert(current_2 ~= nil, v1)

                if current_2[a1] and #current_2[a1] ~= 0 then
                    local v2 = #current_2[a1]
                    local v3 = current_2[a1][v2]

                    table.insert(current[a1], u6.current)
                    table.remove(current_2[a1], v2)

                    local v4 = LUAU_ANALYZE_ERROR
                    assert(v3 ~= nil, v4)

                    u6.current = v3
                    a2(v3)

                    u10.current = current
                    u14.current = current_2
                end
            end)

            return function() -- Line: 76; upvalues: u5 (val), u11 (val)
                u5:Disconnect()
                u11:Disconnect()
            end
        end,
        a3
    )

    React.useEffect(
        function() -- Line: 82; upvalues: u10 (val), u14 (val)
            u10.current = {}
            u14.current = {}
        end,
        a3
    )

    return (React.useCallback(
        function(a1, a2)
            -- Line: 87
            -- upvalues: u10 (val), LUAU_ANALYZE_ERROR (upval), u14 (val), ChangeHistoryService (upval), u6 (val)
            -- types: a1: string, a2: userdata
            local current = u10.current
            local v1 = LUAU_ANALYZE_ERROR

            assert(current ~= nil, v1)

            if not current[a1] then
                current[a1] = {}
            end

            u14.current = {}
            ChangeHistoryService:SetWaypoint(a1)

            if typeof(u6.current) ~= "table" then
                table.insert(current[a1], u6.current)
            else
                table.insert(current[a1], (table.clone(u6.current)))
            end

            u6.current = a2
            u10.current = current
        end,
        a3
    ))
end