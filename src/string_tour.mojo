from std.pathlib import Path

def main() raises:
    var log = Path("./temp_log.txt")
    var string: String = String(log.read_text().splitlines()[0])
    print(t"string: '{string}'")
    var length = string.byte_length()
    print(t"{string} length: {length}")
    print([String(t"'{slice}'") for slice in string.codepoint_slices()])
    var joined = "".join([slice for slice in string.codepoint_slices()])
    print(t"Original: '{joined}'")
    var joinedNoSpaces = "".join([slice for slice in string.codepoint_slices() if " " not in slice])
    print(t"Spaces Filtered Out: '{joinedNoSpaces}'")
    var cleaned = string.strip()
    print(t"cleaned: '{cleaned}', bytes: {cleaned.byte_length()}")

