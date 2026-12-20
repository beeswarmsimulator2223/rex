-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.NotesDockRunner
-- Decompile time: 1.41 ms

local err, success
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local NotesDock = require(ReplicatedStorage:WaitForChild("NotesDock"))
local v1 = false

while true do
    success, err = pcall(function() -- Line: 9; upvalues: NotesDock (val)
        NotesDock.place(NotesDock.line())
    end)

    if not success and not v1 then
        v1 = true
        warn("[NotesDock] " .. tostring(err))
    end

    task.wait(0.5)
end