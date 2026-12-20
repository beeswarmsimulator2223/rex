-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Stores.GetKeepOutAreasStore.createKeepOutAreasStore
-- Decompile time: 6.58 ms

local Parent_3 = script.Parent.Parent.Parent
local GuiService = game:GetService("GuiService")
local Parent_4 = Parent_3.Parent
local Signals = require(Parent_4.Signals)
local Cryo = require(Parent_4.Cryo)
local Display = require(Parent_4.Display)
local createSignal = Signals.createSignal
local createEffect = Signals.createEffect

return function()
    -- Line: 41
    -- upvalues: createSignal (val), Cryo (val), GuiService (val), Display (val), createEffect (val)
    local u5, u6 = createSignal(
        {},
        Cryo.Dictionary.equals
    )

    local function u7(a1, a2, a3) -- Line: 44; types: a1: userdata, a2: userdata, a3: table
        local v1
        local v2 = {}
        local X = a1.X
        local Y = a1.Y
        local X_2 = a2.X
        local v3 = a2.Y - Y
        local X_4 = X
        local X_5 = 0

        for i, v in ipairs(a3) do
            v1 = X_4 + X_5
            table.insert(
                v2,
                {
                    Position = {X = v1, Y = Y},
                    Size = {X = v.position.X - v1, Y = v3},
                }
            )

            X_4 = v.position.X
            X_5 = v.size.X
        end

        local v4 = X_4 + X_5
        table.insert(
            v2,
            {Position = {X = v4, Y = Y}, Size = {X = X_2 - v4, Y = v3}}
        )

        return v2
    end

    local function u8(a1) -- Line: 96; upvalues: GuiService (upval), Display (upval), u7 (val); types: a1: table
        local v1 = {}

        for k, v in pairs(a1) do
            table.insert(
                v1,
                {id = v.id, size = v.size, position = v.position}
            )
        end

        table.sort(
            v1,
            function(a1, a2) -- Line: 111
                local v1 = false

                if a1.position.X < a2.position.X then
                    v1 = a1.position.X + a1.size.X
                        < a2.size.X + a2.position.X
                end

                return v1
            end
        )

        local GuiInset = GuiService:GetGuiInset()
        local v2 = Display.GetDisplayStore(false).getViewportSize(false)
        local v3 = nil

        for i, i2 in ipairs((u7(Vector2.new(0, 0), Vector2.new(v2.X, GuiInset.Y), v1))) do
            if not v3 or v3.Width < i2.Size.X then
                v3 = Rect.new(i2.Position.X, i2.Position.Y, i2.Position.X + i2.Size.X, i2.Position.Y + i2.Size.Y)
            end
        end

        return v3
    end

    local u13 = createEffect(function(a1)
        -- Line: 157
        -- upvalues: Display (upval), u8 (val), u5 (val), GuiService (upval)
        Display.GetDisplayStore(a1).getViewportSize(a1)

        local v1 = u8(u5(a1))

        if v1 then
            GuiService:SetTopbarInset(v1)
        end
    end)

    return {
        getKeepOutAreas = u5,
        setKeepOutArea = function(a1, a2, a3)
            -- Line: 140
            -- upvalues: u6 (val), Cryo (upval), u5 (val)
            -- types: a1: string, a2: userdata, a3: userdata
            u6(
                Cryo.Dictionary.join(
                    u5(false),
                    {[a1] = {id = a1, position = a2, size = a3}}
                )
            )
        end,
        removeKeepOutArea = function(a1) -- Line: 151; upvalues: u5 (val), u6 (val); types: a1: string
            local v1 = u5(false)
            v1[a1] = nil

            u6(v1)
        end,
        cleanup = function() -- Line: 165; upvalues: u13 (val)
            u13()
        end,
    }
end