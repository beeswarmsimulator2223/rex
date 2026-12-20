-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.useIsHoveredTile
-- Decompile time: 3.62 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local React = require(Parent.React)

require(Parent.AppCommonLib)

local HoverTileCoordinator = require(GameTile.HoverTileCoordinator)

return function(a1, a2, a3, a4)
    -- Line: 11
    -- upvalues: HoverTileCoordinator (val), React (val)
    -- types: a1: table, a2: string, a3: boolean
    local default = a4

    if not default then
        default = HoverTileCoordinator.default
    end

    local v1, u11 = React.useState(false)
    local v2 = {a3, a2, default}

    React.useEffect(
        function() -- Line: 25; upvalues: a3 (val), a2 (val), u11 (val), default (val)
            if not a3 then
                return
            end

            local function checkAndUpdateState(a1)
                -- Line: 31
                -- upvalues: a2 (upval), u11 (upval)
                -- types: a1: string?
                local v1 = false

                if a1 ~= nil then
                    v1 = a1 == a2
                end

                u11(v1)
            end

            local hoveredKey = default.hoveredKey
            local v1 = false

            if hoveredKey ~= nil then
                v1 = hoveredKey == a2
            end

            u11(v1)

            local u17 = default.changed:connect(function(a1) -- Line: 38; upvalues: a2 (upval), u11 (upval)
                local v1 = false

                if a1 ~= nil then
                    v1 = a1 == a2
                end

                u11(v1)
            end)

            return function() -- Line: 42; upvalues: u17 (ref)
                if u17 ~= nil then
                    u17:disconnect()

                    u17 = nil
                end
            end
        end,
        v2
    )

    v2 = {a2, a1, a3, default}
    React.useEffect(
        function() -- Line: 50; upvalues: a3 (val), a1 (val), default (val), a2 (val)
            if not a3 then
                return
            end

            local u1 = {}

            if a1.current ~= nil then
                table.insert(
                    u1,
                    (a1.current.MouseLeave:Connect(function() -- Line: 59; upvalues: default (upval), a2 (upval)
                        default:cancelHover(a2)
                    end))
                )

                table.insert(
                    u1,
                    (a1.current.MouseEnter:Connect(function() -- Line: 65; upvalues: default (upval), a2 (upval)
                        default:requestHover(a2)
                    end))
                )
            end

            return function() -- Line: 70; upvalues: u1 (val)
                for i, j in u1 do
                    j:Disconnect()
                end
            end
        end,
        v2
    )

    v2 = {a2, default}
    React.useEffect(
        function() -- Line: 78; upvalues: a2 (val), default (val)
            return function() -- Line: 79; upvalues: a2 (upval), default (upval)
                if a2 then
                    default:cancelHover(a2)
                end
            end
        end,
        v2
    )

    return a3 and v1
end