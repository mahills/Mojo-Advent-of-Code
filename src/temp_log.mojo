from std.pathlib import Path
from std.os import remove

def main() raises:
    var log = Path("./temp_log.txt")
    var report = Path("./report.txt")

    try:
        var text = log.read_text()
        var lines = text.splitlines()
        print(t"Got {len(lines)} lines")

        report.write_text(
            String(
                "North Pole Temperature Report",
                "=============================",
                "",
                "Input: temp_log.txt",
                "Status: Received",
                "",
                "Waiting for analysis...",
                "",
                sep="\n",
            )
        )

        with open(report, "a") as f:
            var value = -52.3
            f.write(t"\nLate reading: {Float64(value)}°C")
        print(report.read_text())
    except e:
        print("Error", e)

    try:
        if report.exists():
            remove(report)
    except e:
        print(t"File removal failed: {e}")

    print(t"After cleanup, exists: {report.exists()}")

    print(t"Exists: {log.exists()}")
    print(t"File:   {log.is_file()}")
    print(t"Dir:    {log.is_dir()}")
