-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsPlayerFeedback.CoreScriptsPlayerFeedback.Hooks.useGalleryCaptures
-- Decompile time: 8.24 ms

local CoreScriptsPlayerFeedback = script:FindFirstAncestor("CoreScriptsPlayerFeedback")
local Parent = CoreScriptsPlayerFeedback.Parent
local React = require(Parent.React)

require(CoreScriptsPlayerFeedback.CaptureTypes)

local fetchGalleryCaptures = require(CoreScriptsPlayerFeedback.Utils.fetchGalleryCaptures)

return function() -- Line: 28; upvalues: React (val), fetchGalleryCaptures (val)
    local v1, u4 = React.useState({})
    local u8, u9 = React.useState(false)
    local u13 = React.useRef(false)
    local u17 = React.useRef(nil)
    local u21 = React.useRef({})
    local v2, u26 = React.useState(true)
    local u31 = React.useCallback(
        function() -- Line: 36; upvalues: u21 (val), u4 (val)
            local current = u21.current

            if #current == 0 then
                return
            end

            local u3 = {}

            for i = 1, (math.min(30, #current)) do
                table.insert(u3, current[i])
            end

            local v1 = {}
            local v2 = #current

            for j = 31, v2 do
                table.insert(v1, current[j])
            end

            u21.current = v1
            u4(function(a1) -- Line: 50; upvalues: u3 (val)
                local v1 = table.clone(a1)

                for i, j in u3 do
                    table.insert(v1, j)
                end

                return v1
            end)
        end,
        {}
    )
    local v3 = {u31}
    local u37 = React.useCallback(
        function() -- Line: 59; upvalues: u17 (val), u26 (val), u9 (val), u21 (val), u31 (val)
            local current = u17.current

            if current ~= nil and not current.IsFinished then
                u9(true)

                task.spawn(function()
                    -- Line: 67
                    -- upvalues: u21 (upval), current (val), u9 (upval), u26 (upval), u31 (upval)
                    local v1, v2, v3
                    local GameId = game.GameId

                    while #u21.current == 0 do
                        if not pcall(function() -- Line: 71; upvalues: current (upval)
                            current:AdvanceToNextPageAsync()
                        end) then
                            u9(false)
                            u26(false)

                            return
                        end

                        v1 = current:GetCurrentPage()
                        v2 = nil
                        v3 = nil

                        for i, j in v1, v2, v3 do
                            if GameId == 0 or j.SourceUniverseId == GameId then
                                table.insert(u21.current, j)
                            end
                        end

                        if current.IsFinished then
                            break
                        end
                    end

                    u31()

                    local v4 = u26
                    local v5 = true

                    if not (#u21.current > 0) then
                        v5 = not current.IsFinished
                    end

                    v4(v5)
                    u9(false)
                end)

                return
            end

            u26(false)
            u9(false)
        end,
        v3
    )
    local v4 = {u8, u31}
    local v5 = {u8, u31, u37}

    return {
        captures = v1,
        isLoading = u8,
        hasMore = v2,
        load = React.useCallback(
            function()
                -- Line: 95
                -- upvalues: u13 (val), u8 (val), u9 (val), fetchGalleryCaptures (upval), u26 (val), u17 (val)
                -- upvalues: u21 (val), u31 (val)
                if not u13.current and not u8 then
                    u13.current = true
                    u9(true)

                    task.spawn(function()
                        -- Line: 101
                        -- upvalues: fetchGalleryCaptures (upval), u9 (upval), u26 (upval), u17 (upval), u21 (upval)
                        -- upvalues: u31 (upval)
                        local v1, v2, v3
                        local u59 = fetchGalleryCaptures()

                        if u59 == nil then
                            u9(false)
                            u26(false)

                            return
                        end

                        u17.current = u59
                        local GameId = game.GameId

                        repeat
                            v1 = u59:GetCurrentPage()
                            v2 = nil
                            v3 = nil

                            for i, j in v1, v2, v3 do
                                if GameId == 0 or j.SourceUniverseId == GameId then
                                    table.insert(u21.current, j)
                                end
                            end
                        until #u21.current >= 30
                            or u59.IsFinished
                            or not pcall(function() -- Line: 121; upvalues: u59 (val)
                                u59:AdvanceToNextPageAsync()
                            end)

                        u31()

                        local v4 = u26
                        v1 = true

                        if not (#u21.current > 0) then
                            v1 = not u59.IsFinished
                        end

                        v4(v1)
                        u9(false)
                    end)
                end
            end,
            v4
        ),
        loadMore = React.useCallback(
            function() -- Line: 134; upvalues: u8 (val), u21 (val), u31 (val), u17 (val), u26 (val), u37 (val)
                if u8 then
                    return
                end

                if not (#u21.current > 0) then
                    u37()
                    return
                end

                u31()

                local current = u17.current
                local v1 = true

                if not (#u21.current > 0) then
                    v1 = false

                    if current ~= nil then
                        v1 = not current.IsFinished
                    end
                end

                u26(v1)
            end,
            v5
        ),
    }
end