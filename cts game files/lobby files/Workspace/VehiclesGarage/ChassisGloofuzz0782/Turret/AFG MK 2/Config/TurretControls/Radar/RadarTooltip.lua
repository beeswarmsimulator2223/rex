-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Turret["AFG MK 2"].Config.TurretControls.Radar.RadarTooltip
-- Decompile time: 4.97 ms

local u0 = {}
local u1 = {
    ADV = {
        full = "Advanced Radar",
        desc = "Enhanced mode that shows target altitude and improves detection accuracy.",
    },
    DL = {
        full = "Datalink",
        desc = "Receives live target data from friendly vehicles on the same team network.",
    },
    TWS = {
        full = "Track While Scan",
        desc = "Tracks multiple targets at once without fully locking onto any single one.",
    },
    STT = {
        full = "Single Target Track",
        desc = "Locks all radar power onto one target for the most accurate missile guidance.",
    },
    MTI = {
        full = "Moving Target Indicator",
        desc = "Hides stationary clutter. Only shows targets moving within the speed gate.",
    },
    PPI = {
        full = "Plan Position Indicator",
        desc = "Bird's-eye radar view. Distance shown by ring, direction shown by angle.",
    },
    BSCOPE = {full = "B-Scope", desc = "Flat radar view. Left-right is direction, up-down is distance."},
    HDG = {full = "Heading", desc = "The direction your camera is facing. 000 is north, 090 is east."},
    AZ = {
        full = "Azimuth Coverage",
        desc = "How wide the radar scans left and right. Targets outside this cone are invisible.",
    },
}
u1.R = {
    full = "Range",
    descFn = function() -- Line: 13
        local getKeybind = _G.getKeybind
        return (("How far the radar can see. Press %* to zoom in and %* to zoom out."):format(getKeybind and getKeybind("radarrangedown") or "[", getKeybind and getKeybind("radarrangeup") or "]"))
    end,
}
u1.RCS = {
    full = "Radar Cross Section",
    desc = "How easy a target is to detect. Smaller aircraft or angled surfaces reduce RCS.",
}
u1.LOS = {
    full = "Line of Sight",
    desc = "The radar needs a clear path to see a target. Terrain and buildings block it.",
}
u1.CHAFF = {full = "Chaff", desc = "Clouds of metal strips fired to confuse radar and break missile locks."}
u1.JAM = {full = "Jamming", desc = "An enemy is broadcasting interference to disrupt your radar picture."}
u1.THREAT = {
    full = "Threat Detection",
    desc = "Highlights incoming missiles and projectiles heading toward you on the radar scope.",
}

function u0.getDefinition(a1) -- Line: 26; upvalues: u1 (val)
    local v1 = u1[a1:upper()]

    if not v1 then
        return nil
    end

    if v1.descFn then
        return {full = v1.full, desc = v1.descFn()}
    end

    return v1
end

function u0.buildTooltip(a1, a2) -- Line: 35
    local Frame = Instance.new("Frame")
    Frame.Name = "RadarTooltip"
    Frame.Size = UDim2.fromOffset(220, 64)
    Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Frame.BackgroundTransparency = 0.4
    Frame.BorderSizePixel = 0
    Frame.Visible = false
    Frame.ZIndex = a2 or 50
    Frame.Parent = a1
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "Title"
    TextLabel.Size = UDim2.new(1, -12, 0, 22)
    TextLabel.Position = UDim2.fromOffset(8, 6)
    TextLabel.BackgroundTransparency = 1
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Font = Enum.Font.GothamBold
    TextLabel.TextSize = 13
    TextLabel.ZIndex = Frame.ZIndex + 1
    TextLabel.Parent = Frame
    local TextLabel_2 = Instance.new("TextLabel")
    TextLabel_2.Name = "Body"
    TextLabel_2.Size = UDim2.new(1, -12, 0, 34)
    TextLabel_2.Position = UDim2.fromOffset(8, 26)
    TextLabel_2.BackgroundTransparency = 1
    TextLabel_2.TextColor3 = Color3.fromRGB(255, 255, 255)
    TextLabel_2.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel_2.TextYAlignment = Enum.TextYAlignment.Top
    TextLabel_2.Font = Enum.Font.Gotham
    TextLabel_2.TextSize = 11
    TextLabel_2.TextWrapped = true
    TextLabel_2.RichText = true
    TextLabel_2.ZIndex = Frame.ZIndex + 1
    TextLabel_2.Parent = Frame

    return Frame
end

function u0.attachToLabel(a1, a2, a3) -- Line: 76; upvalues: u0 (val)
    local u6 = u0.getDefinition(a2)

    if not u6 then
        return
    end

    a1.MouseEnter:Connect(function() -- Line: 80; upvalues: a3 (val), u6 (val), a1 (val)
        local v1
        a3.Title.Text = u6.full
        a3.Body.Text = u6.desc
        a3.Size = UDim2.fromOffset(220, if not (140 < #u6.desc * 6.5) then 64 else 80)
        local AbsolutePosition = a1.AbsolutePosition
        local AbsoluteSize = a1.AbsoluteSize
        local AbsolutePosition_2 = a3.Parent.AbsolutePosition
        local v2 = AbsolutePosition.X - AbsolutePosition_2.X + AbsoluteSize.X / 2 - 110
        local v3 = AbsolutePosition.Y - AbsolutePosition_2.Y - v1 - 6
        v2 = math.clamp(v2, 4, (math.max(4, a3.Parent.AbsoluteSize.X - 224)))
        v3 = math.max(v3, 4)
        a3.Position = UDim2.fromOffset(v2, v3)
        a3.Visible = true
    end)

    a1.MouseLeave:Connect(function() -- Line: 101; upvalues: a3 (val)
        a3.Visible = false
    end)
end

return u0