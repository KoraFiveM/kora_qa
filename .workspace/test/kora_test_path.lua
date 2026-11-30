-- Finds a file in another resource's test folder: .workspace/test/ in the current layout,
-- test/ in older checkouts. Returns a path string; it does not load anything.
-- Usage: local testPath = dofile('<this folder>/kora_test_path.lua')
--   testPath('kora_lib', 'harness.lua')   -> '../kora_lib/.workspace/test/harness.lua' or '../kora_lib/test/harness.lua'
--   testPath('kora_lib')                  -> '../kora_lib/.workspace/test/' or '../kora_lib/test/' (for package.path)
--   testPath(someDir .. '/', 'mocks.lua') -> same lookup inside an explicit resource folder (ending in '/')
-- A bare name is a sibling of the current directory ('../<name>/'), so run tests from the resource root.
local function exists(path)
    local file = io.open(path, 'r')
    if file then
        file:close()
        return true
    end
    return false
end

return function(resource, name)
    local root = resource:find('/', 1, true) and resource or ('../' .. resource .. '/')
    local new = root .. '.workspace/test/'
    if name and name ~= '' then
        return exists(new .. name) and new .. name or root .. 'test/' .. name
    end
    return (exists(new .. 'run.sh') or exists(new .. 'harness.lua')) and new or root .. 'test/'
end
