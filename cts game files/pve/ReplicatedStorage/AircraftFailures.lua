-- Script path: game:GetService("ReplicatedStorage").AircraftFailures
-- Decompile time: 19.68 ms

local u0 = {}
local u1 = {Aileron = "Ailerons", Wing = "Wings", Radiator = "Cooling System"}
u0.LIST = {
    {
        id = "engine_out",
        label = "ENGINE OUT",
        health = 0,
        scope = "all",
        note = "All engines seize. Prop shaft stops; jet core seizes and the fan windmills.",
        groups = {"Engine"},
        kinds = {plane = true, heli = true},
    },
    {
        id = "engine_one",
        label = "ENGINE 1 OUT",
        health = 0,
        scope = "one",
        note = "First engine only. On a twin: asymmetric thrust and a yaw to hold off.",
        groups = {"Engine"},
        kinds = {plane = true, heli = true},
    },
    {
        id = "engine_dmg",
        label = "ENGINE DAMAGE",
        health = 0.35,
        scope = "all",
        note = "Power comes off the shaft, so RPM, note and thrust all drop together.",
        groups = {"Engine"},
        kinds = {plane = true, heli = true},
    },
    {
        id = "cooling",
        label = "COOLING FAIL",
        health = 0,
        scope = "all",
        note = "No cooling. Temperature climbs past the limit and the engine damages itself.",
        groups = {"Cooling System"},
        kinds = {plane = true, heli = true},
    },
    {
        id = "fuel_leak",
        label = "FUEL LEAK",
        health = 0.25,
        scope = "all",
        note = "Tanks drain continuously. Mass and CG move with the fuel as it goes.",
        groups = {"Fuel Tank"},
        kinds = {plane = true, heli = true},
    },
    {
        id = "fuel_tank_one",
        label = "FUEL TANK FIRE",
        health = 0,
        scope = "one",
        note = "One tank holed (outermost left). Its fuel pours out and CATCHES FIRE: the flame streams aft and burns what is behind it -- structure sheds, an engine in it catches fire, a neighbouring tank can go up too. Burns until that tank is empty. REPAIR ALL puts it out.",
        groups = {"Fuel Tank"},
        kinds = {plane = true, heli = true},
    },
    {
        id = "fuel_tank_all",
        label = "ALL TANKS FIRE",
        health = 0,
        scope = "all",
        note = "Every tank holed and burning. Fuel gone in a minute or two, and the airframe with it if you stay airborne.",
        groups = {"Fuel Tank"},
        kinds = {plane = true, heli = true},
    },
    {
        id = "avionics",
        label = "AVIONICS FAIL",
        health = 0,
        scope = "all",
        note = "Instruments drop out in stages -- speed and temperature go first.",
        groups = {"Avionics"},
        kinds = {plane = true, heli = true},
    },
    {
        id = "fuselage",
        label = "FUSELAGE DAMAGE",
        health = 0.4,
        scope = "all",
        note = "Structural damage. Drag and handling degrade with the airframe.",
        groups = {"Fuselage"},
        kinds = {plane = true, heli = true},
    },
    {
        id = "wing",
        label = "WING DAMAGE",
        health = 0.4,
        scope = "all",
        note = "Lift scales down across the span. Stall speed rises. Wings stay on.",
        groups = {"Wings"},
        kinds = {plane = true},
    },
    {
        id = "wing_one",
        label = "L WING PANEL DMG",
        health = 0.15,
        scope = "one",
        note = "One panel (outermost left), still attached. Asymmetric lift -- a standing roll to hold off.",
        groups = {"Wings"},
        kinds = {plane = true},
    },
    {
        id = "wing_left_dmg",
        label = "L WING DAMAGE",
        health = 0.15,
        scope = "left",
        note = "The whole left side to 15%, still attached. Full asymmetry without the mass and inertia changes a shed wing brings -- the two halves of a wing loss, separated, so they can be told apart.",
        groups = {"Wings"},
        kinds = {plane = true},
    },
    {
        id = "tail_dmg",
        label = "TAIL DAMAGE",
        tailSection = true,
        health = 0.35,
        scope = "all",
        note = "Aft end weakened: pitch and yaw stiffness drop, damping with them. 35% is above the section sever threshold, so nothing comes off.",
        groups = {"Tail", "Horizontal Stabiliser", "Vertical Stabiliser"},
        kinds = {plane = true},
    },
    {
        id = "rotor",
        label = "ROTOR DAMAGE",
        health = 0.4,
        scope = "all",
        note = "Disk loses lift. Less margin in the hover, more collective for the same climb.",
        groups = {"Rotors"},
        kinds = {heli = true},
    },
    {
        id = "transmission",
        label = "TRANSMISSION FAIL",
        health = 0,
        scope = "all",
        note = "Drive to the rotor is gone. Autorotation or nothing.",
        groups = {"Transmission"},
        kinds = {heli = true},
    },
    {
        id = "tail",
        label = "TAIL ROTOR LOSS",
        health = 0,
        scope = "all",
        note = "No anti-torque. The airframe spins against main rotor torque.",
        groups = {"Tail"},
        kinds = {heli = true},
    },
    {
        id = "elevator",
        label = "X ELEVATOR OFF",
        health = 0,
        scope = "all",
        destroys = true,
        note = "Elevator sheds. Pitch authority gone -- trim and thrust are all that is left.",
        groups = {"Elevator"},
        kinds = {plane = true},
    },
    {
        id = "rudder",
        label = "X RUDDER OFF",
        health = 0,
        scope = "all",
        destroys = true,
        note = "Rudder sheds. No yaw authority; crosswind landings become a problem.",
        groups = {"Rudder"},
        kinds = {plane = true},
    },
    {
        id = "aileron_one",
        label = "X L AILERON OFF",
        health = 0,
        scope = "one",
        destroys = true,
        note = "One aileron sheds. Roll authority one way, much less the other.",
        groups = {"Ailerons"},
        kinds = {plane = true},
    },
    {
        id = "aileron",
        label = "X BOTH AILERONS",
        health = 0,
        scope = "all",
        destroys = true,
        note = "Both ailerons shed. Roll on rudder and dihedral only.",
        groups = {"Ailerons"},
        kinds = {plane = true},
    },
    {
        id = "flap",
        label = "X FLAPS OFF",
        health = 0,
        scope = "all",
        destroys = true,
        note = "Flaps shed. Approach speed goes up and the roll-out lengthens.",
        groups = {"Flap"},
        kinds = {plane = true},
    },
    {
        id = "wing_shed_one",
        label = "X L WING PANEL",
        health = 0,
        scope = "one",
        destroys = true,
        note = "ONE panel -- the outermost left. On a two-panel wing that is the whole left wing; on the MQ-1's four it is the outboard panel and three keep flying. Use ALL LEFT WING for the whole side.",
        groups = {"Wings"},
        kinds = {plane = true},
    },
    {
        id = "wing_shed_left",
        label = "X ALL LEFT WING",
        health = 0,
        scope = "left",
        destroys = true,
        note = "EVERY panel left of the centreline. This is the real lost-wing test: the lift centroid jumps to the surviving side and the roll is (col - com) x lift, which is worth tens of thousands when loaded.",
        groups = {"Wings"},
        kinds = {plane = true},
    },
    {
        id = "wing_shed_right",
        label = "X ALL RIGHT WING",
        health = 0,
        scope = "right",
        destroys = true,
        note = "Every panel right of the centreline -- the mirror of ALL LEFT WING, for checking the asymmetry comes out the same size both ways.",
        groups = {"Wings"},
        kinds = {plane = true},
    },
    {
        id = "wing_shed",
        label = "X BOTH WINGS OFF",
        health = 0,
        scope = "all",
        destroys = true,
        note = "Both wings depart. No lift at all -- a ballistic fuselage.",
        groups = {"Wings"},
        kinds = {plane = true},
    },
    {
        id = "tail_off",
        label = "X TAIL OFF",
        tailSection = true,
        health = 0,
        scope = "all",
        destroys = true,
        note = "The whole aft end departs. Statically unstable in pitch, ~2% of normal pitch damping, no elevator and no fin. On a rig whose tail is a fuselage section (MQ-1: f4) this takes the section, and anything else tied to it -- including the PROPELLER -- goes with it.",
        groups = {"Tail", "Horizontal Stabiliser", "Vertical Stabiliser", "Elevator", "Rudder"},
        kinds = {plane = true},
    },
    {
        id = "fuselage_sever",
        label = "X SEVER FUSELAGE",
        health = 0,
        scope = "all",
        destroys = true,
        note = "Every fuselage mesh to zero -- they come off one by one, and on a rig with section ids (MQ-1) each section takes its wings with it. Breaks the hull.",
        groups = {"Fuselage"},
        kinds = {plane = true},
    },
    {
        id = "break_up",
        label = "X BREAK UP AIRFRAME",
        action = "fallapart",
        destroys = true,
        note = "AirframeShed.fallApart: every sheddable part leaves at once, in flight.",
        kinds = {plane = true},
        groups = {},
    },
    {
        id = "bird_flock",
        label = "BIRD FLOCK",
        action = "birds",
        note = "A flock across your flight path, ~5 s ahead. Each engine that flies through a bird has a 50% chance of ingesting it: jets surge (compressor stall), turboprops may, props take blade damage.",
        kinds = {plane = true, heli = true},
        groups = {},
    },
    {
        id = "bird_strike",
        label = "BIRD STRIKE NOW",
        action = "birdstrike",
        note = "Engine 1 ingests a 1.8 kg bird at your current speed, right now.",
        kinds = {plane = true, heli = true},
        groups = {},
    },
    {
        id = "hull_break",
        label = "X BREAK HULL (KILL)",
        action = "hullbreak",
        destroys = true,
        note = "HullBreak.breakNow -- structural failure, the aircraft is destroyed outright.",
        kinds = {plane = true, heli = true},
        groups = {},
    },
}
u0.BY_ID = {}

