-- Script path: game:GetService("ReplicatedStorage").MultModule
-- Decompile time: 238.55 ms

local u0 = {UR_Chance = "0.1%"}
local crewtbl = require(game.ReplicatedStorage:WaitForChild("crewtbl"))

local function chemMult(a1, a2) -- Line: 7
    local v1 = tonumber((a1:GetAttribute("CEMult"))) or tonumber((a1:GetAttribute("KEMult")))

    if v1 and v1 > 0 then
        return a2 / v1
    end

    return a2
end

local function nameMult(a1) -- Line: 15; upvalues: crewtbl (val)
    if a1.Name == "hitbox" then
        return 50
    end

    if a1.Name == "debris" then
        return 10
    end

    if a1.Name ~= "Engine"
        and a1.Name ~= "Cannon"
        and a1.Name ~= "Secondary"
        and a1.Name ~= "Transmission"
        and not a1:GetAttribute("Gun") then
        if a1.Name ~= "Breech" and not string.find(a1.Name, "Structural Steel") then
            if a1.Name == "Bulletproof Glass" then
                return 1.5
            end

            if a1.Name ~= "Horizontal Drive" and a1.Name ~= "Vertical Drive" then
                if string.find(a1.Name, "Wheel")
                    and a1.Material == Enum.Material.Metal then
                    return 6
                end

                if a1.Name ~= "Glass" then
                    if not table.find(crewtbl, a1.Name)
                        and not string.find(a1.Name, "Track") then
                        if a1.Name ~= "Wood" then
                            if string.find(a1.Name, "Wheel")
                                and a1.Material ~= Enum.Material.Metal then
                                return 50
                            end

                            if a1.Name ~= "Cooling System"
                                and a1.Name ~= "Avionics"
                                and a1.Name ~= "Rotors"
                                and a1.Name ~= "Tail" then
                                if not string.find(a1.Name, "Ammunition")
                                    and a1.Name ~= "Battery"
                                    and a1.Name ~= "Radiator"
                                    and a1.Name ~= "Fuel Tank"
                                    and a1.Name ~= "Radio"
                                    and a1.Name ~= "Missile"
                                    and not string.find(a1.Name, "MAW")
                                    and not string.find(a1.Name, "LWS")
                                    and not string.find(a1.Name, "APS")
                                    and not string.find(a1.Name, "APS Radar")
                                    and not string.find(a1.Name, "LWS")
                                    and not string.find(a1.Name, "MAW")
                                    and not string.find(a1.Name, "IRCM") then
                                    if a1.Name ~= "Aluminium"
                                        and a1.Name ~= "Internal Aluminium"
                                        and a1.Name ~= "Fuselage"
                                        and a1.Name ~= "Rubber-fabric Screen" then
                                        if string.find(a1.Name, "Aluminium Alloy") then
                                            return 2
                                        end

                                        if string.find(a1.Name, "CHA") then
                                            if a1:GetAttribute("KEMult") then
                                                return 1.064 / a1:GetAttribute("KEMult")
                                            end

                                            return 1.064
                                        end

                                        if string.find(a1.Name, "HHRA") then
                                            if a1:GetAttribute("KEMult") then
                                                return 0.8 / a1:GetAttribute("KEMult")
                                            end

                                            return 0.8
                                        end

                                        if string.find(a1.Name, "RHA") then
                                            if a1:GetAttribute("KEMult") then
                                                return 1 / a1:GetAttribute("KEMult")
                                            end

                                            return 1
                                        end

                                        if a1.Name == "Composite Screen" then
                                            if a1:GetAttribute("KEMult") then
                                                return 3.25 / a1:GetAttribute("KEMult")
                                            end

                                            return 3.25
                                        end

                                        if a1.Name == "Radar" then
                                            return 10
                                        end

                                        if a1.Name == "ERA" then
                                            if a1:GetAttribute("KEMult") then
                                                return a1:GetAttribute("KEMult")
                                            end

                                            warn("NO KE MULT")

                                            return 10
                                        end

                                        if a1.Name ~= "NERA" then
                                            return nil
                                        end

                                        if a1:GetAttribute("KEMult") then
                                            return 1.65 / a1:GetAttribute("KEMult")
                                        end

                                        return 1.65
                                    end

                                    return 5
                                end

                                return 20
                            end
                        end

                        return 50
                    end

                    return 30
                end
            end

            return 6
        end

        return 3
    end

    return 4
