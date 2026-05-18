local dir = [[C:\Users\BiNSt\OneDrive\Skrivbord\lang\]]

local preferences = {
    preparse = {
        ["command prefix"] = "#"
    }
}

local debug = {
    print_source = false,
    print_textProcess = true
}

local module = {
    path_dir        = dir,
    path_api        = [[core\api]],
    path_source     = [[source.txt]],
    path_preparser  = [[core\preparser]],
    path_tokenizer  = [[core\tokenizer]],
    path_evaluator  = [[core\evaluator]],
    userPreferences = preferences,
    debug = debug,
}

return module