for i, v in ipairs(u0.LIST) do
    u0.BY_ID[v.id] = v
end

function u0.kindOf(a1) -- Line: 200
    if not a1 then
        return nil
    end

    if a1:GetAttribute("plane") then
        return "plane"
    end

    if a1:GetAttribute("heli") then
        return "heli"
    end

    return nil
end

function u0.collect(a1) -- Line: 207; upvalues: u1 (val)
    local Name, X, v1
    local v2 = {}

    if not a1 then
        return v2
    end

    local PrimaryPart = a1.PrimaryPart or a1:FindFirstChild("HullNode", true)
    local CFrame = PrimaryPart and PrimaryPart:IsA("BasePart") and PrimaryPart.CFrame or nil
    local u93 = {}

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            Name = u1[v.Name] or v.Name

            if type((v:GetAttribute("Health"))) == "number" then
                v1 = v2[Name]

                if not v1 then
                    v2[Name] = {}
                end

                table.insert(v1, v)

                X = CFrame and CFrame:PointToObjectSpace(v.Position).X or v.Position.X
                u93[v] = X
            end
        end
    end

    for k, i2 in pairs(v2) do
        table.sort(
            i2,
            function(a1, a2) -- Line: 231; upvalues: u93 (val)
                local v1 = u93[a1]
                local v2 = u93[a2]

                if v1 ~= v2 then
                    return v1 < v2
                end

                if a1.Name ~= a2.Name then
                    return a1.Name < a2.Name
                end

                return false
            end
        )
    end

    return v2, u93
