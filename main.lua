local TEXT = [[
## hardcoded
]]

local PATH_DIR = io.popen("cd"):read("*l")
package.cpath = package.cpath .. ";" .. PATH_DIR .. [[\?.dll]]
package.path = package.path .. ";" .. PATH_DIR .. [[\?.lua]]

local SUCCESS, ERR = pcall(function ()

    local config = require("config")



    print("fetching files...")

    local API = require(config.path_api)(config)

    local tokenizer = require(config.path_tokenizer)(API)

    API.SetCoreFunction("Tokenize", tokenizer.Tokenize)

    local Tokenize = API.GetCoreFunction("Tokenize")

    local Preparse do
        local preparser = require(config.path_preparser)(API)
        Preparse = preparser.Preparse
    end

    local Evaluate do
        local evaluator = require(config.path_evaluator)(API)
        Evaluate = evaluator.Evaluate
    end

    do
        local f = assert(io.open(config.path_source, "r"), "failed to open source text file")
        TEXT = f:read("a")
        f:close()
    end
    
    print("done!")

    if config.debug.print_source then
        print(TEXT)
    end



    print("preparsing...")

    TEXT = Preparse(TEXT)

    print("done!")

    if config.debug.print_textProcess then
        print(TEXT)
    end



    print("tokenizing...")

    local TOKENS, TOKEN_LINE_COL = Tokenize(TEXT)

    print("done!")

    if config.debug.print_textProcess then for i, v in ipairs(TOKENS) do
        print(i, v)
    end end



    local AST = Evaluate(TOKENS)



    print(io.read())
    error("double check")
end)

print(ERR)
if not SUCCESS then
    print("enter anything to continue")
    print(io.read())
end