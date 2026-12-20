-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Service.KeepOutAreasHandler
-- Decompile time: 4.14 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local React = require(CorePackages.Packages.React)
local useSelector = (require(CorePackages.Workspace.Packages.RoactUtils)).Hooks.RoactRodux.useSelector

local function u22(a1, a2, a3) -- Line: 27; types: a1: userdata, a2: userdata, a3: table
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
            {Position = {X = v1, Y = Y}, Size = {X = v.position.X - v1, Y = v3}}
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

local function u23(a1, a2) -- Line: 79; upvalues: GuiService (val), u22 (val); types: a1: userdata, a2: table
    local v1 = {}

    for k, v in pairs(a2) do
        table.insert(
            v1,
            {id = v.id, size = v.size, position = v.position}
        )
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 94
            local v1 = false

            if a1.position.X < a2.position.X then
                v1 = a1.position.X + a1.size.X
                    < a2.size.X + a2.position.X
            end

            return v1
        end
    )

    local GuiInset = GuiService:GetGuiInset()
    local v2 = nil

    for i, i2 in ipairs((u22(Vector2.new(0, 0), Vector2.new(a1.X, GuiInset.Y), v1))) do
        if not v2 or v2.Width < i2.Size.X then
            v2 = Rect.new(i2.Position.X, i2.Position.Y, i2.Position.X + i2.Size.X, i2.Position.Y + i2.Size.Y)
        end
    end

    return v2
end

local function v1(a1, a2) -- Line: 117; upvalues: u23 (val), GuiService (val); types: a1: userdata, a2: table
    local v1 = u23(a1, a2)

    if v1 then
        GuiService:SetTopbarInset(v1)
    end
end

function KeepOutAreasHandler(a1) -- Line: 124; upvalues: useSelector (val), React (val), u23 (val), GuiService (val)
    local u3 = useSelector(function(a1) -- Line: 125
        return a1.displayOptions.screenSize
    end)
    local u6 = useSelector(function(a1) -- Line: 129
        return a1.displayOptions.keepOutAreas
    end)
    local v1 = {u3, u6}

    React.useEffect(
        function() -- Line: 133; upvalues: u3 (val), u6 (val), u23 (upval), GuiService (upval)
            local v1 = u23(u3, u6)

            if v1 then
                GuiService:SetTopbarInset(v1)
            end
        end,
        v1
    )
end

return KeepOutAreasHandler