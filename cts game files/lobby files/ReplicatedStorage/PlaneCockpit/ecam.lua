-- Script path: game:GetService("ReplicatedStorage").PlaneCockpit.ecam
-- Decompile time: 47.66 ms

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local AircraftFailures = require(ReplicatedStorage:WaitForChild("AircraftFailures"))
local units = require(ReplicatedStorage:WaitForChild("units"))
local hudscale = require((ReplicatedStorage:WaitForChild("PlaneCockpit")):WaitForChild("hudscale"))
local v1 = {}
local v2 = Color3.fromRGB(255, 70, 60)
local u37 = Color3.fromRGB(255, 170, 30)
local v3 = Color3.fromRGB(70, 235, 100)
local u47 = Color3.fromRGB(160, 160, 160)
local u52 = Color3.fromRGB(235, 235, 235)
local u53 = {[3] = v2, [2] = u37, v3}
local u58 = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold)
local u59 = {
    {group = "Engine", title = "ENG %s", split = "num"},
    {group = "Prop", title = "PROP %s", split = "num"},
    {group = "Transmission", title = "MGB", kinds = {heli = true}},
    {group = "Rotors", title = "ROTOR", kinds = {heli = true}},
    {group = "Tail", title = "TAIL ROTOR", kinds = {heli = true}},
    {
        group = "Fuel Tank",
        title = "FUEL",
        split = "num",
        fault = "LEAK %s",
        fail = "LEAK %s",
        fire = "FIRE %s",
    },
    {group = "Cooling System", title = "ENG COOLING"},
    {group = "Wings", title = "%s WING", ctr = "WING", split = "side"},
    {group = "Ailerons", title = "F/CTL %s AIL", ctr = "F/CTL AIL", split = "side"},
    {group = "Elevator", title = "F/CTL %s ELEV", ctr = "F/CTL ELEV", split = "side"},
    {group = "Rudder", title = "F/CTL RUD"},
    {group = "Flap", title = "F/CTL FLAPS"},
    {group = "Spoiler", title = "F/CTL SPLR"},
    {group = "Horizontal Stabiliser", title = "F/CTL STAB"},
    {group = "Vertical Stabiliser", title = "FIN"},
    {group = "Tail", title = "TAIL", kinds = {plane = true}},
    {group = "LandingGear", title = "L/G"},
    {group = "Avionics", title = "AVIONICS"},
    {group = "Battery", title = "ELEC BAT"},
    {group = "Fuselage", title = "FUSELAGE"},
}
local u84 = {warning = 3, warn = 3, caution = 2, info = 1}

local function survey(a1, a2) -- Line: 110; upvalues: AircraftFailures (val), u59 (val)
    local ctr, v1, v2, v3, v4
    local v5, v6 = AircraftFailures.collect(a1)
    local v7 = {vehicle = a1}
    v7.buckets = {}
    v7.index = {}

    for i, v in ipairs(u59) do
        v1 = v5[v.group]

        if v1 and #v1 > 0 then
            if not v.kinds then
                v2 = {}

                for i2, i3 in ipairs(v1) do
                    v3 = v6[i3] or 0

                    if v.split == "num" then
                        v4 = tostring(i2)
                        v7.index[i3] = i2
                    else
                        v4 = if v.split ~= "side" then
                            ""
                        else
                            if not (v3 < -0.5) then if not (v3 > 0.5) then "CTR" else "R" else "L"
                    end

                    if not v2[v4] then
                        v2[v4] = {}
                        table.insert(v2, v4)
                    end

                    table.insert(v2[v4], i3)
                end

                for i4, j in ipairs(v2) do
                    ctr = not (j ~= "CTR") and v.ctr
                        or v.title:find("%%s") and v.title:format(j) or v.title
                    table.insert(
                        v7.buckets,
                        {sys = v, title = ctr, tag = j, parts = v2[j]}
                    )
                end
            elseif v.kinds[a2] then
                v2 = {}

                for i5, k in ipairs(v1) do
                    v3 = v6[k] or 0

                    if v.split == "num" then
                        v4 = tostring(i5)
                        v7.index[k] = i5
                    else
                        v4 = if v.split ~= "side" then
                            ""
                        else
                            if not (v3 < -0.5) then if not (v3 > 0.5) then "CTR" else "R" else "L"
                    end

                    if not v2[v4] then
                        v2[v4] = {}
                        table.insert(v2, v4)
                    end

                    table.insert(v2[v4], k)
                end

                for i6, n in ipairs(v2) do
                    ctr = not (n ~= "CTR") and v.ctr
                        or v.title:find("%%s") and v.title:format(n) or v.title
                    table.insert(
                        v7.buckets,
                        {sys = v, title = ctr, tag = n, parts = v2[n]}
                    )
                end
            end
        end
    end

    return v7
