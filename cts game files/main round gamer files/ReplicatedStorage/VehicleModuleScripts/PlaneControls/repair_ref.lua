-- Script path: game:GetService("ReplicatedStorage").VehicleModuleScripts.PlaneControls.repair_ref
-- Decompile time: 1.57 ms

return {
    Engine = {img = "rbxassetid://9452693245", sharedKey = "EngineRepairing"},
    Transmission = {img = "rbxassetid://9452693110", sharedKey = "TransmissionRepairing"},
    Radio = {img = "rbxassetid://9454349129", sharedKey = "RadioRepairing"},
    ["Horizontal Drive"] = {img = "rbxassetid://9454348724", sharedKey = "HzRepairing"},
    ["Vertical Drive"] = {img = "rbxassetid://9454348331", sharedKey = "VtRepairing"},
    Cannon = {img = "rbxassetid://6666277861", sharedKey = "CannonRepairing"},
    Breech = {img = "rbxassetid://6667163069", sharedKey = "BreechRepairing"},
    MAW = {img = "rbxassetid://104624511199712", usesPartRef = true, prefix = "MAW"},
    LWS = {img = "rbxassetid://86222070861803", usesPartRef = true, prefix = "LWS"},
    APS = {img = "rbxassetid://13921908171", usesPartRef = true, prefix = "APS"},
    ["APS Radar"] = {img = "rbxassetid://13877276723", usesPartRef = true, prefix = "APSRadar"},
    IRCM = {img = "rbxassetid://124782752053213", usesPartRef = true, prefix = "IRCM"},
    Secondary = {img = "rbxassetid://14211632428", usesPartRef = true, prefix = "Secondary"},
    Radar = {
        usesPartRef = true,
        prefix = "Radar",
        dynamicImg = function(a1) -- Line: 63
            local Attribute = a1:GetAttribute("Search")
            local Attribute_2 = a1:GetAttribute("Track")

            if Attribute and Attribute_2 then
                return "rbxassetid://13898626686"
            end

            if Attribute_2 then
                return "rbxassetid://13898605303"
            end

            return "rbxassetid://13898605461"
        end,
    },
    Jammer = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Jammer"},
    Fuselage = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Fuselage"},
    Rotors = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Rotors"},
    Tail = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Tail"},
    ["Cooling System"] = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "CoolingSystem"},
    Avionics = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Avionics"},
    Wing = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Wing"},
    Elevator = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Elevator"},
    Rudder = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Rudder"},
    Aileron = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Aileron"},
    Flap = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Flap"},
    Prop = {img = "rbxassetid://4483345737", usesPartRef = true, prefix = "Prop"},
}