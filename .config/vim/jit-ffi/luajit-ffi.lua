
function ffi_test()
    -- FFI: call C's gethostname() with zero binding code
    local ffi = require("ffi")
    local buf = ffi.new("char[256]")

    ffi.cdef[[ int gethostname(char *name, size_t len); ]]
    ffi.C.gethostname(buf, 256)
    print(ffi.string(buf))
end