end

local function health(a1, a2) -- Line: 153
    if not a1:GetAttribute("Severed") and a1:IsDescendantOf(a2) then
        local v1 = a1:GetAttribute("Health")
        local Attribute = a1:GetAttribute("TotalHealth")

        if type(v1) ~= "number" then
            return 1
        end

        if type(Attribute) == "number" and not (Attribute <= 0) then
            return (math.clamp(v1 / Attribute, 0, 1))
        end

        if v1 > 0 then
            return 1
        end

        return 0
    end

    return 0
end

local u90 = setmetatable(
    {},
    {__mode = "k"}
)
v1.WARNING = 3
v1.CAUTION = 2
v1.FAULT_AT = 0.75

function v1.checklist(a1, a2) -- Line: 178; upvalues: u90 (val), survey (val), health (val)
    local Attribute, v1, v2, v3, v4, v5, v6
    local v7 = u90[a1]

    if not v7 then
        u90[a1] = (survey(a1, a2))
    end

    local v8 = {}

    for i, v in ipairs(v7.buckets) do
        v6 = 1
        v1 = 0
        v2 = false

        for i2, i3 in ipairs(v.parts) do
            v4 = health(i3, a1)
            Attribute = i3:GetAttribute("carried_health")

            if type(Attribute) == "number" then
                v4 = math.min(v4, Attribute)
            end

            if i3:GetAttribute("Shed") then
                v4 = 0
            end

            v6 = math.min(v6, v4)
            v1 = v1 + (if not (v4 <= 0) then 0 else 1)
            v5 = v2

            if not v5 then
                v5 = true

                if i3:GetAttribute("Burning") ~= true then
                    v5 = i3:GetAttribute("OnFire") == true
                end
            end

            v2 = v5
        end

        v3 = {
            title = v.title,
            health = v6,
            parts = #v.parts,
            lost = v1,
            fire = v2,
        }
        v3.level = if v2 then 3 else if not (v6 <= 0) then if not (v6 < 0.75) then 0 else 2 else 3

        table.insert(v8, v3)
    end

    return v8
end

local function add(a1, a2, a3, a4, a5) -- Line: 228
    local v1 = a5 or a2 .. "|" .. a3

    if a1.keys[v1] then
        return
    end

    a1.keys[v1] = true
    table.insert(
        a1,
        {
            key = v1,
            title = a2,
            word = a3,
            level = a4,
            order = #a1 + 1,
        }
    )
end

local function says(a1, a2) -- Line: 238
    return (a2:gsub("%%s", a1.tag))
end

local function damage(a1, a2, a3) -- Line: 242; upvalues: health (val)
    local title, title_2, title_3, v1, v2, v3, v4, vehicle
    local survey = a1.survey

    if not survey then
        return
    end

    local engines = a2.engines

    if engines then
        local v5

        for i, v in ipairs(engines) do
            v1 = v.part and survey.index[v.part] or i

            if v.fire then
                v2 = "ENG " .. v1
                v5 = v2 .. "|FIRE"

                if not a3.keys[v5] then
                    a3.keys[v5] = true
                    table.insert(
                        a3,
                        {
                            word = "FIRE",
                            level = 3,
                            key = v5,
                            title = v2,
                            order = #a3 + 1,
                        }
                    )
                end
            elseif v.failed then
                v2 = "ENG " .. v1
                v5 = v2 .. "|FAIL"

                if not a3.keys[v5] then
                    a3.keys[v5] = true
                    table.insert(
                        a3,
                        {
                            word = "FAIL",
                            level = 3,
                            key = v5,
                            title = v2,
                            order = #a3 + 1,
                        }
                    )
                end
            end
        end
    end

    for i2, i3 in ipairs(survey.buckets) do
        v1 = 1
        v2 = false

        for i4, j in ipairs(i3.parts) do
            vehicle = survey.vehicle
            v1 = math.min(v1, (health(j, vehicle)))
            v2 = v2 or j:GetAttribute("Burning") == true
        end

        if v2 then
            title = i3.title
            v3 = (i3.sys.fire or "FIRE"):gsub("%%s", i3.tag)
            v4 = title .. "|" .. v3

            if not a3.keys[v4] then
                a3.keys[v4] = true
                table.insert(
                    a3,
                    {
                        level = 3,
                        key = v4,
                        title = title,
                        word = v3,
                        order = #a3 + 1,
                    }
                )
            end
        elseif v1 <= 0 then
            title_2 = i3.title
            v3 = (i3.sys.fail or "FAIL"):gsub("%%s", i3.tag)
            v4 = title_2 .. "|" .. v3

            if not a3.keys[v4] then
                a3.keys[v4] = true
                table.insert(
                    a3,
                    {
                        level = 3,
                        key = v4,
                        title = title_2,
                        word = v3,
                        order = #a3 + 1,
                    }
                )
            end
        elseif v1 < 0.75 then
            title_3 = i3.title
            v3 = (i3.sys.fault or "FAULT"):gsub("%%s", i3.tag)
            v4 = title_3 .. "|" .. v3

            if not a3.keys[v4] then
                a3.keys[v4] = true
                table.insert(
                    a3,
                    {
                        level = 2,
                        key = v4,
                        title = title_3,
                        word = v3,
                        order = #a3 + 1,
                    }
                )
            end
        end
    end
