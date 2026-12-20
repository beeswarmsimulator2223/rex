-- Script path: game:GetService("CorePackages").Packages._Index.ReactRoblox.ReactRoblox.client.ReactRobloxHostConfig
-- Decompile time: 9.67 ms

local function unimplemented(a1) -- Line: 13; types: a1: string
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. tostring(a1))
    error("FIXME (roblox): " .. a1 .. " is unimplemented", 2)
end

local CollectionService = game:GetService("CollectionService")
local Parent = script.Parent.Parent.Parent
local ReactGlobals = require(Parent.ReactGlobals)
local LuauPolyfill = require(Parent.LuauPolyfill)
local inspect = LuauPolyfill.util.inspect
local console = require(Parent.Shared).console
local Object = LuauPolyfill.Object
local setTimeout = LuauPolyfill.setTimeout
local clearTimeout = LuauPolyfill.clearTimeout

require(script.Parent["ReactRobloxHostTypes.roblox"])

local ReactRobloxComponentTree = require(script.Parent.ReactRobloxComponentTree)
local precacheFiberNode = ReactRobloxComponentTree.precacheFiberNode
local uncacheFiberNode = ReactRobloxComponentTree.uncacheFiberNode
local updateFiberProps = ReactRobloxComponentTree.updateFiberProps
local ReactRobloxComponent = require(script.Parent.ReactRobloxComponent)
local setInitialProperties = ReactRobloxComponent.setInitialProperties
local diffProperties = ReactRobloxComponent.diffProperties
local updateProperties = ReactRobloxComponent.updateProperties
local cleanupHostComponent = ReactRobloxComponent.cleanupHostComponent
local enableCreateEventHandleAPI = require(Parent.Shared).ReactFeatureFlags.enableCreateEventHandleAPI

local function recursivelyUncacheFiberNode(a1) -- Line: 206; upvalues: uncacheFiberNode (val)
    if typeof(a1) ~= "Instance" then
        return
    end

    uncacheFiberNode(a1)

    for i, j in a1:GetDescendants() do
        uncacheFiberNode(j)
    end
end

local u53 = {}

Object.assign(u53, require(Parent.Shared).ReactFiberHostConfig.WithNoPersistence)

function u53.getRootHostContext(a1) -- Line: 224
    return a1.ClassName
end

function u53.getChildHostContext(a1, a2, a3) -- Line: 262; types: a2: string
    return a1
end

function u53.getPublicInstance(a1) -- Line: 283; types: a1: userdata
    return a1
end

function u53.prepareForCommit(a1) -- Line: 287; upvalues: enableCreateEventHandleAPI (val)
    if enableCreateEventHandleAPI then
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
        print("UNIMPLEMENTED ERROR: " .. tostring("enableCreateEventHandleAPI"))
        error("FIXME (roblox): enableCreateEventHandleAPI is unimplemented", 2)
    end

    return nil
end

function u53.beforeActiveInstanceBlur() -- Line: 302; upvalues: enableCreateEventHandleAPI (val)
    if enableCreateEventHandleAPI then
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
        print("UNIMPLEMENTED ERROR: " .. tostring("enableCreateEventHandleAPI"))
        error("FIXME (roblox): enableCreateEventHandleAPI is unimplemented", 2)
    end
end

function u53.afterActiveInstanceBlur() -- Line: 311; upvalues: enableCreateEventHandleAPI (val)
    if enableCreateEventHandleAPI then
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
        print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
        print("UNIMPLEMENTED ERROR: " .. tostring("enableCreateEventHandleAPI"))
        error("FIXME (roblox): enableCreateEventHandleAPI is unimplemented", 2)
    end
end

function u53.resetAfterCommit(a1) -- Line: 320
end

function u53.createInstance(a1, a2, a3, a4, a5)
    -- Line: 328
    -- upvalues: precacheFiberNode (val), updateFiberProps (val)
    -- types: a1: string, a5: table
    local v1 = Instance.new(a1)

    if not a5.key then
        local return_ = a5.return_

        while return_ do
            if return_.key then
                v1.Name = return_.key
                break
            end

            return_ = return_.return_
        end
    else
        v1.Name = a5.key
    end

    precacheFiberNode(a5, v1)
    updateFiberProps(v1, a2)

    return v1
end

function u53.appendInitialChild(a1, a2) -- Line: 395; types: a1: userdata, a2: userdata
    a2.Parent = a1
end

function u53.finalizeInitialChildren(a1, a2, a3, a4, a5)
    -- Line: 400
    -- upvalues: setInitialProperties (val)
    -- types: a2: string
    setInitialProperties(a1, a2, a3, a4)
    return false
end

function u53.prepareUpdate(a1, a2, a3, a4, a5, a6)
    -- Line: 412
    -- upvalues: diffProperties (val)
    -- types: a1: userdata, a2: string
    return diffProperties(a1, a2, a3, a4, a5)
end

function u53.shouldSetTextContent(a1, a2) -- Line: 439; types: a1: string
    return false
