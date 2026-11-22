--- How to Access ---

"smb-share" is a read-only smb share.
---
Credentials:
user=admin
password=changeme
---

[From Web Browser] (HTTP)
1. In address bar: http://192.168.1.200:5001/

[In Windows] (SMB/File-Explorer)

1. In Windows, open the File-Explorer and right click on network.
2. Click "Map network drive"
3. Select a Drive letter and in the folder section, type in "\\server\smb-share"
4. Check "Connect using different credentials" and click "Finish"
5. Fill out the credentials and click "Ok"

[In Fedora] (SMB/Nautilus)

1. In Fedora, open the Files (Nautilus) and click on network.
2. At the bottom, in server address, enter: smb://192.168.1.200/smb-share/
3. Click "Connect"
5. Fill out the credentials and click "Ok"

[In Fedora] (DAV/Nautilus)
1. Same as SMB/Nautilus but in server address, enter: dav://192.168.1.200:5001/
2. No credentials

[In Fedora] (SMB/Mount)
1. Navigate to the location you want to mount the share.
2. In the terminal run `mkdir ./smb-share` then `sudo mount -t cifs -o username=admin,password=changeme //192.168.1.200/smb-share ./smb-share` ('nfs-share' can be renamed client side)
3. To unmount run: `sudo umount ./smb-share`