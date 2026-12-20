-- Script path: game:GetService("ReplicatedStorage").PlaneHi.Lighting
-- Decompile time: 8.42 ms

local u0 = {}
u0.__index = u0
local heli_lights = game:GetService("ReplicatedStorage"):WaitForChild("heli_lights")

function u0.new(a1, a2, a3) -- Line: 7; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.model = a1
    v1.config = a2
    v1.heliModules = a3
    v1.DEFAULT_STROBE_INTERVAL = a2.STROBE_INTERVAL or 1.2
    v1.DEFAULT_STROBE_DURATION = a2.STROBE_FLASH_DURATION or 0.1
    v1.BEACON_PULSE_SPEED = a2.BEACON_PULSE_SPEED or 2
    v1.STROBE_COLLECTIVE_THRESHOLD = 0.15
    v1.LANDING_LIGHT_COLLECTIVE_THRESHOLD = 0.1
    v1.LANDING_LIGHT_OFF_FT = a2.LANDING_LIGHT_OFF_FT or 10000
    v1.LANDING_LIGHT_REARM_FT = v1.LANDING_LIGHT_OFF_FT - 200
    v1.navLightsEnabled = false
    v1.strobesEnabled = false
    v1.landingLightsEnabled = false
    v1.autoMode = true
    v1.engineWasRunning = false
    v1.strobesAutoEnabled = false
    v1.landingAutoEnabled = false
    v1.strobeTimer = 0
    v1.beaconTimer = 0
    v1.rpm = 0
    v1._lastReplicatedState = {}

    return v1
end

function u0:_ReplicateState() -- Line: 44; upvalues: heli_lights (val)
    local v1 = {
        nav = self.navLightsEnabled,
        strobes = self.strobesEnabled,
        landing = self.landingLightsEnabled,
        strobeTimer = self.strobeTimer,
    }
    local v2 = os.clock()
    local _lastReplicatedState = self._lastReplicatedState

    if v1.nav == _lastReplicatedState.nav
        and v1.strobes == _lastReplicatedState.strobes
        and v1.landing == _lastReplicatedState.landing
        and v2 - (self._lastSentAt or 0) < 2 then
        return
    end

    self._lastSentAt = v2
    self._lastReplicatedState = v1

    heli_lights:FireServer(v1)
end

function u0:SetNavLights(a2) -- Line: 70
    self.navLightsEnabled = a2

    if not a2 and self.strobesEnabled then
        self:SetStrobes(false)
    end

    self:_ReplicateState()
end

function u0:SetStrobes(a2) -- Line: 80
    if a2 and not self.navLightsEnabled then
        return
    end

    self.strobesEnabled = a2
    self:_ReplicateState()
end

function u0:SetLandingLights(a2) -- Line: 89
    self.landingLightsEnabled = a2
    self:_ReplicateState()
end

function u0:UpdateStrobes(a2) -- Line: 94
    if self.strobesEnabled and self.navLightsEnabled then
        self.strobeTimer = self.strobeTimer + a2
    end
end

function u0:UpdateBeacons(a2) -- Line: 102
    if not self.navLightsEnabled and self.rpm <= 0 then
        return
    end

    self.beaconTimer = self.beaconTimer + a2
end

function u0.Update(a1, a2, a3, a4, a5, a6, a7) -- Line: 114
    debug.profilebegin("Plane.Lighting:Update")

    a1.rpm = a5 or 0

    if a1.autoMode then
        a1:UpdateAutomaticLights(a3, a4, a6, a7)
    end

    a1:UpdateStrobes(a2)
    a1:UpdateBeacons(a2)

    if a1._lastReplicatedState then
        a1:_ReplicateState()
    end

    debug.profileend()
end

function u0:_updateLandingDemand(a2) -- Line: 160
    local v1 = a2.altitudeFt or 0
    local _landAbove = self._landAbove

    if _landAbove == nil then
        _landAbove = self.LANDING_LIGHT_OFF_FT < v1
    elseif not _landAbove then
        if not _landAbove and self.LANDING_LIGHT_OFF_FT < v1 then
            _landAbove = true
        end
    elseif v1 < self.LANDING_LIGHT_REARM_FT then
        _landAbove = false
    elseif not _landAbove and self.LANDING_LIGHT_OFF_FT < v1 then
        _landAbove = true
    end

    v1 = a2.gearDown == true
    local _landWant = self._landWant

    if _landWant ~= nil then
        if v1 and not self._landGearWas then
            _landWant = true
        end

        if _landAbove and not self._landAbove then
            _landWant = false
        end
    else
        _landWant = v1 and not _landAbove
    end

    self._landAbove = _landAbove
    self._landGearWas = v1

    if _landWant ~= self._landWant then
        self:SetLandingLights(_landWant)

        self._landWant = _landWant
    end
end

function u0:UpdateAutomaticLights(a2, a3, a4, a5) -- Line: 189
    local v1 = a3 or 0
    local v2 = a2 or false

    if not v2 then
        if not v2 and self.engineWasRunning then
            self:SetNavLights(false)
            self:SetStrobes(false)
            self:SetLandingLights(false)

            self.strobesAutoEnabled = false
            self.landingAutoEnabled = false
            self._landWant = nil
        end
    elseif not self.engineWasRunning then
        self:SetNavLights(true)
    elseif not v2 and self.engineWasRunning then
        self:SetNavLights(false)
        self:SetStrobes(false)
        self:SetLandingLights(false)

        self.strobesAutoEnabled = false
        self.landingAutoEnabled = false
        self._landWant = nil
    end

    self.engineWasRunning = v2

    if not v2 then
        return
    end

    if a4 == nil then
        if self.STROBE_COLLECTIVE_THRESHOLD <= v1 and not self.strobesAutoEnabled then
            self:SetStrobes(true)

            self.strobesAutoEnabled = true
        end
    elseif a4 ~= self.strobesAutoEnabled then
        self:SetStrobes(a4)

        self.strobesAutoEnabled = a4
    end

    if a5 then
        self:_updateLandingDemand(a5)
        return
    end

    if self.LANDING_LIGHT_COLLECTIVE_THRESHOLD <= v1 and not self.landingAutoEnabled then
        self:SetLandingLights(true)

        self.landingAutoEnabled = true
    end
end

function u0.ToggleNavLights(a1) -- Line: 234
    a1:SetNavLights(not a1.navLightsEnabled)
end

function u0.ToggleStrobes(a1) -- Line: 241
    a1:SetStrobes(not a1.strobesEnabled)

    if a1.autoMode then
        a1.strobesAutoEnabled = a1.strobesEnabled
    end
end

function u0.ToggleLandingLights(a1) -- Line: 249
    a1:SetLandingLights(not a1.landingLightsEnabled)

    if a1.autoMode then
        a1.landingAutoEnabled = a1.landingLightsEnabled
    end
end

function u0:SetAutoMode(a2) -- Line: 257
    self.autoMode = a2
end

function u0.ToggleAutoMode(a1) -- Line: 262
    a1:SetAutoMode(not a1.autoMode)
end

function u0.IsAutoMode(a1) -- Line: 266
    return a1.autoMode
end

function u0.IsNavLightsEnabled(a1) -- Line: 270
    return a1.navLightsEnabled
end

function u0.IsStrobesEnabled(a1) -- Line: 274
    return a1.strobesEnabled
end

function u0.IsLandingLightsEnabled(a1) -- Line: 278
    return a1.landingLightsEnabled
end

return u0