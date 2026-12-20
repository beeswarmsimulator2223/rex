-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.RoactPaginator.connect
-- Decompile time: 3.17 ms

local RoactPaginator = script:FindFirstAncestor("RoactPaginator")
local fetchInitSymbol = require(RoactPaginator.fetchInitSymbol)
local fetchWithCursorSymbol = require(RoactPaginator.fetchWithCursorSymbol)
local loadNextSymbol = require(RoactPaginator.loadNextSymbol)
local loadPreviousSymbol = require(RoactPaginator.loadPreviousSymbol)
local Logger = require(RoactPaginator.Logger)
local dependencies = require(RoactPaginator.Parent.dependencies)
local Roact = dependencies.Roact
local Cryo = dependencies.Cryo
local GenericPagination = dependencies.GenericPagination

local function formatMessage(a1, a2) -- Line: 16
    return (table.concat(a1, "\n")):format(
        (unpack(
            a2 or {}
        ))
    )
end

return function(a1)
    -- Line: 20
    -- upvalues: Roact (val), GenericPagination (val), fetchInitSymbol (val), fetchWithCursorSymbol (val), Cryo (val)
    -- upvalues: loadNextSymbol (val), Logger (val), loadPreviousSymbol (val)
    assert(a1 and type(a1) == "function", "RoactPaginator.connect: parameters expected to be a function")

    local u12 = debug.traceback()

    return function(a1_2)
        -- Line: 24
        -- upvalues: u12 (val), Roact (upval), a1 (val), GenericPagination (upval), fetchInitSymbol (upval)
        -- upvalues: fetchWithCursorSymbol (upval), Cryo (upval), loadNextSymbol (upval), Logger (upval)
        -- upvalues: loadPreviousSymbol (upval)
        if a1_2 == nil then
            error(
                (table.concat(
                    {
                        "connect returns a function that must be passed a component.",
                        "Check the connection at:",
                        "%s",
                    },
                    "\n"
                )):format(
                    (unpack(
                        {u12} or {}
                    ))
                ),
                2
            )
        end

        local v1 = ("PaginatorConnection(%s)"):format((tostring(a1_2)))
        local v2 = Roact.Component:extend(v1)

        function v2.init(a1_2)
            -- Line: 41
            -- upvalues: a1 (upval), GenericPagination (upval), fetchInitSymbol (upval), fetchWithCursorSymbol (upval)
            local v1 = a1()
            assert(v1, "RoactPaginator.connect: Expected parameters to return an object")

            a1_2.paginator = GenericPagination.new({
                pageSize = v1.pageSize,
                fetchInit = a1_2.props[fetchInitSymbol],
                fetchWithCursor = a1_2.props[fetchWithCursorSymbol],
            })
        end

        function v2.render(a1)
            -- Line: 52
            -- upvalues: Cryo (upval), loadNextSymbol (upval), Logger (upval), loadPreviousSymbol (upval), Roact (upval)
            -- upvalues: a1_2 (val)
            local join = Cryo.Dictionary.join
            local props = a1.props
            local v1 = {}
            local v2 = loadNextSymbol

            v1[v2] = function() -- Line: 54; upvalues: a1 (val), Logger (upval)
                if a1.paginator:isFetching() then
                    return
                end

                ;(a1.paginator:getNext()):catch(function(a1) -- Line: 59; upvalues: Logger (upval)
                    Logger:error("Could not getNext. Got error: {}", a1)
                end)
            end

            v2 = loadPreviousSymbol

            v1[v2] = function() -- Line: 63; upvalues: a1 (val), Logger (upval)
                if a1.paginator:isFetching() then
                    return
                end

                ;(a1.paginator:getPrevious()):catch(function(a1) -- Line: 68; upvalues: Logger (upval)
                    Logger:error("Could not getPrevious. Got error: {}", a1)
                end)
            end

            return Roact.createElement(a1_2, (join(props, v1)))
        end

        return v2
    end
end