end

local function materialMult(a1) -- Line: 87
    if a1.Material ~= Enum.Material.Wood
        and a1.Material ~= Enum.Material.WoodPlanks then
        if a1.Material ~= Enum.Material.Concrete
            and a1.Material ~= Enum.Material.Brick
            and a1.Material ~= Enum.Material.Slate
            and a1.Material ~= Enum.Material.Fabric
            and a1.Material ~= Enum.Material.Plastic
            and a1.Material ~= Enum.Material.Snow
            and a1.Material ~= Enum.Material.Granite
            and a1.Material ~= Enum.Material.Marble
            and a1.Material ~= Enum.Material.SmoothPlastic then
            return nil
        end

        return 5
    end

    return 50
end

function u0.MultThing(a1) -- Line: 96; upvalues: nameMult (val), materialMult (val)
    local v1 = nameMult(a1)

    if v1 ~= nil then
        return v1
    end

    v1 = materialMult(a1)

    if v1 ~= nil then
        return v1
    end

    if a1:FindFirstChild("Wheel") then
        return 5
    end

    return 1
end

function u0.isModule(a1) -- Line: 113; upvalues: crewtbl (val)
    if a1.Name ~= "Engine"
        and a1.Name ~= "Cannon"
        and a1.Name ~= "Secondary"
        and a1.Name ~= "Transmission"
        and not a1:GetAttribute("Gun") then
        if a1.Name ~= "Breech" and not string.find(a1.Name, "Structural Steel") then
            if a1.Name == "Bulletproof Glass" then
                return true
            end

            if a1.Name ~= "Horizontal Drive" and a1.Name ~= "Vertical Drive" then
                if string.find(a1.Name, "Wheel")
                    and a1.Material == Enum.Material.Metal then
                    return true
                end

                if a1.Name ~= "Glass" then
                    if not table.find(crewtbl, a1.Name)
                        and not string.find(a1.Name, "Track") then
                        if a1.Name ~= "Wood"
                            and a1.Material ~= Enum.Material.Wood
                            and a1.Material ~= Enum.Material.WoodPlanks then
                            if string.find(a1.Name, "Wheel")
                                and a1.Material ~= Enum.Material.Metal then
                                return true
                            end

                            if a1.Name ~= "Cooling System"
                                and a1.Name ~= "Avionics"
                                and a1.Name ~= "Rotors"
                                and a1.Name ~= "Tail" then
                                if not string.find(a1.Name, "Ammunition")
                                    and a1.Name ~= "Radiator"
                                    and a1.Name ~= "Fuel Tank"
                                    and a1.Name ~= "Radio"
                                    and a1.Name ~= "Missile"
                                    and not string.find(a1.Name, "APS")
                                    and not string.find(a1.Name, "APS Radar")
                                    and not string.find(a1.Name, "LWS")
                                    and not string.find(a1.Name, "MAW")
                                    and not string.find(a1.Name, "IRCM") then
                                    if a1.Name ~= "Aluminium"
                                        and a1.Name ~= "Internal Aluminium"
                                        and a1.Name ~= "Fuselage"
                                        and a1.Name ~= "Rubber-fabric Screen"
                                        and a1.Material ~= Enum.Material.Concrete
                                        and a1.Material ~= Enum.Material.Brick
                                        and a1.Material ~= Enum.Material.Slate
                                        and a1.Material ~= Enum.Material.Fabric
                                        and a1.Material ~= Enum.Material.Plastic
                                        and a1.Material ~= Enum.Material.Snow
                                        and a1.Material ~= Enum.Material.Granite
                                        and a1.Material ~= Enum.Material.Marble
                                        and a1.Material ~= Enum.Material.SmoothPlastic then
                                        if string.find(a1.Name, "Aluminium Alloy")
                                            or string.find(a1.Name, "CHA")
                                            or string.find(a1.Name, "HHRA")
                                            or a1.Name == "Composite Screen"
                                            or a1.Name == "Radar"
                                            or a1.Name == "ERA"
                                            or a1.Name == "NERA"
                                            or a1:FindFirstChild("Wheel") then
                                            return true
                                        end

                                        return 1
                                    end

                                    return true
                                end

                                return true
                            end
                        end

                        return true
                    end

                    return true
                end
            end

            return true
        end

        return true
    end

    return true
