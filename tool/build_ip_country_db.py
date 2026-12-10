#!/usr/bin/env python3
"""Builds assets/map/ip_country.bin, the offline IPv4 -> country table used to
place BelNet masternode hops on the map without any network request.

Inputs (both free):
  * DB-IP "IP to Country Lite" (CC BY 4.0) as a CSV of
    start_ip,end_ip,country_code  - e.g. dbip-country-ipv4.csv from
    https://github.com/sapics/ip-location-db (dbip-country/)
  * Country centroids: countries.csv (country,latitude,longitude,name) from
    https://github.com/google/dspl (samples/google/canonical/)

Usage:
  python3 tool/build_ip_country_db.py dbip-country-ipv4.csv countries.csv \
      assets/map/ip_country.bin

Binary format (little endian), read by lib/src/map/ip_country_db.dart:
  magic   4 bytes  "BNIP"
  version u8       1
  pad     3 bytes
  ncountry u32
  ranges   u32     number of ranges (N)
  country table, ncountry entries:
    code   2 bytes ASCII
    lat    f32
    lon    f32
    nlen   u8, name UTF-8 (nlen bytes)
  pad to a multiple of 4
  starts  N x u32  first address of each range, ascending
  index   N x u8   country table index, 255 = not assigned
"""
import csv
import ipaddress
import struct
import sys


# Codes used by DB-IP that the centroid table does not have.
EXTRA_CENTROIDS = {
    "AX": (60.18, 19.92, "Åland Islands"),
    "BL": (17.90, -62.83, "Saint Barthélemy"),
    "BQ": (12.18, -68.25, "Caribbean Netherlands"),
    "CW": (12.17, -68.98, "Curaçao"),
    "MF": (18.07, -63.05, "Saint Martin"),
    "SS": (7.86, 29.69, "South Sudan"),
    "SX": (18.04, -63.07, "Sint Maarten"),
}


def main(dbip_csv, centroid_csv, out_path):
    centroids = dict(EXTRA_CENTROIDS)
    with open(centroid_csv, newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            try:
                centroids[row["country"].strip().upper()] = (
                    float(row["latitude"]),
                    float(row["longitude"]),
                    row["name"].strip(),
                )
            except (KeyError, ValueError):
                continue

    ranges = []  # (start, end, code)
    with open(dbip_csv, newline="", encoding="utf-8") as f:
        for row in csv.reader(f):
            if len(row) < 3:
                continue
            try:
                start = int(ipaddress.IPv4Address(row[0].strip()))
                end = int(ipaddress.IPv4Address(row[1].strip()))
            except ValueError:
                continue
            code = row[2].strip().upper()
            if code not in centroids:
                code = None  # unknown / reserved (e.g. "ZZ")
            ranges.append((start, end, code))
    ranges.sort()

    codes = sorted({c for _, _, c in ranges if c})
    index = {c: i for i, c in enumerate(codes)}
    assert len(codes) < 255

    # Contiguous table of [start, index] with gaps marked 255, merging
    # neighbouring ranges of the same country.
    starts, idx = [], []
    cursor = 0
    for start, end, code in ranges:
        if start < cursor:
            continue  # overlap: keep the first entry
        if start > cursor:
            if not idx or idx[-1] != 255:
                starts.append(cursor)
                idx.append(255)
        i = index[code] if code else 255
        if not idx or idx[-1] != i:
            starts.append(start)
            idx.append(i)
        cursor = end + 1
        if cursor > 0xFFFFFFFF:
            break
    if cursor <= 0xFFFFFFFF and (not idx or idx[-1] != 255):
        starts.append(cursor)
        idx.append(255)

    out = bytearray()
    out += b"BNIP" + struct.pack("<B3x", 1)
    out += struct.pack("<II", len(codes), len(starts))
    for c in codes:
        lat, lon, name = centroids[c]
        nb = name.encode("utf-8")[:255]
        out += c.encode("ascii") + struct.pack("<ffB", lat, lon, len(nb)) + nb
    while len(out) % 4:
        out += b"\0"
    out += struct.pack("<%dI" % len(starts), *starts)
    out += bytes(idx)
    with open(out_path, "wb") as f:
        f.write(out)
    print("countries=%d ranges=%d bytes=%d" % (len(codes), len(starts), len(out)))


if __name__ == "__main__":
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    main(*sys.argv[1:])