end

local function memos(a1, a2, a3) -- Line: 285; upvalues: u52 (val), units (val)
    local flapsset_2, flapstops, v1, v2, v3, v4, v5, v6, v7
    local al = a1.al

    if a1.law == "NORMAL" then
        v2 = "NORMAL LAW|"

        if not a2.keys[v2] then
            a2.keys[v2] = true
            table.insert(
                a2,
                {
                    title = "NORMAL LAW",
                    word = "",
                    level = 1,
                    key = v2,
                    order = #a2 + 1,
                }
            )
        end
    elseif a1.law then
        v2 = a1.law .. " LAW"
        v3 = "F/CTL" .. "|" .. v2

        if not a2.keys[v3] then
            a2.keys[v3] = true
            table.insert(
                a2,
                {
                    title = "F/CTL",
                    level = 2,
                    key = v3,
                    word = v2,
                    order = #a2 + 1,
                }
            )
        end
    end

    if a1.sticklock then
        v2 = "STICK LOCKED|"

        if not a2.keys[v2] then
            a2.keys[v2] = true
            table.insert(
                a2,
                {
                    title = "STICK LOCKED",
                    word = "",
                    level = 1,
                    key = v2,
                    order = #a2 + 1,
                }
            )
        end

        v2 = a2[#a2]
        v2.hold = true
    end

    if al and al.active and al.thr == "TOGA" then
        v2 = "MAN TOGA|"

        if not a2.keys[v2] then
            a2.keys[v2] = true
            table.insert(
                a2,
                {
                    title = "MAN TOGA",
                    word = "",
                    level = 1,
                    key = v2,
                    order = #a2 + 1,
                }
            )
        end

        v2 = a2[#a2]
        v2.colour = u52
    end

    if al and al.active and al.mode and al.mode ~= "" then
        local armed = not (al.armed == "") and al.armed or nil
        local mode = al.mode
        v3 = mode .. (armed and "  <font color=\"" .. "#3CCDFF" .. "\">" .. armed .. "</font>" or "")
        local phase = al.phase or al.mode
        v4 = "AUTOLAND|" .. phase or "AUTOLAND" .. "|" .. v3

        if not a2.keys[v4] then
            a2.keys[v4] = true
            table.insert(
                a2,
                {
                    title = "AUTOLAND",
                    level = 1,
                    key = v4,
                    word = v3,
                    order = #a2 + 1,
                }
            )
        end
    end

    local v8 = os.clock()
    local alflapsT = a1.alflapsT and v8 - a1.alflapsT < 5
    local autoflapsT = a1.autoflapsT and v8 - a1.autoflapsT < 5

    if alflapsT then
        if a1.flapsset and a1.flapstops then
            flapstops = a1.flapstops
            v5 = 1

            for i, v in ipairs(flapstops) do
                flapsset_2 = a1.flapsset

                if (math.abs(v - flapsset_2))
                    < math.abs(flapstops[v5] - a1.flapsset) then
                    v5 = i
                end
            end

            v6 = if v5 == 1 then "UP" else if v5 ~= #flapstops then tostring(v5 - 1) else "FULL"

            if not alflapsT then
                v7 = "AUTO FLAPS" .. "|" .. v6

                if not a2.keys[v7] then
                    a2.keys[v7] = true
                    table.insert(
                        a2,
                        {
                            title = "AUTO FLAPS",
                            level = 1,
                            key = v7,
                            word = v6,
                            order = #a2 + 1,
                        }
                    )
                end
            else
                v7 = "FLAPS " .. v6
                v1 = "AUTOLAND" .. "|" .. v7

                if not a2.keys[v1] then
                    a2.keys[v1] = true
                    table.insert(
                        a2,
                        {
                            title = "AUTOLAND",
                            level = 1,
                            key = v1,
                            word = v7,
                            order = #a2 + 1,
                        }
                    )
                end
            end
        end
    elseif autoflapsT and a1.flapsset and a1.flapstops then
        flapstops = a1.flapstops
        v5 = 1

        for i2, i3 in ipairs(flapstops) do
            flapsset_2 = a1.flapsset

            if (math.abs(i3 - flapsset_2)) < math.abs(flapstops[v5] - a1.flapsset) then
                v5 = i2
            end
        end

        v6 = if v5 == 1 then "UP" else if v5 ~= #flapstops then tostring(v5 - 1) else "FULL"

        if not alflapsT then
            v7 = "AUTO FLAPS" .. "|" .. v6

            if not a2.keys[v7] then
                a2.keys[v7] = true
                table.insert(
                    a2,
                    {
                        title = "AUTO FLAPS",
                        level = 1,
                        key = v7,
                        word = v6,
                        order = #a2 + 1,
                    }
                )
            end
        else
            v7 = "FLAPS " .. v6
            v1 = "AUTOLAND" .. "|" .. v7

            if not a2.keys[v1] then
                a2.keys[v1] = true
                table.insert(
                    a2,
                    {
                        title = "AUTOLAND",
                        level = 1,
                        key = v1,
                        word = v7,
                        order = #a2 + 1,
                    }
                )
            end
        end
    end

    if a1.algearT then
        v4 = v8 - a1.algearT

        if v4 < 5 then
            v4 = if not a1.geardown then "GEAR UP" else "GEAR DOWN"
            v5 = "AUTOLAND" .. "|" .. v4

            if not a2.keys[v5] then
                a2.keys[v5] = true
                table.insert(
                    a2,
                    {
                        title = "AUTOLAND",
                        level = 1,
                        key = v5,
                        word = v4,
                        order = #a2 + 1,
                    }
                )
            end
        end
    end

    local ils = a1.ils

    if a3 and ils and ils.rwy then
        local loc = ils.loc and not ils.locPegged and (math.abs(ils.loc)) <= 1
        local gs = ils.gs and not ils.gsPegged and (math.abs(ils.gs)) <= 1
        v5 = ils.dist and units.fmt(
            "dist",
            math.max(ils.dist, 0),
            {dp = 1}
        ) or ""
        v4 = v5 .. (if not loc then "" else "  LOC") .. (if not gs then "" else " G/S")
        v5 = "ILS " .. ils.rwy
        v6 = "ILS|" .. ils.rwy .. (if not loc then "" else "|LOC") .. (if not gs then "" else "|GS")
            or v5 .. "|" .. v4

        if a2.keys[v6] then
            return
        end

        a2.keys[v6] = true
        table.insert(
            a2,
            {
                level = 1,
                key = v6,
                title = v5,
                word = v4,
                order = #a2 + 1,
            }
        )
    end
end

local function collect(a1, a2) -- Line: 364; upvalues: damage (val), u84 (val), memos (val)
    local alert, v1, v2, v3, v4, v5, v6, v7
    local v8 = {keys = {}}

    if a2.airborne == true
        and a2.gear ~= nil
        and not a2.geardown
        and a2.radalt
        and a2.radalt < 750 then
        v6 = a2.vs or 0

        if v6 < -250 then
            v6 = "L/G|GEAR NOT DOWN"

            if not v8.keys[v6] then
                v8.keys[v6] = true
                table.insert(
                    v8,
                    {
                        title = "L/G",
                        word = "GEAR NOT DOWN",
                        level = 3,
                        key = v6,
                        order = #v8 + 1,
                    }
                )
            end
        end
    end

    if not v5 and a2.parked then
        v6 = a2.throttle or 0

        if v6 >= 0.7 then
            v6 = "PARK BRK|ON"

            if not v8.keys[v6] then
                v8.keys[v6] = true
                table.insert(
                    v8,
                    {
                        title = "PARK BRK",
                        word = "ON",
                        level = 3,
                        key = v6,
                        order = #v8 + 1,
                    }
                )
            end
        end
    end

    if a2.overheat then
        v6 = "ENG|OVHT"

        if not v8.keys[v6] then
            v8.keys[v6] = true
            table.insert(
                v8,
                {
                    title = "ENG",
                    word = "OVHT",
                    level = 3,
                    key = v6,
                    order = #v8 + 1,
                }
            )
        end
    end

    damage(a1, a2, v8)

    local vehicle = a2.vehicle and a2.vehicle.PrimaryPart
    local _ipairs = ipairs
    local v9 = {
        a2.vehicle and a2.vehicle:GetAttribute("ecam_faults") or false,
        vehicle and vehicle:GetAttribute("ecam_faults_local") or false,
        a2.vehicle and a2.vehicle:GetAttribute("ecam_wear") or false,
    }
    local v10 = a2

    for i, v in _ipairs(v9) do
        if type(v) == "string" then
            for i2, j, k in v:gmatch("([^|;]+)|([^|;]*)|(%d)") do
                v3 = if tonumber(k) ~= 3 then 2 else 3
                v4 = i2 .. "|" .. j

                if not v8.keys[v4] then
                    v8.keys[v4] = true
                    table.insert(
                        v8,
                        {
                            key = v4,
                            title = i2,
                            word = j,
                            level = v3,
                            order = #v8 + 1,
                        }
                    )
                end
            end
        end
    end

    if v10.gearfail then
        v7 = "L/G|FAIL"

        if not v8.keys[v7] then
            v8.keys[v7] = true
            table.insert(
                v8,
                {
                    title = "L/G",
                    word = "FAIL",
                    level = 3,
                    key = v7,
                    order = #v8 + 1,
                }
            )
        end
    end

    if v10.engine == "out" then
        v7 = if not v5 then 2 else 3
        v9 = "ENG|FLAMEOUT"

        if not v8.keys[v9] then
            v8.keys[v9] = true
            table.insert(
                v8,
                {
                    title = "ENG",
                    word = "FLAMEOUT",
                    key = v9,
                    level = v7,
                    order = #v8 + 1,
                }
            )
        end
    end

    local fuel = v10.fuel

    if fuel then
        if fuel <= 0 then
            v7 = if not v5 then 2 else 3
            v9 = "FUEL|EMPTY"

            if not v8.keys[v9] then
                v8.keys[v9] = true
                table.insert(
                    v8,
                    {
                        title = "FUEL",
                        word = "EMPTY",
                        key = v9,
                        level = v7,
                        order = #v8 + 1,
                    }
                )
            end
        elseif fuel < 10 then
            v7 = "LOW FUEL|"

            if not v8.keys[v7] then
                v8.keys[v7] = true
                table.insert(
                    v8,
                    {
                        title = "LOW FUEL",
                        word = "",
                        level = 2,
                        key = v7,
                        order = #v8 + 1,
                    }
                )
            end
        end
    end

    if v10.propos then
        v7 = "PROP|OVSPD"

        if not v8.keys[v7] then
            v8.keys[v7] = true
            table.insert(
                v8,
                {
                    title = "PROP",
                    word = "OVSPD",
                    level = 2,
                    key = v7,
                    order = #v8 + 1,
                }
            )
        end
    end

    if v10.shear then
        v7 = "WINDSHEAR|"

        if not v8.keys[v7] then
            v8.keys[v7] = true
            table.insert(
                v8,
                {
                    title = "WINDSHEAR",
                    word = "",
                    level = 2,
                    key = v7,
                    order = #v8 + 1,
                }
            )
        end
    end

    for i3, n in ipairs({v10.al or false, v10.nav or false}) do
        if n and n.alert then
            if n ~= v10.al or n.alertLevel ~= "info" then
                alert = n.alert
                v1 = u84[n.alertLevel or "caution"] or 2
                v2 = alert .. "|"

                if not v8.keys[v2] then
                    v8.keys[v2] = true
                    table.insert(
                        v8,
                        {
                            word = "",
                            key = v2,
                            title = alert,
                            level = v1,
                            order = #v8 + 1,
                        }
                    )
                end
            end
        end
    end

    memos(v10, v8, v5)

    table.sort(
        v8,
        function(a1, a2) -- Line: 438
            if a1.level ~= a2.level then
                return a2.level < a1.level
            end

            return a1.order < a2.order
        end
    )

    return v8
end

local function label(a1, a2, a3) -- Line: 451; upvalues: u58 (val), u37 (val)
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "line" .. a2
    TextLabel.LayoutOrder = a2
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.AutomaticSize = Enum.AutomaticSize.Y
    TextLabel.Size = UDim2.new(1, 0, 0, 0)
    TextLabel.FontFace = u58
    TextLabel.TextSize = a3 or 15
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextWrapped = true
    TextLabel.RichText = true
    TextLabel.TextColor3 = u37
    TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
    TextLabel.TextStrokeTransparency = 0.6
    TextLabel.Text = ""
    TextLabel.Visible = false
    TextLabel.Parent = a1

    return TextLabel
end

function v1.wire(a1, a2) -- Line: 476; upvalues: label (val), u47 (val)
    if a1 and a2 then
        local ecam = a1:FindFirstChild("ecam")

        if ecam then
            ecam:Destroy()
        end

        local GuiObject = a2:FindFirstChildWhichIsA("GuiObject")
        local Frame = Instance.new("Frame")
        Frame.Name = "ecam"
        Frame.LayoutOrder = a2.LayoutOrder - 2
        Frame.BorderSizePixel = 0
        local BackgroundColor3 = GuiObject and GuiObject.BackgroundColor3
            or Color3.fromRGB(5, 5, 5)
        Frame.BackgroundColor3 = BackgroundColor3
        Frame.BackgroundTransparency = 0
        Frame.AutomaticSize = Enum.AutomaticSize.Y
        Frame.Size = UDim2.fromOffset(220, 0)
        Frame.Visible = false
        local UIShadow = GuiObject and GuiObject:FindFirstChildWhichIsA("UIShadow")
        local UICorner = GuiObject and GuiObject:FindFirstChildWhichIsA("UICorner")
        local v1 = UIShadow and UIShadow:Clone()
        local UICorner_2 = UICorner and UICorner:Clone() or Instance.new("UICorner")

        if v1 then
            v1.Parent = Frame
        end

        UICorner_2.Parent = Frame
        local UIPadding = Instance.new("UIPadding")
        local v2 = UDim.new(0, 7)
        local v3 = UDim.new(0, 7)
        UIPadding.PaddingTop = v2
        UIPadding.PaddingBottom = v3
        v2 = UDim.new(0, 10)
        v3 = UDim.new(0, 10)
        UIPadding.PaddingLeft = v2
        UIPadding.PaddingRight = v3
        UIPadding.Parent = Frame
        local UIListLayout = Instance.new("UIListLayout")
        UIListLayout.FillDirection = Enum.FillDirection.Vertical
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        UIListLayout.Padding = UDim.new(0, 2)
        UIListLayout.Parent = Frame
        local u105 = {
            shown = 0,
            active = (-1 / 0),
            hover = 0,
            scanned = (-1 / 0),
            panel = Frame,
            row1 = a2,
            shadow = v1,
        }
        u105.shadowT = v1 and v1.Transparency
        u105.lines = {}
        u105.seen = {}
        u105.blink = {}
        u105.list = {keys = {}}

        for i = 1, 6 do
            u105.lines[i] = (label(Frame, i))
        end

        u105.more = label(Frame, 7, 12)
        u105.more.TextColor3 = u47

        for i2, v in ipairs({Frame, a2}) do
            v.MouseEnter:Connect(function() -- Line: 541; upvalues: u105 (val)
                u105.hover = u105.hover + 1
            end)

            v.MouseLeave:Connect(function() -- Line: 542; upvalues: u105 (val)
                u105.hover = math.max(0, u105.hover - 1)
            end)
        end

        Frame.InputBegan:Connect(function(a1) -- Line: 546
            local UserInputType = a1.UserInputType

            if UserInputType == Enum.UserInputType.MouseButton1 then
                if _G.damagecheck then
                    _G.damagecheck(true)
                end
            elseif UserInputType == Enum.UserInputType.Touch and _G.damagecheck then
                _G.damagecheck(true)
            end
        end)

        Frame.Parent = a1

        return u105
    end

    return nil
end

local function write(a1, a2, a3) -- Line: 559
    if a1.Text ~= a2 then
        a1.Text = a2
    end

    if a1.TextColor3 ~= a3 then
        a1.TextColor3 = a3
    end

    a1.Visible = true
end

local function line(a1) -- Line: 566
    if a1.word == "" then
        return a1.title
    end

    if a1.level == 1 then
        return a1.title .. " " .. a1.word
    end

    return "<u>" .. a1.title .. "</u> " .. a1.word
end

local function fade(a1, a2) -- Line: 573
    local v1 = 1 - a2
    a1.panel.BackgroundTransparency = v1

    if a1.shadow then
        a1.shadow.Transparency = a1.shadowT + (1 - a1.shadowT) * v1
    end

    return v1
end

function v1.draw(a1, a2, a3, a4)
    -- Line: 586
    -- upvalues: survey (val), collect (val), hudscale (val), u53 (val), u47 (val)
    if not a1 then
        return
    end

    local v1 = os.clock()

    if a2 and a4 then
        local colour, title, v2, v3, v4

        if not a1.survey or a1.survey.vehicle ~= a2.vehicle then
            if not a2.vehicle then
                v4 = nil
            else
                local vehicle = a2.vehicle
                v4 = survey(vehicle, if a2.kind ~= "heli" then "plane" else "heli") or nil
            end

            a1.survey = v4
            a1.seen = {}
            a1.blink = {}
            a1.scanned = (-1 / 0)
        end

        v4 = v1 - a1.scanned

        if v4 >= 0.2 then
            local held
            a1.scanned = v1
            a1.list = collect(a1, a2)
            v4 = {}
            a1.held = false

            for i, v in ipairs(a1.list) do
                v4[v.key] = true
                held = a1.held or v.hold == true
                a1.held = held

                if not a1.seen[v.key] then
                    a1.active = v1

                    if v.level == 3 then
                        a1.blink[v.key] = v1 + 3
                    end
                end
            end

            a1.seen = v4
        end

        local list = a1.list
        local v5 = list[1] and list[1].level == 3
        local held_2 = false

        if #list > 0 then
            held_2 = true
            local v6 = v1 - a1.active

            if not (v6 < (if not v5 then 7 else 14)) then
                held_2 = true

                if not (0 < a1.hover) then
                    held_2 = a1.held
                end
            end
        end

        v5 = 1 - math.exp(-a3 / 0.18)
        a1.shown = a1.shown + ((if not held_2 then 0 else 1) - a1.shown) * v5

        if a1.shown < 0.01 and not held_2 then
            a1.shown = 0
            a1.panel.Visible = false

            return
        end

        a1.panel.Visible = true
        local v7 = math.max(220, (math.floor(a1.row1.AbsoluteSize.X / (hudscale.of(a1.row1)) + 0.5)))

        if a1.panel.Size.X.Offset ~= v7 then
            a1.panel.Size = UDim2.fromOffset(v7, 0)
        end

        v7 = 1 - a1.shown
        a1.panel.BackgroundTransparency = v7

        if a1.shadow then
            a1.shadow.Transparency = a1.shadowT + (1 - a1.shadowT) * v7
        end

        v5 = math.floor(v1 / 0.25) % 2 == 1

        for i2, i3 in ipairs(a1.lines) do
            v2 = list[i2]

            if not v2 then
                i3.Visible = false
            else
                title = if v2.word ~= "" then
                    if v2.level ~= 1 then
                        "<u>" .. v2.title .. "</u> " .. v2.word
                    else
                        v2.title .. " " .. v2.word
                else
                    v2.title
                colour = v2.colour or u53[v2.level]

                if i3.Text ~= title then
                    i3.Text = title
                end

                if i3.TextColor3 ~= colour then
                    i3.TextColor3 = colour
                end

                i3.Visible = true
                v3 = if not v5 or not (v1 < (a1.blink[v2.key] or 0)) then v7 else 1
                i3.TextTransparency = v3
                i3.TextStrokeTransparency = 0.6 + 0.4 * v7
            end
        end

        if not (#list > 6) then
            a1.more.Visible = false
            return
        end

        local more = a1.more
        local v8 = ("+%d MORE"):format(#list - 6)
        local v9 = u47

        if more.Text ~= v8 then
            more.Text = v8
        end

        if more.TextColor3 ~= v9 then
            more.TextColor3 = v9
        end

        more.Visible = true
        a1.more.TextTransparency = v7

        return
    end

    a1.panel.Visible = false
    a1.shown = 0
end

return v1