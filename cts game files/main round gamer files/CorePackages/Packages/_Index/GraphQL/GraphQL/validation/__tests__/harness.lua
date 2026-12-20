-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.__tests__.harness
-- Decompile time: 2.58 ms

local Parent_3 = script.Parent.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Array = require(Parent_2.LuauPolyfill).Array
local parse = require(Parent.language.parser).parse

require(Parent.type.schema)

local buildSchema = (require(Parent.utilities.buildASTSchema)).buildSchema
local validate_2 = require(Parent_3.validate)
local validate = validate_2.validate
local validateSDL = validate_2.validateSDL
local u30 = buildSchema("  interface Being {\n    name(surname: Boolean): String\n  }\n\n  interface Mammal {\n    mother: Mammal\n    father: Mammal\n  }\n\n  interface Pet implements Being {\n    name(surname: Boolean): String\n  }\n\n  interface Canine implements Mammal & Being {\n    name(surname: Boolean): String\n    mother: Canine\n    father: Canine\n  }\n\n  enum DogCommand {\n    SIT\n    HEEL\n    DOWN\n  }\n\n  type Dog implements Being & Pet & Mammal & Canine {\n    name(surname: Boolean): String\n    nickname: String\n    barkVolume: Int\n    barks: Boolean\n    doesKnowCommand(dogCommand: DogCommand): Boolean\n    isHouseTrained(atOtherHomes: Boolean = true): Boolean\n    isAtLocation(x: Int, y: Int): Boolean\n    mother: Dog\n    father: Dog\n  }\n\n  type Cat implements Being & Pet {\n    name(surname: Boolean): String\n    nickname: String\n    meows: Boolean\n    meowsVolume: Int\n    furColor: FurColor\n  }\n\n  union CatOrDog = Cat | Dog\n\n  interface Intelligent {\n    iq: Int\n  }\n\n  type Human implements Being & Intelligent {\n    name(surname: Boolean): String\n    pets: [Pet]\n    relatives: [Human]\n    iq: Int\n  }\n\n  type Alien implements Being & Intelligent {\n    name(surname: Boolean): String\n    numEyes: Int\n    iq: Int\n  }\n\n  union DogOrHuman = Dog | Human\n\n  union HumanOrAlien = Human | Alien\n\n  enum FurColor {\n    BROWN\n    BLACK\n    TAN\n    SPOTTED\n    NO_FUR\n    UNKNOWN\n  }\n\n  input ComplexInput {\n    requiredField: Boolean!\n    nonNullField: Boolean! = false\n    intField: Int\n    stringField: String\n    booleanField: Boolean\n    stringListField: [String]\n  }\n\n  type ComplicatedArgs {\n    # TODO List\n    # TODO Coercion\n    # TODO NotNulls\n    intArgField(intArg: Int): String\n    nonNullIntArgField(nonNullIntArg: Int!): String\n    stringArgField(stringArg: String): String\n    booleanArgField(booleanArg: Boolean): String\n    enumArgField(enumArg: FurColor): String\n    floatArgField(floatArg: Float): String\n    idArgField(idArg: ID): String\n    stringListArgField(stringListArg: [String]): String\n    stringListNonNullArgField(stringListNonNullArg: [String!]): String\n    complexArgField(complexArg: ComplexInput): String\n    multipleReqs(req1: Int!, req2: Int!): String\n    nonNullFieldWithDefault(arg: Int! = 0): String\n    multipleOpts(opt1: Int = 0, opt2: Int = 0): String\n    multipleOptAndReq(req1: Int!, req2: Int!, opt1: Int = 0, opt2: Int = 0): String\n  }\n\n  type QueryRoot {\n    human(id: ID): Human\n    alien: Alien\n    dog: Dog\n    cat: Cat\n    pet: Pet\n    catOrDog: CatOrDog\n    dogOrHuman: DogOrHuman\n    humanOrAlien: HumanOrAlien\n    complicatedArgs: ComplicatedArgs\n  }\n\n  schema {\n    query: QueryRoot\n  }\n\n  directive @onQuery on QUERY\n  directive @onMutation on MUTATION\n  directive @onSubscription on SUBSCRIPTION\n  directive @onField on FIELD\n  directive @onFragmentDefinition on FRAGMENT_DEFINITION\n  directive @onFragmentSpread on FRAGMENT_SPREAD\n  directive @onInlineFragment on INLINE_FRAGMENT\n  directive @onVariableDefinition on VARIABLE_DEFINITION\n")

local function expectValidationErrorsWithSchema(a1, a2, a3, a4)
    -- Line: 161
    -- upvalues: parse (val), validate (val), Array (val)
    -- types: a4: string
    return a1(
        (Array.map(
            validate(
                a2,
                parse(a4),
                {a3}
            ),
            function(a1) -- Line: 171
                return {message = a1.message, locations = a1.locations}
            end
        ))
    )
end

return {
    testSchema = u30,
    expectValidationErrorsWithSchema = expectValidationErrorsWithSchema,
    expectValidationErrors = function(a1, a2, a3)
        -- Line: 180
        -- upvalues: expectValidationErrorsWithSchema (val), u30 (val)
        -- types: a3: string
        return expectValidationErrorsWithSchema(a1, u30, a2, a3)
    end,
    expectSDLValidationErrors = function(a1, a2, a3, a4) -- Line: 184; upvalues: parse (val), validateSDL (val), Array (val); types: a4: string
        return a1(
            (Array.map(
                validateSDL(
                    parse(a4),
                    a2,
                    {a3}
                ),
                function(a1) -- Line: 189
                    return {message = a1.message, locations = a1.locations}
                end
            ))
        )
    end,
}