-- Script path: game:GetService("CorePackages").Packages._Index.Shared.Shared["ConsolePatchingDev.roblox"]
-- Decompile time: 1.40 ms

local Parent_2 = script.Parent.Parent
local ReactGlobals = require(Parent_2.ReactGlobals)
local console = require(script.Parent.console)
local u11 = 0
local u12 = nil
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = nil

local function u19() -- Line: 34
end

return {
    disabledLog = u19,
    disableLogs = function()
        -- Line: 43
        -- upvalues: ReactGlobals (val), u11 (ref), u12 (ref), console (val), u13 (ref), u14 (ref), u15 (ref), u16 (ref)
        -- upvalues: u17 (ref), u18 (ref), u19 (val)
        if ReactGlobals.__DEV__ then
            if u11 == 0 then
                u12 = console.log
                u13 = console.info
                u14 = console.warn
                u15 = console.error
                u16 = console.group
                u17 = console.groupCollapsed
                u18 = console.groupEnd
                console.info = u19
                console.log = u19
                console.warn = u19
                console.error = u19
                console.group = u19
                console.groupCollapsed = u19
                console.groupEnd = u19
            end

            u11 = u11 + 1
        end
    end,
    reenableLogs = function()
        -- Line: 67
        -- upvalues: ReactGlobals (val), u11 (ref), console (val), u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref)
        -- upvalues: u17 (ref), u18 (ref)
        if ReactGlobals.__DEV__ then
            u11 = u11 - 1

            if u11 == 0 then
                console.log = u12
                console.info = u13
                console.warn = u14
                console.error = u15
                console.group = u16
                console.groupCollapsed = u17
                console.groupEnd = u18
            end

            if u11 < 0 then
                console.error("disabledDepth fell below zero. This is a bug in React. Please file an issue.")
            end
        end
    end,
}