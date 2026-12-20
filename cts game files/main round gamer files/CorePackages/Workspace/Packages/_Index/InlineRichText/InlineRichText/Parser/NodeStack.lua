-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Parser.NodeStack
-- Decompile time: 4.56 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent

require(InlineRichText.Types)

local NodeType = require(InlineRichText.Enums.NodeType)
local u20 = (require(InlineRichText.Logger)):new(script.Name)
local Cryo = require(Parent.Cryo)
local NodeConfig = require(InlineRichText.NodeConfig)
local u27 = {}
u27.__index = u27

function u27.new() -- Line: 42; upvalues: u27 (val)
    local v1 = setmetatable(
        {},
        u27
    )
    v1.__stack = {}
    v1.__index = 1

    return v1
end

function u27:push(a2) -- Line: 51; upvalues: NodeConfig (val), u20 (val), NodeType (val), Cryo (val)
    local v1

    if not NodeConfig.getByNode(a2) then
        return {}, false
    end

    local v2 = self:peek()
    local v3 = {}

    while v2 do
        if NodeConfig.isDescendant(v2, a2) then
            break
        end

        if not self:__canCloseTop() then
            u20:error("push: Cannot closeAndReduce top node. Last item in stack is not the root node")
            return v3, false
        end

        v1 = self:__closeTopAndReduce()

        if not v1 then
            u20:error("push: Failed to closeAndReduce top node")
            return v3, false
        end

        v2 = self:peek()
        table.insert(v3, v1)
    end

    if not v2 and a2.type == NodeType.Root then
        self:__push(a2)
        return v3, true
    end

    v1 = v2 and NodeConfig.getByNode(v2)

    if v1 and v1.children[a2.type] then
        self:__push(a2)
        return v3, true
    end

    local v4 = NodeConfig.getByNode(a2)
    local defaultParent = v4 and v4.defaultParent

    if not defaultParent then
        u20:error((("push: No default parent found for node type %*"):format(a2.type)))
        return v3, false
    end

    local v5, v6 = self:pushDefault(defaultParent)
    v3 = Cryo.List.join(v3, v5)

    if not v6 then
        return v3, false
    end

    self:__push(a2)

    return v3, true
end

function u27:pushDefault(a2) -- Line: 102; upvalues: NodeConfig (val), u20 (val)
    local v1 = NodeConfig.getByType(a2)

    if v1 and v1.getDefault then
        return self:push((v1.getDefault()))
    end

    u20:error((("pushDefault: No config or getDefault function found for node type %*"):format(a2)))

    return {}, false
end

function u27.findAndClose(a1, a2) -- Line: 112; upvalues: u20 (val); types: a2: string
    local v1

    if not a1:__has(a2) then
        return {}, false
    end

    local v2 = {}

    while a1:__canCloseTop() do
        v1 = a1:__closeTopAndReduce()

        if not v1 then
            u20:error("findAndClose: Failed to closeAndReduce top node")
            return v2, false
        end

        table.insert(v2, v1)

        if v1.name == a2 then
            return v2, true
        end
    end

    return v2, false
end

function u27.buildRoot(a1) -- Line: 135; upvalues: u20 (val), NodeType (val)
    while a1:__canCloseTop() do
        if not a1:__closeTopAndReduce() then
            u20:error("buildRoot: Failed to closeAndReduce top node")
            break
        end
    end

    if #a1.__stack == 0 then
        a1:pushDefault(NodeType.Root)
    end

    local v1 = a1.__stack[1]

    if v1 and v1.type ~= NodeType.Root then
        u20:error("buildRoot: Last node on stack is not the root node")
    end

    return {
        name = "ROOT",
        text = "",
        type = NodeType.Root,
        children = v1.children,
        attributes = v1.attributes,
        index = v1.index,
    }
end

function u27:peek() -- Line: 162
    return self.__stack[#self.__stack]
end

function u27:__push(a2) -- Line: 169; upvalues: Cryo (val)
    table.insert(
        self.__stack,
        (Cryo.Dictionary.join(
            a2,
            {index = self.__index}
        ))
    )

    self.__index = self.__index + 1

    return nil
end

function u27:__closeTopAndReduce() -- Line: 179; upvalues: u20 (val), Cryo (val)
    local v1 = self.__stack[#self.__stack]
    local v2 = self.__stack[#self.__stack - 1]

    if v1 and v2 then
        local v3 = Cryo.Dictionary.join(
            v2,
            {
                children = Cryo.List.join(
                    v2.children,
                    {v1}
                ),
            }
        )
        table.remove(self.__stack, #self.__stack)

        self.__stack[#self.__stack] = v3

        return {
            text = "",
            name = v1.name,
            type = v1.type,
            children = {},
            attributes = v1.attributes,
            index = v1.index,
        }
    end

    u20:error("closeTop: No top or next node found")

    return nil
end

function u27:__canCloseTop() -- Line: 202
    return #self.__stack > 1
end

function u27:__has(a2) -- Line: 206; upvalues: Cryo (val); types: a2: string
    return Cryo.List.findWhere(
        self.__stack,
        function(a1) -- Line: 207; upvalues: a2 (val)
            return a1.name == a2
        end
    )
        ~= nil
end

return u27