end

local function nameMultChem(a1) -- Line: 151; upvalues: crewtbl (val)
    if a1.Name == "hitbox" then
        return 50
    end

    if a1.Name == "debris" then
        return 25
    end

    if a1.Name ~= "Engine"
        and a1.Name ~= "Cannon"
        and a1.Name ~= "Secondary"
        and a1.Name ~= "Transmission"
        and not a1:GetAttribute("Gun") then
        if a1.Name ~= "Breech" and not string.find(a1.Name, "Structural Steel") then
            if a1.Name == "Bulletproof Glass" then
                return 1.5
            end

            if a1.Name ~= "Horizontal Drive" and a1.Name ~= "Vertical Drive" then
                if string.find(a1.Name, "Wheel")
                    and a1.Material == Enum.Material.Metal then
                    return 6
                end

                if a1.Name ~= "Glass" then
                    if not table.find(crewtbl, a1.Name)
                        and not string.find(a1.Name, "Track") then
                        if string.find(a1.Name, "Wheel")
                            and a1.Material ~= Enum.Material.Metal then
                            return 50
                        end

                        if a1.Name ~= "Wood"
                            and a1.Name ~= "Cooling System"
                            and a1.Name ~= "Avionics"
                            and a1.Name ~= "Rotors"
                            and a1.Name ~= "Tail" then
                            if not string.find(a1.Name, "Ammunition")
                                and a1.Name ~= "Radiator"
                                and a1.Name ~= "Fuel Tank"
                                and a1.Name ~= "Radio"
                                and a1.Name ~= "Missile"
                                and not string.find(a1.Name, "MAW")
                                and not string.find(a1.Name, "LWS")
                                and not string.find(a1.Name, "APS")
                                and not string.find(a1.Name, "APS Radar")
                                and not string.find(a1.Name, "LWS")
                                and not string.find(a1.Name, "MAW")
                                and not string.find(a1.Name, "IRCM") then
                                if a1.Name ~= "Aluminium"
                                    and a1.Name ~= "Internal Aluminium"
                                    and a1.Name ~= "Fuselage"
                                    and a1.Name ~= "Rubber-fabric Screen" then
                                    local v1

                                    if string.find(a1.Name, "Aluminium Alloy") then
                                        return 2
                                    end

                                    if string.find(a1.Name, "CHA") then
                                        v1 = tonumber((a1:GetAttribute("CEMult")))
                                            or tonumber((a1:GetAttribute("KEMult")))

                                        if v1 and v1 > 0 then
                                            return 1.064 / v1
                                        end

                                        return 1.064
                                    end

                                    if string.find(a1.Name, "HHRA") then
                                        v1 = tonumber((a1:GetAttribute("CEMult")))
                                            or tonumber((a1:GetAttribute("KEMult")))

                                        if v1 and v1 > 0 then
                                            return 0.8 / v1
                                        end

                                        return 0.8
                                    end

                                    if string.find(a1.Name, "RHA") then
                                        v1 = tonumber((a1:GetAttribute("CEMult")))
                                            or tonumber((a1:GetAttribute("KEMult")))

                                        if v1 and v1 > 0 then
                                            return 1 / v1
                                        end

                                        return 1
                                    end

                                    if a1.Name == "Radar" then
                                        return 10
                                    end

                                    if a1.Name == "Composite Screen" then
                                        v1 = tonumber((a1:GetAttribute("CEMult")))
                                            or tonumber((a1:GetAttribute("KEMult")))

                                        if v1 and v1 > 0 then
                                            return 1.6 / v1
                                        end

                                        return 1.6
                                    end

                                    if a1.Name == "ERA" then
                                        if a1:GetAttribute("CEMult") then
                                            return a1:GetAttribute("CEMult")
                                        end

                                        warn("NO CE MULT")

                                        return 10
                                    end

                                    if a1.Name ~= "NERA" then
                                        return nil
                                    end

                                    v1 = tonumber((a1:GetAttribute("CEMult")))
                                        or tonumber((a1:GetAttribute("KEMult")))

                                    if v1 and v1 > 0 then
                                        return 0.7353 / v1
                                    end

                                    return 0.7353
                                end

                                return 5
                            end

                            return 20
                        end

                        return 50
                    end

                    return 30
                end
            end

            return 6
        end

        return 3
    end

    return 4
