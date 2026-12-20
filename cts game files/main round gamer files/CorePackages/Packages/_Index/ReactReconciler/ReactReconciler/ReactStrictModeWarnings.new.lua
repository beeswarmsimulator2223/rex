-- Script path: game:GetService("CorePackages").Packages._Index.ReactReconciler.ReactReconciler["ReactStrictModeWarnings.new"]
-- Decompile time: 9.72 ms

local Parent = script.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local console = require(Parent.Shared).console

require(script.Parent.ReactInternalTypes)

local ReactCurrentFiber = require(script.Parent.ReactCurrentFiber)
local resetCurrentFiber = ReactCurrentFiber.resetCurrentFiber
local setCurrentFiber = ReactCurrentFiber.setCurrentFiber
local getComponentName = require(Parent.Shared).getComponentName
local StrictMode = require(script.Parent.ReactTypeOfMode).StrictMode
local v1 = {
    recordUnsafeLifecycleWarnings = function(a1, a2) -- Line: 32
    end,
    flushPendingUnsafeLifecycleWarnings = function() -- Line: 33
    end,
    recordLegacyContextWarning = function(a1, a2) -- Line: 34
    end,
    flushLegacyContextWarning = function() -- Line: 35
    end,
    discardPendingWarnings = function() -- Line: 36
    end,
}

