-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.Logging
-- Decompile time: 2.87 ms

game:DefineFastFlag("LoggingRethrowUsingError", false)

local function GetFFlagLoggingRethrowUsingError() -- Line: 8
    return game:GetFastFlag("LoggingRethrowUsingError")
end

local u7 = true
local u8 = {}

local function createLogInfo() -- Line: 15
    local v1 = {warnings = {}}
    local v2 = {
        __tostring = function(a1) -- Line: 21
            return ("LogInfo\n\tWarnings (%d):\n\t\t%s"):format(#a1.warnings, (table.concat(a1.warnings, "\n\t\t")))
        end,
    }

    setmetatable(v1, v2)

    return v1
end

return {
    capture = function(a1) -- Line: 31; upvalues: createLogInfo (val), u7 (ref), u8 (val)
        local v1 = createLogInfo()
        local v2 = u7
        u7 = false
        u8[v1] = true
        local success, err = pcall(a1)
        u8[v1] = nil
        u7 = v2

        if not game:GetFastFlag("LoggingRethrowUsingError") then
            assert(success, err)
            return v1
        end

        if success then
            return v1
        end

        error(err)

        return v1
    end,
    warn = function(a1) -- Line: 54; upvalues: u8 (val), u7 (ref)
        for k in pairs(u8) do
            table.insert(k.warnings, a1)
        end

        if u7 then
            warn(a1)
        end
    end,
}