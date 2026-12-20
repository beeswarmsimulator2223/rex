-- Script path: game:GetService("ReplicatedStorage").PlaneCockpit.uitheme
-- Decompile time: 2.55 ms

local v1
local house = (game:GetService("ReplicatedStorage"):WaitForChild("PlaneCockpitGui")):WaitForChild("house")
local u13 = {house = house}

function u13.token(a1) -- Line: 9; upvalues: house (val)
    local Attribute = house:GetAttribute(a1)
    local v1 = ("gui.house has no token %*"):format(a1)

    assert(Attribute ~= nil, v1)

    return Attribute
end

local token = u13.token

for i, v in ipairs({
    "quests",
    "cargo",
    "passengers",
    "vehicles",
    "fuel",
    "cash",
    "danger",
    "success",
    "info",
    "fire",
    "weather",
    "career",
    "settings",
}) do
    v1 = {
        bar = token(v .. "_bar"),
        glow = token(v .. "_glow"),
        text = token(v .. "_text"),
    }
    u13[v] = v1
end

u13.gold = token("gold")
u13.white = token("white")
u13.grey = token("grey")
u13.dim = token("dim")
u13.panel = token("panel")
u13.back = token("back")

function u13.get(a1) -- Line: 30; upvalues: u13 (val)
    if a1 ~= "passenger" and a1 ~= "pax" and a1 ~= "rescue" then
        if a1 == "bad" then
            return u13.danger
        end

        if a1 == "good" then
            return u13.success
        end

        return u13[a1] or u13.info
    end

    return u13.passengers
end

function u13.outline(a1) -- Line: 41
    return a1:Lerp(Color3.new(0, 0, 0), 0.6)
end

return u13