end

local function materialMultChem(a1) -- Line: 203
    if a1.Material == Enum.Material.Concrete then
        return 3
    end

    if a1.Material ~= Enum.Material.Wood
        and a1.Material ~= Enum.Material.WoodPlanks then
        if a1.Material ~= Enum.Material.Brick
            and a1.Material ~= Enum.Material.Slate
            and a1.Material ~= Enum.Material.Fabric
            and a1.Material ~= Enum.Material.Plastic
            and a1.Material ~= Enum.Material.Snow
            and a1.Material ~= Enum.Material.Granite
            and a1.Material ~= Enum.Material.Marble
            and a1.Material ~= Enum.Material.SmoothPlastic then
            return nil
        end

        return 5
    end

    return 50
end

function u0.MultThingChem(a1) -- Line: 214; upvalues: nameMultChem (val), materialMultChem (val)
    local v1 = nameMultChem(a1)

    if v1 ~= nil then
        return v1
    end

    v1 = materialMultChem(a1)

    if v1 ~= nil then
        return v1
    end

    if a1:FindFirstChild("Wheel") then
        return 5
    end

    return 1
end

function u0.MaterialThing(a1) -- Line: 231
    local v1
    local v2 = {
        "Iron",
        "Steel",
        "Aluminium",
        "Copper",
        "Titanium",
        "Tungsten",
        "Chromium",
        "Ceramic",
        "Stabiliser",
        "Carbon_Fibre",
        "Composite",
        "Circuitry",
        "Radar_Module",
        "Laser_Module",
        "Camera_Module",
        "IR_Camera_Module",
        "Computer_Systems",
        "Cyberware",
    }
    local v3 = {}

    if typeof(a1) == "Instance" then
        local Attribute_2

        for k2, i in next, v2 do
            if a1:GetAttribute(i) and 0 < (tonumber((a1:GetAttribute(i)))) then
                Attribute_2 = a1:GetAttribute(i)
                v3[i] = (tonumber(Attribute_2))
            end
        end

        return v3
    end

    for k, v in next, v2 do
        if a1[v] and 0 < (tonumber(a1[v])) then
            v1 = a1[v]
            v3[v] = (tonumber(v1))
        end
    end

    return v3
end

