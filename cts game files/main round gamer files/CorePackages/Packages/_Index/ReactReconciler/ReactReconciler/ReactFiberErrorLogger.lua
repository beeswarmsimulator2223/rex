-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.ReactFiberErrorLogger
-- Decompile time: 3.69 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local inspect = LuauPolyfill.util.inspect
local setTimeout = LuauPolyfill.setTimeout
local Shared = require(Parent.Shared)
local console = Shared.console
local errorToString = Shared.errorToString

require(script.Parent.ReactInternalTypes)
require(script.Parent.ReactCapturedValue)

local showErrorDialog = require(script.Parent.ReactFiberErrorDialog).showErrorDialog
local ClassComponent = require(script.Parent.ReactWorkTags).ClassComponent
local getComponentName = (require(Parent.Shared)).getComponentName

return {
    logCapturedError = function(a1, a2)
        -- Line: 34
        -- upvalues: showErrorDialog (val), ReactGlobals (val), ClassComponent (val), console (val)
        -- upvalues: getComponentName (val), inspect (val), setTimeout (val), errorToString (val)
        local success, err = pcall(function()
            -- Line: 35
            -- upvalues: showErrorDialog (upval), a1 (val), a2 (val), ReactGlobals (upval), ClassComponent (upval)
            -- upvalues: console (upval), getComponentName (upval), inspect (upval)
            if showErrorDialog(a1, a2) == false then
                return nil
            end

            local value = a2.value

            if not ReactGlobals.__DEV__ then
                console.error(inspect(value))
                return nil
            end

            local source = a2.source
            local stack = a2.stack

            if value ~= nil and value._suppressLogging then
                if a1.tag == ClassComponent then
                    return
                end

                console.error(value)
            end

            local v1 = if source == nil then nil else getComponentName(source.type)
            local v2 = if not v1 then
                "The above error occurred in one of your React components:"
            else
                "The above error occurred in the <" .. (tostring(v1)) .. "> component:"
            local v3 = getComponentName(a1.type)
            local v4 = v2
                .. "\n"
                    .. (stack or "")
                        .. "\n\n"
                            .. (if not v3 then
                                "Consider adding an error boundary to your tree to customize error handling behavior.\nVisit https://reactjs.org/link/error-boundaries to learn more about error boundaries."
                            else
                                "React will try to recreate this component tree from scratch "
                                    .. "using the error boundary you provided, " .. v3 .. ".")

            console.error(v4)

            return nil
        end)

        if not success then
            warn("failed to error with error: " .. inspect(err))

            setTimeout(function() -- Line: 126; upvalues: errorToString (upval), err (val)
                error(errorToString(err))
            end)
        end
    end,
}