end

function u53.createTextInstance(a1, a2, a3, a4) -- Line: 455; types: a1: string, a4: table
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. tostring("createTextInstance"))
    error("FIXME (roblox): createTextInstance is unimplemented", 2)

    return nil
end

u53.isPrimaryRenderer = true
u53.warnsIfNotActing = true
u53.scheduleTimeout = setTimeout
u53.cancelTimeout = clearTimeout
u53.noTimeout = -1
u53.supportsMutation = true
u53.supportsChildOrdering = false

function u53.commitMount(a1, a2, a3, a4) -- Line: 484; types: a1: userdata, a2: string, a4: table
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. tostring("commitMount"))
    error("FIXME (roblox): commitMount is unimplemented", 2)
end

function u53.commitUpdate(a1, a2, a3, a4, a5, a6)
    -- Line: 506
    -- upvalues: updateFiberProps (val), updateProperties (val)
    -- types: a1: userdata, a2: table, a3: string, a6: table
    updateFiberProps(a1, a5)
    updateProperties(a1, a2, a4)
end

local function checkTags(a1)
    -- Line: 535
    -- upvalues: console (val), inspect (val), CollectionService (val)
    -- types: a1: userdata
    if typeof(a1) ~= "Instance" then
        console.warn("Could not check tags on non-instance %s.", inspect(a1))
        return
    end

    if not a1:IsDescendantOf(game) and #CollectionService:GetTags(a1) > 0 then
        console.warn("Tags applied to orphaned %s \"%s\" cannot be accessed via CollectionService:GetTagged. If you're relying on tag behavior in a unit test, consider mounting your test root into the DataModel.", a1.ClassName, a1.Name)
    end
end

function u53.appendChild(a1, a2)
    -- Line: 554
    -- upvalues: ReactGlobals (val), checkTags (val)
    -- types: a1: userdata, a2: userdata
    a2.Parent = a1

    if ReactGlobals.__DEV__ then
        checkTags(a2)
    end
end

function u53.appendChildToContainer(a1, a2) -- Line: 563; upvalues: u53 (val); types: a2: userdata
    u53.appendChild(a1, a2)
end

function u53.insertBefore(a1, a2, a3)
    -- Line: 592
    -- upvalues: ReactGlobals (val), checkTags (val)
    -- types: a1: userdata, a2: userdata, a3: userdata
    a2.Parent = a1

    if ReactGlobals.__DEV__ then
        checkTags(a2)
    end
end

function u53.insertInContainerBefore(a1, a2, a3)
    -- Line: 605
    -- upvalues: u53 (val)
    -- types: a2: userdata, a3: userdata
    u53.insertBefore(a1, a2, a3)
end

function u53.removeChild(a1, a2)
    -- Line: 647
    -- upvalues: uncacheFiberNode (val), cleanupHostComponent (val)
    -- types: a1: userdata, a2: userdata
    if typeof(a2) == "Instance" then
        uncacheFiberNode(a2)

        for i, j in a2:GetDescendants() do
            uncacheFiberNode(j)
        end
    end

    cleanupHostComponent(a2)

    a2.Parent = nil
    a2:Destroy()
end

function u53.removeChildFromContainer(a1, a2) -- Line: 659; upvalues: u53 (val); types: a2: userdata
    u53.removeChild(a1, a2)
end

function u53.clearSuspenseBoundary(a1, a2) -- Line: 670; types: a1: userdata
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. tostring("clearSuspenseBoundary"))
    error("FIXME (roblox): clearSuspenseBoundary is unimplemented", 2)
end

function u53.clearSuspenseBoundaryFromContainer(a1, a2) -- Line: 710
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. tostring("clearSuspenseBoundaryFromContainer"))
    error("FIXME (roblox): clearSuspenseBoundaryFromContainer is unimplemented", 2)
end

function u53.hideInstance(a1) -- Line: 727; types: a1: userdata
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. tostring("hideInstance"))
    error("FIXME (roblox): hideInstance is unimplemented", 2)
end

function u53.hideTextInstance(a1) -- Line: 741
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. tostring("hideTextInstance"))
    error("FIXME (roblox): hideTextInstance is unimplemented", 2)
end

function u53.unhideInstance(a1, a2) -- Line: 746; types: a1: userdata
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. tostring("unhideInstance"))
    error("FIXME (roblox): unhideInstance is unimplemented", 2)
end

function u53.unhideTextInstance(a1, a2) -- Line: 760; types: a2: string
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
    print("UNIMPLEMENTED ERROR: " .. tostring("unhideTextInstance"))
    error("FIXME (roblox): unhideTextInstance is unimplemented", 2)
end

function u53.clearContainer(a1) -- Line: 765; upvalues: u53 (val)
    for i, j in a1:GetChildren() do
        u53.removeChild(a1, j)
    end
end

function u53.preparePortalMount(a1) -- Line: 1208; types: a1: userdata
end

return u53