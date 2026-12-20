-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.VacantHosts
-- Decompile time: 5.54 ms

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local ReparentableHost = require(ViewRecyclerRoblox.RobloxAdapter.ReparentableHost)
local transparentFrame = require(ViewRecyclerRoblox.RobloxAdapter.transparentFrame)
local v1 = {}
local u17 = setmetatable(
    {},
    {__mode = "k"}
)

function v1.register(a1, a2) -- Line: 39; upvalues: u17 (val); types: a2: table
    u17[a1] = a2
end

function v1.forScope(a1) -- Line: 43; upvalues: u17 (val)
    local v1 = u17[a1]
    assert(v1 ~= nil, "ViewRecycler: the Recycling scope has no place for Vacant Hosts; create it with RobloxAdapter.createRecyclingScope")

    return v1
end

local function scaleOf(a1) -- Line: 54; types: a1: userdata?
    local UIScale
    local v1 = 1
    local Parent = a1

    while Parent ~= nil do
        UIScale = Parent:FindFirstChildOfClass("UIScale")

        if UIScale ~= nil then
            v1 = v1 * UIScale.Scale
        end

        Parent = Parent.Parent
    end

    return v1
end

local function hide(a1) -- Line: 66; upvalues: ReparentableHost (val); types: a1: userdata
    ReparentableHost.clearSelection(a1)

    if a1.Visible then
        a1.Visible = false
    end
end

function v1.new() -- Line: 73; upvalues: transparentFrame (val), scaleOf (val), ReparentableHost (val)
    local ViewRecyclerVacantHosts = transparentFrame("ViewRecyclerVacantHosts")
    ViewRecyclerVacantHosts.Size = UDim2.fromScale(1, 1)
    ViewRecyclerVacantHosts.Visible = false
    local u8 = {}
    local u12 = setmetatable(
        {},
        {__mode = "k"}
    )

    local function frameFor(a1)
        -- Line: 82
        -- upvalues: ViewRecyclerVacantHosts (val), u8 (val), transparentFrame (upval)
        -- types: a1: number
        if (math.abs(a1 - 1)) < 1e-06 then
            return ViewRecyclerVacantHosts
        end

        local v1 = string.format("%.6f", a1)
        local v2 = u8[v1]

        if v2 == nil then
            v2 = transparentFrame("Scaled")
            v2.Size = UDim2.fromScale(1, 1)
            local UIScale = Instance.new("UIScale")
            UIScale.Scale = a1
            UIScale.Parent = v2
            v2.Parent = ViewRecyclerVacantHosts
            u8[v1] = v2
        end

        return v2
    end

    local function hold(a1)
        -- Line: 100
        -- upvalues: ViewRecyclerVacantHosts (val), scaleOf (upval), u12 (val), ReparentableHost (upval), frameFor (val)
        -- types: a1: table
        local v1
        local v2 = ViewRecyclerVacantHosts:FindFirstAncestorWhichIsA("LayerCollector") ~= nil
        local v3 = scaleOf(ViewRecyclerVacantHosts)
        local v4 = table.create(#a1)
        local v5 = table.create(#a1)
        local v6 = nil
        local v7 = nil

        for i, j in a1, v6, v7 do
            u12[j] = nil
            ReparentableHost.clearSelection(j)

            if j.Visible then
                j.Visible = false
            end

            if j:FindFirstAncestorWhichIsA("LayerCollector") == nil then
                v4[i] = false
            elseif v2 then
                v4[i] = j.AbsoluteSize / scaleOf(j)
                v5[i] = scaleOf(j.Parent) / v3
            end
        end

        for k, n in a1 do
            v1 = v4[k]

            if v1 == false then
                n.Position = UDim2.new()
                n.Parent = ViewRecyclerVacantHosts
            elseif v1 ~= nil then
                n.Position = UDim2.new()
                n.Size = UDim2.fromOffset(v1.X, v1.Y)
                n.Parent = frameFor(v5[k])
            end
        end
    end

    return {
        setParent = function(a1) -- Line: 132; upvalues: ViewRecyclerVacantHosts (val)
            if ViewRecyclerVacantHosts.Parent ~= a1 then
                ViewRecyclerVacantHosts.Parent = a1
            end
        end,
        leave = function(a1) -- Line: 137; upvalues: ReparentableHost (upval), u12 (val)
            ReparentableHost.clearSelection(a1)

            if a1.Visible then
                a1.Visible = false
            end

            u12[a1] = true
        end,
        reclaim = function(a1) -- Line: 141; upvalues: u12 (val)
            u12[a1] = nil
        end,
        evacuate = function(a1) -- Line: 144; upvalues: u12 (val), hold (val)
            local Parent
            local v1 = {}

            for i in u12 do
                Parent = i.Parent

                if Parent ~= nil and a1(Parent) then
                    table.insert(v1, i)
                end
            end

            if #v1 > 0 then
                hold(v1)
            end
        end,
        hold = hold,
        destroy = function() -- Line: 157; upvalues: ViewRecyclerVacantHosts (val), u8 (val), u12 (val)
            ViewRecyclerVacantHosts:Destroy()
            table.clear(u8)
            table.clear(u12)
        end,
    }
end

return v1