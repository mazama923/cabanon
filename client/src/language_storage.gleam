@external(javascript, "./language_storage_ffi.mjs", "load")
pub fn load() -> String

@external(javascript, "./language_storage_ffi.mjs", "current")
pub fn current() -> String

@external(javascript, "./language_storage_ffi.mjs", "save")
pub fn save(language: String) -> Nil
