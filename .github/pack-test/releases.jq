# The newest patch of each Cribl release since the pack's minLogStreamVersion, oldest first.
def parts: split(".") | map(tonumber);
map(select(.version | test("^[0-9.]+$") and parts >= ($pack[0].minLogStreamVersion | parts)))
| group_by(.version | parts[:2]) | map(max_by(.version | parts))
