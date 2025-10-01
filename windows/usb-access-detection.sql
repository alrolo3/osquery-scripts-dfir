-- Purpose: Retrieve the serial number and the most recent connection time for
-- USB mass-storage devices connected to the system.

-- Get the serial number and the last access time of a USB connected to a computer.
-- The last access time is taken from the LastWrite timestamp of the registry
-- under "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USB\%".
-- "%" means all subkeys beneath "USB". Every time a USB device (and other
-- peripherals) is connected, a write occurs on its serial-number registry entry,
-- so we use that time as the last time it was connected.
-- Since there are many serial devices in a computer, to return only modified keys
-- for real USB external storage devices, we take the list from "USBSTOR", where
-- the actual USB serial numbers are stored as subkeys. That key also contains
-- driver information, which is not relevant for this query.


SELECT a.name AS serialNumber, a.mtime AS lastAccessTime, b.path AS registryPath
FROM registry a
JOIN registry b
ON substr(b.name, 1, instr(b.name, '&') -1) = a.name
WHERE a.key LIKE 'HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USB\%'
AND b.key LIKE 'HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Enum\USBSTOR\%'
