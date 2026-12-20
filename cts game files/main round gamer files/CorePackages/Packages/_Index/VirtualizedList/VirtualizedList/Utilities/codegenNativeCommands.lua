-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Utilities.codegenNativeCommands
-- Decompile time: 1.78 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.LuauPolyfill)

local function u7(...) -- Line: 18
    error("Not implemented. Dependencies used upstream aren't implemented")
end

return {
    default = function(a1) -- Line: 31; upvalues: u7 (val)
        local v1 = {}

        for i, v in ipairs(a1.supportedCommands) do
            v1[v] = function(a1, ...) -- Line: 35; upvalues: u7 (upval), v (val)
                u7(a1, v, ...)
            end
        end

        return v1
    end,
}