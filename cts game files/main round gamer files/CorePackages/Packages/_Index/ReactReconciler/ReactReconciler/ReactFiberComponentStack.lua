-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler.ReactFiberComponentStack
-- Decompile time: 2.91 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)

require(Parent.LuauPolyfill)
require(script.Parent.ReactInternalTypes)

local ReactWorkTags = require(script.Parent.ReactWorkTags)
local HostComponent = ReactWorkTags.HostComponent
local LazyComponent = ReactWorkTags.LazyComponent
local SuspenseComponent = ReactWorkTags.SuspenseComponent
local SuspenseListComponent = ReactWorkTags.SuspenseListComponent
local FunctionComponent = ReactWorkTags.FunctionComponent
local IndeterminateComponent = ReactWorkTags.IndeterminateComponent
local ForwardRef = ReactWorkTags.ForwardRef
local SimpleMemoComponent = ReactWorkTags.SimpleMemoComponent
local ClassComponent = ReactWorkTags.ClassComponent
local ReactComponentStackFrame = require(Parent.Shared).ReactComponentStackFrame
local describeBuiltInComponentFrame = ReactComponentStackFrame.describeBuiltInComponentFrame
local describeFunctionComponentFrame = ReactComponentStackFrame.describeFunctionComponentFrame
local describeClassComponentFrame = ReactComponentStackFrame.describeClassComponentFrame

local function describeFiber(a1)
    -- Line: 39
    -- upvalues: ReactGlobals (val), HostComponent (val), describeBuiltInComponentFrame (val), LazyComponent (val)
    -- upvalues: SuspenseComponent (val), SuspenseListComponent (val), FunctionComponent (val)
    -- upvalues: IndeterminateComponent (val), SimpleMemoComponent (val), describeFunctionComponentFrame (val)
    -- upvalues: ForwardRef (val), ClassComponent (val), describeClassComponentFrame (val)
    local type = nil

    if ReactGlobals.__DEV__ then
        local _debugOwner = a1._debugOwner

        if _debugOwner then
            type = _debugOwner.type
        end
    end

    local _debugSource = nil

    if ReactGlobals.__DEV__ then
        _debugSource = a1._debugSource
    end

    if a1.tag == HostComponent then
        return describeBuiltInComponentFrame(a1.type, _debugSource, type)
    end

    if a1.tag == LazyComponent then
        return describeBuiltInComponentFrame("Lazy", _debugSource, type)
    end

    if a1.tag == SuspenseComponent then
        return describeBuiltInComponentFrame("Suspense", _debugSource, type)
    end

    if a1.tag == SuspenseListComponent then
        return describeBuiltInComponentFrame("SuspenseList", _debugSource, type)
    end

    if a1.tag ~= FunctionComponent
        and a1.tag ~= IndeterminateComponent
        and a1.tag ~= SimpleMemoComponent then
        if a1.tag == ForwardRef then
            return describeFunctionComponentFrame(a1.type.render, _debugSource, type)
        end

        if a1.tag == ClassComponent then
            return describeClassComponentFrame(a1.type, _debugSource, type)
        end

        return ""
    end

    return describeFunctionComponentFrame(a1.type, _debugSource, type)
end

return {
    getStackByFiberInDevAndProd = function(a1) -- Line: 77; upvalues: describeFiber (val)
        local success, err = pcall(function() -- Line: 78; upvalues: a1 (val), describeFiber (upval)
            local v1 = ""
            local return_ = a1

            repeat
                v1 = v1 .. describeFiber(return_)
                return_ = return_.return_
            until return_ == nil

            return v1
        end)

        if success then
            return err
        end

        if typeof(err) == "table" and err.message and err.stack then
            return "\nError generating stack: " .. err.message .. "\n" .. tostring(err.stack)
        end

        return "\nError generating stack: " .. tostring(err)
    end,
}