function u0.CrateThing(a1) -- Line: 275; upvalues: u0 (ref)
    if not _G.upd_mult and game:GetService("RunService"):IsClient() then
        local v1 = game.ReplicatedStorage.s_c:InvokeServer()

        if v1 then
            u0 = v1
            _G.upd_mult = true
        end
    end

    local UR_Chance = u0.UR_Chance
    local v2 = {}

    if a1 == "Common" then
        v2.Coal = "4-5"
        v2["Iron Ore"] = "2-3"
        v2.Bauxite = "35%"
        v2["Copper Ore"] = "15%"
        v2["Ultra Rare Item"] = UR_Chance

        return v2
    end

    if a1 == "Uncommon" then
        v2.Coal = "3-4"
        v2["Iron Ore"] = "2-4"
        v2.Bauxite = "3-4"
        v2["Copper Ore"] = "50%"
        v2.Resin = "10%"
        v2["Ultra Rare Item"] = UR_Chance

        return v2
    end

    if a1 == "Rare" then
        v2.Coal = "5-6"
        v2["Iron Ore"] = "3-5"
        v2.Bauxite = "4-6"
        v2["Copper Ore"] = "1-2"
        v2["Titanium Ore"] = "50%"
        v2.Chromite = "25%"
        v2.Silicon = "25%"
        v2.Resin = "30%"
        v2.Gyroscope = "3%"
        v2["Carbon Fibre"] = "50%"
        v2["Ultra Rare Item"] = UR_Chance

        return v2
    end

    if a1 == "Epic" then
        v2.Coal = "6-8"
        v2["Iron Ore"] = "4-6"
        v2.Bauxite = "6-8"
        v2["Copper Ore"] = "3-5"
        v2["Titanium Ore"] = "1-3"
        v2.Chromite = "1-2"
        v2.Silicon = "2-3"
        v2.Gyroscope = "5%"
        v2["Carbon Fibre"] = "1-2"
        v2.Ceramic = "30%"
        v2.Circuitry = "50%"
        v2["IR Camera Module"] = "1%"
        v2["Computer Systems"] = "1%"
        v2.Cyberware = "1%"
        v2["Ultra Rare Item"] = UR_Chance

        return v2
    end

    if a1 == "Legendary" then
        v2.Coal = "6-9"
        v2["Iron Ore"] = "5-7"
        v2.Bauxite = "7-9"
        v2["Copper Ore"] = "3-5"
        v2["Titanium Ore"] = "1-3"
        v2.Chromite = "4-6"
        v2.Gyroscope = "7%"
        v2["Carbon Fibre"] = "2-3"
        v2.Ceramic = "0-2"
        v2.Circuitry = "1-2"
        v2.Cyberware = "3%"
        v2["Ultra Rare Item"] = "0.1%"
        v2["Camera Module"] = "2%"
        v2["IR Camera Module"] = "2%"
        v2["Computer Systems"] = "2%"
        v2["Radar Module"] = "2%"
        v2["Laser Module"] = "2%"
        v2["Ultra Rare Item"] = UR_Chance

        return v2
    end

    if a1 == "Mythical" then
        v2.Coal = "9-14"
        v2["Iron Ore"] = "6-8"
        v2.Bauxite = "8-10"
        v2["Copper Ore"] = "4-7"
        v2["Titanium Ore"] = "2-5"
        v2.Chromite = "8-12"
        v2.Gyroscope = "9%"
        v2["Carbon Fibre"] = "4-5"
        v2.Ceramic = "2-4"
        v2.Circuitry = "3-4"
        v2.Composite = "5%"
        v2["IR Camera Module"] = "10%"
        v2["Camera Module"] = "10%"
        v2["Laser Module"] = "10%"
        v2["Radar Module"] = "10%"
        v2["Computer Systems"] = "10%"
        v2.Cyberware = "10%"
        v2["Ultra Rare Item"] = UR_Chance
    end

    return v2
end

