-- Script path: game:GetService("ReplicatedStorage").defaultkeybinds
-- Decompile time: 13.78 ms

local KeyCode = Enum.KeyCode
local UserInputType = Enum.UserInputType

return {
    driving = {
        enginetoggle = {
            ident = "Toggle Engine",
            bindings = {pc = {KeyCode.I}, console = {KeyCode.ButtonA, KeyCode.ButtonR1}},
        },
        cruisecontrolup = {ident = "Increase Cruise Control", bindings = {pc = {KeyCode.E}, console = {}}},
        cruisecontroldown = {ident = "Decrease Cruise Control", bindings = {pc = {KeyCode.Q}, console = {}}},
        hullaim = {
            ident = "Toggle Hull Aim",
            recheck = true,
            bindings = {
                pc = {KeyCode.Backquote},
                console = {KeyCode.ButtonL3, KeyCode.ButtonX},
            },
        },
    },
    helicopter = {
        helibrake = {
            ident = "Brakes (aircraft)",
            recheck = true,
            bindings = {pc = {KeyCode.B}, console = {KeyCode.ButtonX}},
        },
        heliparkbrake = {
            ident = "Parking Brake (hold, aircraft)",
            recheck = true,
            bindings = {pc = {KeyCode.Space}, console = {}},
        },
        helipitchdown = {ident = "Heli Nose Down", bindings = {pc = {KeyCode.W}, console = {}}},
        helipitchup = {ident = "Heli Nose Up", bindings = {pc = {KeyCode.S}, console = {}}},
        helirollleft = {ident = "Heli Roll Left", bindings = {pc = {KeyCode.A}, console = {}}},
        helirollright = {ident = "Heli Roll Right", bindings = {pc = {KeyCode.D}, console = {}}},
        heliyawleft = {ident = "Heli Yaw Left", bindings = {pc = {KeyCode.Q}, console = {}}},
        heliyawright = {ident = "Heli Yaw Right", bindings = {pc = {KeyCode.E}, console = {}}},
        helicollectiveup = {ident = "Collective Up", bindings = {pc = {KeyCode.LeftShift}, console = {}}},
        helicollectivedown = {ident = "Collective Down", bindings = {pc = {KeyCode.LeftControl}, console = {}}},
        helihover = {
            ident = "Cycle Hover Mode",
            bindings = {pc = {KeyCode.H}, console = {KeyCode.ButtonB}},
        },
        heliyoke = {ident = "Toggle Yoke Mode", bindings = {pc = {KeyCode.Y}, console = {}}},
        helifreelook = {
            ident = "Heli Free Look",
            recheck = true,
            bindings = {pc = {KeyCode.C}, console = {KeyCode.DPadDown}},
        },
        helicockpit = {
            ident = "Cockpit View (hold) / Scout",
            recheck = true,
            bindings = {pc = {KeyCode.V}, console = {KeyCode.DPadRight}},
        },
        helizoom = {
            ident = "Heli Zoom",
            recheck = true,
            bindings = {pc = {UserInputType.MouseButton2}, console = {KeyCode.ButtonL2}},
        },
    },
    drone = {
        launchdrone = {
            ident = "Launch Drone",
            bindings = {pc = {KeyCode.L}, console = {KeyCode.ButtonL3, KeyCode.ButtonR1}},
        },
        droneup = {
            ident = "Drone Ascend",
            bindings = {pc = {KeyCode.LeftShift}, console = {KeyCode.ButtonY}},
        },
        dronedown = {
            ident = "Drone Descend",
            bindings = {pc = {KeyCode.LeftControl}, console = {KeyCode.ButtonB}},
        },
    },
    weapons = {
        firesecondary = {
            ident = "Fire Secondary Gun(s)",
            recheck = true,
            bindings = {pc = {KeyCode.Space}, console = {KeyCode.ButtonL3, KeyCode.ButtonA}},
        },
        firerockets = {
            ident = "Fire Rocket(s)",
            recheck = true,
            bindings = {pc = {KeyCode.R}, console = {KeyCode.ButtonL3, KeyCode.ButtonY}},
        },
        fcs = {
            ident = "Toggle FCS",
            bindings = {pc = {KeyCode.H}, console = {KeyCode.ButtonL3, KeyCode.ButtonB}},
        },
        aim = {
            ident = "Toggle Main Sight",
            bindings = {pc = {KeyCode.LeftShift}, console = {KeyCode.ButtonL2}},
        },
        sightrangeup = {ident = "Increase Sight Range", bindings = {pc = {KeyCode.E}, console = {}}},
        sightrangedown = {ident = "Decrease Sight Range", bindings = {pc = {KeyCode.Q}, console = {}}},
        rangereset = {
            ident = "Zero Sighted Range",
            bindings = {pc = {KeyCode.X}, console = {KeyCode.ButtonX}},
        },
        smoke = {
            ident = "Launch Smoke",
            bindings = {pc = {KeyCode.G}, console = {KeyCode.ButtonR3}},
        },
        flare = {
            ident = "Launch Flare",
            bindings = {pc = {KeyCode.G}, console = {KeyCode.ButtonR3}},
        },
        gravitygunnormal = {
            ident = "Gravity Gun: Normal Grab",
            dev = true,
            bindings = {pc = {KeyCode.Comma}, console = {}},
        },
        gravitygunrigid = {
            ident = "Gravity Gun: Rigid Grab",
            dev = true,
            bindings = {pc = {KeyCode.Period}, console = {}},
        },
        gravitygunrotate = {
            ident = "Gravity Gun: Rotate Grab",
            dev = true,
            bindings = {pc = {KeyCode.Quote}, console = {}},
        },
    },
    sensors = {
        deployradar = {
            ident = "Deploy/Stow Radar",
            recheck = true,
            consoleadded = true,
            bindings = {
                pc = {KeyCode.LeftControl, KeyCode.R},
                console = {KeyCode.ButtonA, KeyCode.ButtonB},
            },
        },
        radarlock = {ident = "Radar Lock", bindings = {pc = {KeyCode.T}, console = {KeyCode.ButtonA}}},
        cycleradarlock = {
            ident = "Cycle Radar Lock",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.T}, console = {}},
        },
        radarrangeup = {
            ident = "Increase Radar Range",
            consoleadded = true,
            bindings = {
                pc = {KeyCode.RightBracket},
                console = {KeyCode.ButtonL3, KeyCode.ButtonR3},
            },
        },
        radarrangedown = {
            ident = "Decrease Radar Range",
            consoleadded = true,
            bindings = {
                pc = {KeyCode.LeftBracket},
                console = {KeyCode.ButtonL3, KeyCode.ButtonL2},
            },
        },
        irsttrack = {ident = "IRST Track", bindings = {pc = {KeyCode.T}, console = {KeyCode.ButtonA}}},
        thermals = {
            ident = "Toggle Thermals",
            recheck = true,
            bindings = {pc = {KeyCode.N}, console = {KeyCode.ButtonL3, KeyCode.ButtonL1}},
        },
        nightvision = {
            ident = "Toggle Night Vision",
            recheck = true,
            bindings = {pc = {KeyCode.N}, console = {KeyCode.ButtonL3, KeyCode.ButtonL1}},
        },
        rangefind = {
            ident = "Rangefind",
            bindings = {pc = {UserInputType.MouseButton2}, console = {KeyCode.ButtonL3}},
        },
        scout = {
            ident = "Scout Target",
            bindings = {pc = {KeyCode.V}, console = {KeyCode.ButtonA, KeyCode.DPadLeft}},
        },
    },
    view = {
        vehiclezoom = {ident = "Camera Zoom", bindings = {pc = {KeyCode.Z}, console = {}}},
        binos = {
            ident = "Toggle Binos",
            recheck = true,
            bindings = {pc = {KeyCode.B}, console = {KeyCode.ButtonB}},
        },
        xray = {
            ident = "Toggle X-Ray",
            recheck = true,
            bindings = {pc = {KeyCode.X}, console = {KeyCode.ButtonX}},
        },
        unlockcamera = {
            ident = "Unlock Camera",
            recheck = true,
            bindings = {pc = {KeyCode.C}, console = {KeyCode.DPadDown}},
        },
        fixedcameratoggle = {
            ident = "Toggle Fixed Camera",
            recheck = true,
            bindings = {pc = {KeyCode.LeftControl, KeyCode.C}, console = {}},
        },
        hidebar = {ident = "Toggle Bottom Bar", bindings = {pc = {KeyCode.Minus}, console = {}}},
    },
    building = {
        structurebartoggle = {
            ident = "Toggle Structure Bar",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.Three}, console = {}},
        },
        buildcursor = {ident = "Toggle Build Cursor", bindings = {pc = {}, console = {KeyCode.DPadUp}}},
        snappingtoggle = {
            ident = "Toggle Snapping",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.Seven}, console = {}},
        },
        structuredeletemode = {
            ident = "Remove Structures",
            bindings = {pc = {KeyCode.LeftAlt, KeyCode.D}, console = {}},
        },
        structurerotatemode = {
            ident = "Rotate Structures",
            bindings = {pc = {KeyCode.LeftAlt, KeyCode.C}, console = {}},
        },
        structuremovemode = {
            ident = "Move Structures",
            bindings = {pc = {KeyCode.LeftAlt, KeyCode.M}, console = {}},
        },
        placeHealthCrate = {
            ident = "Place Health Crate",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.One}, console = {}},
        },
        placeAmmoCrate = {
            ident = "Place Ammo Crate",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.Two}, console = {}},
        },
        placeTankTrap = {
            ident = "Place Tank Trap",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.Four}, console = {}},
        },
        placeSmallBarricade = {
            ident = "Place Barricade",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.Five}, console = {}},
        },
        placeWall = {
            ident = "Place Wall",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.Six}, console = {}},
        },
        place67Wall = {
            ident = "Place 67 Wall",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.Eight}, console = {}},
        },
        placePlatform = {
            ident = "Place Platform",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.Nine}, console = {}},
        },
        placeRamp = {
            ident = "Place Ramp",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.Zero}, console = {}},
        },
        placeLargePlatform = {ident = "Place Large Platform", bindings = {pc = {}, console = {}}},
        placeLargeRamp = {ident = "Place Large Ramp", bindings = {pc = {}, console = {}}},
        placeTallRamp = {ident = "Place Tall Ramp", bindings = {pc = {}, console = {}}},
        placeLargeRampCorner = {ident = "Place Large Ramp Corner", bindings = {pc = {}, console = {}}},
        placeTallRampCorner = {ident = "Place Tall Ramp Corner", bindings = {pc = {}, console = {}}},
        placeTallRampInnerCorner = {ident = "Place Tall Ramp Inner Corner", bindings = {pc = {}, console = {}}},
        placeLargeRampEdge = {ident = "Place Large Ramp Edge", bindings = {pc = {}, console = {}}},
        placeLargeRampEdge2 = {ident = "Place Large Ramp Edge 2", bindings = {pc = {}, console = {}}},
        placeTallRampEdge = {ident = "Place Tall Ramp Edge", bindings = {pc = {}, console = {}}},
        placeTallRampEdge2 = {ident = "Place Tall Ramp Edge 2", bindings = {pc = {}, console = {}}},
        placeFloorCorner = {ident = "Place Floor Corner", bindings = {pc = {}, console = {}}},
        placeTurret = {ident = "Place Turret (dev)", hidden = true, bindings = {pc = {}, console = {}}},
    },
    utility = {
        quickdeploy = {
            ident = "Deploy (spawn menu)",
            persist = true,
            bindings = {pc = {KeyCode.Space}, console = {KeyCode.ButtonX}},
        },
        voteskip = {
            ident = "Vote to Skip Wave",
            persist = true,
            bindings = {pc = {}, console = {KeyCode.ButtonL3, KeyCode.DPadUp}},
        },
        togglequickchat = {
            ident = "Quick Chat",
            bindings = {pc = {KeyCode.Y}, console = {KeyCode.DPadDown, KeyCode.ButtonY}},
        },
        minimap = {ident = "Expand Map", recheck = true, bindings = {pc = {KeyCode.M}, console = {}}},
        teamping = {
            ident = "Team Ping",
            bindings = {
                pc = {UserInputType.MouseButton3},
                console = {KeyCode.ButtonY, KeyCode.ButtonL3},
            },
        },
        repair = {ident = "Repair", bindings = {pc = {KeyCode.F}, console = {KeyCode.ButtonX}}},
        extinguish = {
            ident = "Extinguish Fire",
            bindings = {pc = {KeyCode.Six}, console = {KeyCode.ButtonX}},
        },
        deploything = {
            ident = "Deploy/Stow",
            recheck = true,
            consoleadded = true,
            bindings = {
                pc = {KeyCode.LeftControl, KeyCode.G},
                console = {KeyCode.ButtonA, KeyCode.ButtonL2},
            },
        },
        functionmenu = {
            ident = "Function Menu",
            bindings = {pc = {KeyCode.LeftControl, KeyCode.Q}, console = {}},
        },
    },
}