if ReactGlobals.__DEV__ then
    local function v2(a1) -- Line: 40; upvalues: StrictMode (val)
        local v1 = nil
        local return_ = a1

        while return_ ~= nil do
            if bit32.band(return_.mode, StrictMode) ~= 0 then
                v1 = return_
            end

            return_ = return_.return_
        end

        return v1
    end

    local function u40(a1) -- Line: 55
        local v1 = {}

        for i, j in a1 do
            table.insert(v1, i)
        end

        table.sort(v1)

        return table.concat(v1, ", ")
    end

    local u41 = {}
    local u42 = {}
    local u43 = {}
    local u44 = {}
    local u45 = {}
    local u46 = {}
    local u47 = {}

    function v1.recordUnsafeLifecycleWarnings(a1, a2)
        -- Line: 74
        -- upvalues: u47 (val), u41 (val), StrictMode (val), u42 (val), u43 (val), u44 (val), u45 (val), u46 (val)
        if u47[a1.type] then
            return
        end

        if typeof(a2.componentWillMount) == "function" then
            table.insert(u41, a1)
        end

        if bit32.band(a1.mode, StrictMode) ~= 0
            and typeof(a2.UNSAFE_componentWillMount) == "function" then
            table.insert(u42, a1)
        end

        if typeof(a2.componentWillReceiveProps) == "function" then
            table.insert(u43, a1)
        end

        if bit32.band(a1.mode, StrictMode) ~= 0
            and typeof(a2.UNSAFE_componentWillReceiveProps) == "function" then
            table.insert(u44, a1)
        end

        if typeof(a2.componentWillUpdate) == "function" then
            table.insert(u45, a1)
        end

        if bit32.band(a1.mode, StrictMode) ~= 0
            and typeof(a2.UNSAFE_componentWillUpdate) == "function" then
            table.insert(u46, a1)
        end
    end

    function v1.flushPendingUnsafeLifecycleWarnings()
        -- Line: 130
        -- upvalues: u41 (val), getComponentName (val), u47 (val), u42 (val), u43 (val), u44 (val), u45 (val), u46 (val)
        -- upvalues: u40 (val), console (val)
        local v1 = {}

        if #u41 > 0 then
            for i, j in u41 do
                v1[getComponentName(j.type) or "Component"] = true
                u47[j.type] = true
            end

            table.clear(u41)
        end

        local v2 = {}

        if #u42 > 0 then
            for k, n in u42 do
                v2[getComponentName(n.type) or "Component"] = true
                u47[n.type] = true
            end

            table.clear(u42)
        end

        local v3 = {}

        if #u43 > 0 then
            for m, i5 in u43 do
                v3[getComponentName(i5.type) or "Component"] = true
                u47[i5.type] = true
            end

            table.clear(u43)
        end

        local v4 = {}

        if #u44 > 0 then
            for i6, i7 in u44 do
                v4[getComponentName(i7.type) or "Component"] = true
                u47[i7.type] = true
            end

            table.clear(u44)
        end

        local v5 = {}

        if #u45 > 0 then
            for i8, i9 in u45 do
                v5[getComponentName(i9.type) or "Component"] = true
                u47[i9.type] = true
            end

            table.clear(u45)
        end

        local v6 = {}

        if #u46 > 0 then
            for i10, i11 in u46 do
                v6[getComponentName(i11.type) or "Component"] = true
                u47[i11.type] = true
            end

            table.clear(u46)
        end

        if next(v2) ~= nil then
            console.error("Using UNSAFE_componentWillMount in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move code with side effects to componentDidMount, and set initial state in the constructor.\n\nPlease update the following components: %s", (u40(v2)))
        end

        if next(v4) ~= nil then
            console.error("Using UNSAFE_componentWillReceiveProps in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* If you're updating state whenever props change, refactor your code to use memoization techniques or move it to static getDerivedStateFromProps. Learn more at: https://reactjs.org/link/derived-state\n\nPlease update the following components: %s", (u40(v4)))
        end

        if next(v6) ~= nil then
            console.error("Using UNSAFE_componentWillUpdate in strict mode is not recommended and may indicate bugs in your code. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n\nPlease update the following components: %s", (u40(v6)))
        end

        if next(v1) ~= nil then
            console.warn("componentWillMount has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move code with side effects to componentDidMount, and set initial state in the constructor.\n* Rename componentWillMount to UNSAFE_componentWillMount to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: %s", (u40(v1)))
        end

        if next(v3) ~= nil then
            console.warn("componentWillReceiveProps has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* If you're updating state whenever props change, refactor your code to use memoization techniques or move it to static getDerivedStateFromProps. Learn more at: https://reactjs.org/link/derived-state\n* Rename componentWillReceiveProps to UNSAFE_componentWillReceiveProps to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: %s", (u40(v3)))
        end

        if next(v5) ~= nil then
            console.warn("componentWillUpdate has been renamed, and is not recommended for use. See https://reactjs.org/link/unsafe-component-lifecycles for details.\n\n* Move data fetching code or side effects to componentDidUpdate.\n* Rename componentWillUpdate to UNSAFE_componentWillUpdate to suppress this warning in non-strict mode. In React 18.x, only the UNSAFE_ name will work.\n\nPlease update the following components: %s", (u40(v5)))
        end
    end

    local u50 = {}
    local u51 = {}

    function v1.recordLegacyContextWarning(a1, a2)
        -- Line: 303
        -- upvalues: StrictMode (val), console (val), u51 (val), u50 (val)
        local v1 = nil
        local return_ = a1
        local v2, v3 = a1, a2

        while return_ ~= nil do
            if bit32.band(return_.mode, StrictMode) ~= 0 then
                v1 = return_
            end

            return_ = return_.return_
        end

        if v1 == nil then
            console.error("Expected to find a StrictMode component in a strict mode tree. This error is likely caused by a bug in React. Please file an issue.")
            return
        end

        if u51[v2.type] then
            return
        end

        local v4 = u50[v1]

        if typeof(v2.type) ~= "function" then
            if v2.type.contextTypes ~= nil
                or v2.type.childContextTypes ~= nil
                or v3 ~= nil and typeof(v3.getChildContext) == "function" then
                if v4 == nil then
                    u50[v1] = {}
                end

                table.insert(v4, v2)
            end
        end
    end

    function v1.flushLegacyContextWarning()
        -- Line: 342
        -- upvalues: u50 (val), getComponentName (val), u51 (val), u40 (val), setCurrentFiber (val), console (val)
        -- upvalues: resetCurrentFiber (val)
        local err, success, v1
        local v2 = nil
        local v3 = nil

        for i, j in u50, v2, v3 do
            if #j == 0 then
                return
            end

            local u11 = j[1]
            v1 = {}

            for k, n in j do
                v1[getComponentName(n.type) or "Component"] = true
                u51[n.type] = true
            end

            local u26 = u40(v1)
            success, err = pcall(function()
                -- Line: 357
                -- upvalues: setCurrentFiber (upval), u11 (val), console (upval), u26 (val)
                setCurrentFiber(u11)
                console.error("Legacy context API has been detected within a strict-mode tree.\n\nThe old API will be supported in all 16.x releases, but applications using it should migrate to the new version.\n\nPlease update the following components: %s\n\nLearn more about this warning here: https://reactjs.org/link/legacy-context", u26)
            end)

            resetCurrentFiber()

            if not success then
                error(err)
            end
        end
    end

    function v1.discardPendingWarnings()
        -- Line: 378
        -- upvalues: u41 (val), u42 (val), u43 (val), u44 (val), u45 (val), u46 (val), u50 (val)
        table.clear(u41)
        table.clear(u42)
        table.clear(u43)
        table.clear(u44)
        table.clear(u45)
        table.clear(u46)
        table.clear(u50)
    end
end

return v1