function u0.SortThing(a1, a2) -- Line: 371
    local v1 = "TextButton"

    if a2 then
        v1 = "TextLabel"
    end

    local v2 = a1:FindFirstChild(v1)

    if not v2 then
        return
    end

    local Text = v2.Text

    if string.find(Text, "Coal") then
        v2.TextColor3 = Color3.fromRGB(65, 70, 91)
    elseif string.find(Text, "Iron") or string.find(Text, "Steel") then
        v2.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
    elseif string.find(Text, "Aluminium")
        or string.find(Text, "Copper")
        or string.find(Text, "Bauxite") then
        v2.TextColor3 = Color3.new(0.141176, 0.654902, 0.458824)
    elseif string.find(Text, "Titanium")
        or string.find(Text, "Chrom")
        or string.find(Text, "Silicon")
        or string.find(Text, "Resin")
        or string.find(Text, "Gyroscope")
        or string.find(Text, "Stabiliser") then
        v2.TextColor3 = Color3.new(0.12549, 0.513725, 0.772549)
    elseif string.find(Text, "Ceramic")
        or string.find(Text, "Carbon")
        or string.find(Text, "Circuitry")
        or string.find(Text, "Radar")
        or string.find(Text, "Laser")
        or Text == "Camera Module"
        or string.find(Text, "Composite") then
        v2.TextColor3 = Color3.new(0.478431, 0.411765, 0.819608)
    elseif Text == "IR Camera Module"
        or string.find(Text, "Computer")
        or string.find(Text, "Cyberware") then
        v2.TextColor3 = Color3.new(1, 0.835294, 0)
    elseif string.find(Text, "Ultra Rare Item") then
        v2.TextColor3 = Color3.new(1, 0.172549, 0.85098)
    end

    if string.find(Text, "Coal") then
        a1.LayoutOrder = 1
        return
    end

    if string.find(Text, "Iron") then
        a1.LayoutOrder = 2
        return
    end

    if string.find(Text, "Steel") then
        a1.LayoutOrder = 3
        return
    end

    if not string.find(Text, "Aluminium") and not string.find(Text, "Bauxite") then
        if string.find(Text, "Copper") then
            a1.LayoutOrder = 5
            return
        end

        if string.find(Text, "Titanium") then
            a1.LayoutOrder = 6
            return
        end

        if string.find(Text, "Silicon") then
            a1.LayoutOrder = 7
            return
        end

        if string.find(Text, "Chrom") then
            a1.LayoutOrder = 8
            return
        end

        if string.find(Text, "Resin") then
            a1.LayoutOrder = 9
            return
        end

        if string.find(Text, "Gyroscope") then
            a1.LayoutOrder = 10
            return
        end

        if string.find(Text, "Stabiliser") then
            a1.LayoutOrder = 11
            return
        end

        if string.find(Text, "Carbon") then
            a1.LayoutOrder = 12
            return
        end

        if string.find(Text, "Circuitry") then
            a1.LayoutOrder = 13
            return
        end

        if string.find(Text, "Ceramic") then
            a1.LayoutOrder = 14
            return
        end

        if string.find(Text, "Composite") then
            a1.LayoutOrder = 15
            return
        end

        if Text == "Camera Module" then
            a1.LayoutOrder = 16
            return
        end

        if string.find(Text, "Laser") then
            a1.LayoutOrder = 17
            return
        end

        if string.find(Text, "Radar") then
            a1.LayoutOrder = 18
            return
        end

        if Text == "IR Camera Module" then
            a1.LayoutOrder = 19
            return
        end

        if string.find(Text, "Computer") then
            a1.LayoutOrder = 20
            return
        end

        if string.find(Text, "Cyberware") then
            a1.LayoutOrder = 21
            return
        end

        if string.find(Text, "Ultra Rare Item") then
            a1.LayoutOrder = 22
        end

        return
    end

    a1.LayoutOrder = 4
end

function u0.ForgeReceipe(a1) -- Line: 442
    if a1 == "Iron" then
        return true, {Coal = 2, Iron_Ore = 1}, "placeholder"
    end

    if a1 == "Steel" then
        return true, {Coal = 2, Iron = 1}, "placeholder"
    end

    if a1 == "Aluminium" then
        return true, {Bauxite = 2}, "placeholder"
    end

    if a1 == "Copper" then
        return true, {Coal = 2, Copper_Ore = 1}, "placeholder"
    end

    if a1 == "Titanium" then
        return true, {Titanium_Ore = 1, Aluminium = 6}, "placeholder"
    end

    if a1 == "Chromium" then
        return true, {Chromite = 1, Aluminium = 4}, "placeholder"
    end

    if a1 == "Carbon_Fibre" then
        return true, {Coal = 12, Resin = 1}, "placeholder"
    end

    if a1 == "Composite" then
        return true, {Steel = 9, Silicon = 5, Ceramic = 3}, "placeholder"
    end

    if a1 == "Circuitry" then
        return true, {Copper = 4, Silicon = 18}, "placeholder"
    end

    if a1 == "Stabiliser" then
        return true, {Copper = 16, Circuitry = 8, Gyroscope = 2}, "placeholder"
    end

    if a1 == "Computer_Systems" then
        return true, {Steel = 48, Copper = 20, Circuitry = 10}, "placeholder"
    end

    return false
end

return u0