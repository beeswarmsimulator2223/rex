-- Script path: game:GetService("ReplicatedStorage").SearchModule
-- Decompile time: 13.83 ms

local ModuleFilter = require((game:GetService("ReplicatedStorage")):WaitForChild("ModuleFilter"))
local v1 = {}

local function normalizeText(a1) -- Line: 5
    local v1 = string.lower(a1)

    for k, v in pairs({
        i = "1",
        ii = "2",
        iii = "3",
        iv = "4",
        v = "5",
        vi = "6",
        vii = "7",
        viii = "8",
        ix = "9",
        x = "10",
        xi = "11",
        xii = "12",
        xiii = "13",
        xiv = "14",
        xv = "15",
    }) do
        v1 = v1:gsub("%f[%a]" .. k .. "%f[%A]", v)
    end

    return (v1:gsub(
        "[%W_]",
        function(a1) -- Line: 17
            return not (a1 ~= "#") and a1 or ""
        end
    ))
end

local function aliasTexts(a1) -- Line: 23; upvalues: normalizeText (val)
    local Attribute = a1:GetAttribute("SearchAlias") or a1:GetAttribute("SecondaryAlias")

    if Attribute == nil then
        return nil
    end

    local v1 = {}

    for i, v in ipairs(tostring(Attribute):split("#")) do
        if v ~= "" then
            v1[#v1 + 1] = (normalizeText(v))
        end
    end

    return #v1 > 0 and v1 or nil
end

local function allowedEdits(a1) -- Line: 38
    if a1 <= 3 then
        return 0
    end

    if a1 <= 6 then
        return 1
    end

    return 2
end

local function fuzzyContains(a1, a2, a3) -- Line: 48
    if #a2 == 0 then
        return true
    end

    if a3 ~= 0 and not a1:find(a2, 1, true) then
        local v1, v2, v3, v4, v5
        local v6 = #a2
        local v7 = #a1
        local v8 = table.create(v7 + 1)
        local v9 = table.create(v7 + 1)
        local v10 = v7 + 1

        for i = 1, v10 do
            v8[i] = 0
        end

        for j = 1, v6 do
            v9[1] = j
            v1 = j
            v2 = a2:byte(j)

            for k = 1, v7 do
                v4 = if v2 ~= a1:byte(k) then 1 else 0
                v5 = math.min(v8[k] + v4, v8[k + 1] + 1, v9[k] + 1)
                v9[k + 1] = v5

                if v5 < v1 then
                    v1 = v5
                end
            end

            if a3 < v1 then
                return false
            end

            v3 = v9
            v9 = v8
            v8 = v3
        end

        v10 = v7 + 1

        for n = 1, v10 do
            if v8[n] <= a3 then
                return true
            end
        end

        return false
    end

    return a1:find(a2, 1, true) ~= nil
end

local function mountFilter(a1) -- Line: 93; upvalues: ModuleFilter (val)
    local v1 = ModuleFilter.scope(a1)
    local v2 = a1:FindFirstAncestorWhichIsA("ScreenGui")

    if v2 and v2.Name == "Dealership" then
        local Parent = a1

        while Parent.Parent do
            if Parent.Parent:IsA("LayerCollector") then
                break
            end

            Parent = Parent.Parent
        end

        local v3 = {
            zBase = 3001,
            position = UDim2.new(1.03, 0, 0, 0),
            size = UDim2.new(1.15, 0, 1, 0),
        }
        v3.popupHost = not (Parent == a1) and Parent or nil

        v1:mount(v3)

        return v1
    end

    return v1
end

function v1.setupSearch(a1, a2)
    -- Line: 115
    -- upvalues: mountFilter (val), normalizeText (val), fuzzyContains (val), aliasTexts (val)
    local u2 = nil
    local success, err = pcall(function() -- Line: 117; upvalues: u2 (ref), mountFilter (upval), a1 (val)
        u2 = mountFilter(a1)
    end)

    if not success then
        warn("[SearchModule] nation/era filter failed to mount: " .. tostring(err))
    end

    local function refilter()
        -- Line: 124
        -- upvalues: normalizeText (upval), a1 (val), a2 (val), fuzzyContains (upval), aliasTexts (upval), u2 (ref)
        local Frame, Tier, _ipairs, v1, v2, v3
        local v4 = normalizeText(a1.ContentText)
        local v5 = tonumber((v4:match("#(%d+)")))
        local v6 = v4:gsub("#%d+", "")
        local v7 = #v6
        v4 = if not (v7 <= 3) then if not (v7 <= 6) then 2 else 1 else 0
        v7 = {}

        for i, v in ipairs(a2) do
            for i2, i3 in ipairs(v:GetChildren()) do
                if i3:IsA("GuiButton") then
                    v7[#v7 + 1] = i3
                    Frame = i3:FindFirstChild("Frame")
                    Tier = Frame and Frame:FindFirstChild("Tier")
                    v1 = Tier and tonumber((Tier.Text:match("%d+")))
                    v2 = normalizeText(i3:GetAttribute("DisplayName") or i3.Name)
                    v3 = true

                    if v6 ~= "" then
                        v3 = fuzzyContains(v2, v6, v4)
                    end

                    if not v3 then
                        _ipairs = ipairs

                        for i4, j in _ipairs(
                            aliasTexts(i3) or {}
                        ) do
                            if fuzzyContains(j, v6, v4) then
                                v3 = true
                                break
                            end
                        end
                    end

                    if v5 and v1 then
                        v3 = v3 and v1 <= v5
                    end

                    if v3 and u2 and not u2:matchesButton(i3) then
                        v3 = false
                    end

                    i3.Visible = v3
                end
            end
        end

        if u2 then
            u2:setOptionsFromButtons("search", v7)
        end
    end

    local u18 = false

    local function refilterSoon() -- Line: 166; upvalues: u18 (ref), refilter (val)
        if u18 then
            return
        end

        u18 = true
        task.defer(function() -- Line: 171; upvalues: u18 (upval), refilter (upval)
            u18 = false
            refilter()
        end)
    end

    a1.Changed:Connect(function(a1) -- Line: 177; upvalues: refilter (val)
        if a1 == "ContentText" then
            refilter()
        end
    end)

    if u2 then
        u2:onChanged(refilter)
    end

    for i, v in ipairs(a2) do
        v.ChildAdded:Connect(function(a1) -- Line: 187; upvalues: u18 (ref), refilter (val)
            if a1:IsA("GuiButton") then
                if u18 then
                    return
                end

                u18 = true
                task.defer(function() -- Line: 171; upvalues: u18 (upval), refilter (upval)
                    u18 = false
                    refilter()
                end)
            end
        end)
    end

    if not u18 then
        u18 = true
        task.defer(function() -- Line: 171; upvalues: u18 (ref), refilter (val)
            u18 = false
            refilter()
        end)
    end
end

return v1