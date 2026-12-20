-- Script path: game:GetService("CorePackages").Packages._Index["Otter-31ab8d40-1.3.7"].Otter
-- Decompile time: 0.77 ms

local createGroupMotor = require(script.createGroupMotor)
local createSingleMotor = require(script.createSingleMotor)
local ease = require(script.ease)
local spring = require(script.spring)
local instant = require(script.instant)

require(script.types)

return {
    createGroupMotor = createGroupMotor,
    createSingleMotor = createSingleMotor,
    ease = ease,
    spring = spring,
    instant = instant,
    __devAnimationStepSignal = require(script.AnimationStepSignal),
}