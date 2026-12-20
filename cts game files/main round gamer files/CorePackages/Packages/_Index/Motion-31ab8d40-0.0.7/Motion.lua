-- Script path: game:GetService("CorePackages").Packages._Index["Motion-31ab8d40-0.0.7"].Motion
-- Decompile time: 0.58 ms

local Motion = require(script.Motion)
local useMotion = require(script.Utility.useMotion)
local AnimatePresence = require(script.AnimatePresence.AnimatePresence)
local usePresence = require(script.AnimatePresence.usePresence)

require(script.Types)

return {
    createState = Motion.createState,
    animate = Motion.animate,
    transition = Motion.transition,
    useMotion = useMotion,
    usePresence = usePresence,
    AnimatePresence = AnimatePresence,
    TransitionPreset = require(script.Enums.TransitionPreset),
}