end

function u0.tailSection(a1) -- Line: 243
    local Attribute
    local v1 = {}

    if not a1 then
        return v1
    end

    local v2 = nil
    local _ipairs = ipairs
    local v3 = a1

    for i, v in _ipairs({"Rudder", "Elevator"}) do
        for i2, i3 in ipairs(v3:GetDescendants()) do
            if i3:IsA("BasePart") and i3.Name == v then
                Attribute = i3:GetAttribute("connectedto")

                if type(Attribute) == "string" and Attribute ~= "" then
                    v2 = Attribute
                    break
                end
            end
        end

        if v2 then
            break
        end
    end

    if not v2 then
        return v1
    end

    for i4, j in ipairs(v3:GetDescendants()) do
        if j:IsA("BasePart")
            and j:GetAttribute("id") == v2
            and type((j:GetAttribute("Health"))) == "number" then
            table.insert(v1, j)
        end
    end

    return v1, v2
end

function u0.targets(a1, a2) -- Line: 271; upvalues: u0 (val)
    local v1 = u0.BY_ID[a2]

    if v1 and not v1.action then
        local v2, v3, v4
        local v5, v6 = u0.collect(a1)
        local u105 = {}
        local u98 = {}

        local function take(a1) -- Line: 277; upvalues: u98 (val), u105 (val)
            if u98[a1] then
                return
            end

            u98[a1] = true
            table.insert(u105, a1)
        end

        for i, v in ipairs(v1.groups) do
            v2 = v5[v]

            if v2 then
                for i2, i3 in ipairs(v2) do
                    if v1.scope == "one" and i2 > 1 then
                        break
                    end

                    v3 = v6[i3] or 0

                    if v1.scope ~= "left" then
                        v4 = false

                        if v1.scope == "right" then
                            v4 = v3 <= 0
                        end
                    else
                        v4 = true

                        if not (v3 >= 0) then
                            v4 = false

                            if v1.scope == "right" then
                                v4 = v3 <= 0
                            end
                        end
                    end

                    if not v4 and not u98[i3] then
                        u98[i3] = true
                        table.insert(u105, i3)
                    end
                end
            end
        end

        if v1.tailSection then
            for i4, j in ipairs(u0.tailSection(a1)) do
                if not u98[j] then
                    u98[j] = true
                    table.insert(u105, j)
                end
            end
        end

        return u105
    end

    return {}
end

function u0.apply(a1, a2) -- Line: 306; upvalues: u0 (val)
    local v1 = u0.BY_ID[a2]

    if v1 and not v1.action then
        local Attribute, v2
        local v3 = 0

        for i, v in ipairs(u0.targets(a1, a2)) do
            Attribute = v:GetAttribute("TotalHealth")

            if type(Attribute) ~= "number" or Attribute <= 0 then
                Attribute = v:GetAttribute("Health")
                v:SetAttribute("TotalHealth", Attribute)
            end

            v2 = math.min(v:GetAttribute("Health"), Attribute * v1.health)
            v:SetAttribute("Health", v2)

            v3 = v3 + 1
        end

        return v3
    end

    return 0
end

function u0.repair(a1) -- Line: 326
    local Attribute, Attribute_2
    local v1 = 0

    if not a1 then
        return v1
    end

    for i, v in ipairs(a1:GetDescendants()) do
        if v:IsA("BasePart") then
            Attribute = v:GetAttribute("TotalHealth")
            Attribute_2 = v:GetAttribute("Health")

            if Attribute and Attribute_2 and Attribute_2 < Attribute then
                if v:GetAttribute("Severed") then
                    v:SetAttribute("Severed", nil)
                end

                v:SetAttribute("Health", Attribute)

                v1 = v1 + 1
            end
        end
    end

    return v1
end

return u0