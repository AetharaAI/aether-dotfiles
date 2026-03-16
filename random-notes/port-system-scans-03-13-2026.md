➜  ~ ping -c 20 100.87.16.38
ping -c 20 51.81.153.226
mtr -rwzc 50 100.87.16.38
mtr -rwzc 50 51.81.153.226
PING 100.87.16.38 (100.87.16.38) 56(84) bytes of data.
64 bytes from 100.87.16.38: icmp_seq=1 ttl=64 time=419 ms
64 bytes from 100.87.16.38: icmp_seq=3 ttl=64 time=416 ms
64 bytes from 100.87.16.38: icmp_seq=5 ttl=64 time=414 ms
64 bytes from 100.87.16.38: icmp_seq=6 ttl=64 time=415 ms
64 bytes from 100.87.16.38: icmp_seq=7 ttl=64 time=415 ms
64 bytes from 100.87.16.38: icmp_seq=9 ttl=64 time=417 ms
64 bytes from 100.87.16.38: icmp_seq=10 ttl=64 time=418 ms
64 bytes from 100.87.16.38: icmp_seq=11 ttl=64 time=416 ms
64 bytes from 100.87.16.38: icmp_seq=14 ttl=64 time=417 ms
64 bytes from 100.87.16.38: icmp_seq=16 ttl=64 time=418 ms
64 bytes from 100.87.16.38: icmp_seq=17 ttl=64 time=417 ms
64 bytes from 100.87.16.38: icmp_seq=18 ttl=64 time=419 ms
64 bytes from 100.87.16.38: icmp_seq=19 ttl=64 time=417 ms
64 bytes from 100.87.16.38: icmp_seq=20 ttl=64 time=414 ms

--- 100.87.16.38 ping statistics ---
20 packets transmitted, 14 received, 30% packet loss, time 19192ms
rtt min/avg/max/mdev = 414.153/416.670/419.213/1.533 ms
PING 51.81.153.226 (51.81.153.226) 56(84) bytes of data.
64 bytes from 51.81.153.226: icmp_seq=3 ttl=41 time=427 ms
64 bytes from 51.81.153.226: icmp_seq=4 ttl=41 time=427 ms
64 bytes from 51.81.153.226: icmp_seq=7 ttl=41 time=428 ms
64 bytes from 51.81.153.226: icmp_seq=18 ttl=41 time=426 ms
64 bytes from 51.81.153.226: icmp_seq=19 ttl=41 time=431 ms

--- 51.81.153.226 ping statistics ---
20 packets transmitted, 5 received, 75% packet loss, time 19334ms
rtt min/avg/max/mdev = 425.582/427.829/431.109/1.877 ms
Start: 2026-03-13T03:38:36-0400
HOST: roku                                                Loss%   Snt   Last   Avg  Best  Wrst StDev
  1. AS???    triad-r3-64-us-west-or-1.tailfb1b10.ts.net  24.0%    50  416.5 416.6 414.6 418.7   1.1
Start: 2026-03-13T03:39:33-0400
HOST: roku                                               Loss%   Snt   Last   Avg  Best  Wrst StDev
  1. AS???    _gateway                                    2.0%    50    0.3   0.3   0.2   0.4   0.0
  2. AS5650   pool-184-17-184-1.ftwy.in.frontiernet.net   0.0%    50    3.0   4.1   2.7  24.4   4.3
  3. AS5650   ae5---100.ber01.rcmd.in.frontiernet.net     0.0%    50    2.7   2.8   2.4   3.0   0.1
  4. AS5650   ae16---0.scr01.sccs.nj.frontiernet.net      0.0%    50   21.9  22.0  21.6  22.5   0.2
  5. AS5650   ae3---0.cbr02.sccs.nj.frontiernet.net       0.0%    50   26.0  29.0  21.7  56.4   6.9
  6. AS???    eqx.ny.ovh.net                             44.0%    50   24.5  24.5  23.1  26.1   0.8
  7. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
  8. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
  9. AS16276  ymq1-bhs1-vac1-a75-1-firewall.qc.ca         0.0%    50   29.9  29.7  29.4  30.2   0.2
 10. AS16276  ymq1-bhs1-vac1-a75-3.qc.ca                  0.0%    50   30.3  30.2  29.8  30.5   0.1
 11. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
 12. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
 13. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
 14. AS16276  lon-thw-sbb1-nc5.uk.eu                      0.0%    50  109.8 109.8 109.5 110.3   0.2
 15. AS16276  be102.lil1-rbx8-sbb1-nc5.fr.eu              0.0%    50  113.5 113.2 112.8 113.7   0.2
 16. AS16276  par-th2-sbb1-nc5.fr.eu                      0.0%    50  116.9 116.8 116.4 117.1   0.2
 17. AS16276  mrs-mrs1-sbb1-8k.fr.eu                      0.0%    50  128.4 128.2 126.2 129.7   0.8
 18. AS16276  sin-sg1-sbb1-nc5.sgp.asia                   0.0%    50  255.1 256.3 252.7 261.4   2.8
 19. AS16276  vks19391.ip-103-5-15.asia                  82.0%    50  425.2 423.1 419.5 426.3   2.5
 20. AS16276  142.44.208.227                             78.0%    50  429.1 429.5 426.2 433.4   2.2
 21. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
 22. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
 23. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
 24. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
 25. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
 26. AS???    ???                                        100.0    50    0.0   0.0   0.0   0.0   0.0
 27. AS16276  51.81.153.226                              48.0%    50  433.2 429.6 426.8 434.4   2.4
top - 03:42:23 up 14:12,  1 user,  load average: 1.00, 1.07, 1.27
Tasks: 497 total,   1 running, 496 sleeping,   0 stopped,   0 zombie
%Cpu(s):  1.6 us,  1.1 sy,  0.0 ni, 97.3 id,  0.0 wa,  0.0 hi,  0.1 si,  0.0 st
MiB Mem :  31909.7 total,   7781.3 free,  12082.7 used,  12045.8 buff/cache
MiB Swap:  15954.9 total,  15953.9 free,      1.0 used.  20815.9 avail Mem 

    PID USER      PR  NI    VIRT    RES    SHR S  %CPU  %MEM     TIME+ COMMAND                                                                                                              
   5942 cory      20   0   13.1g   1.6g 426404 S  10.0   5.1  88:12.66 firefox                                                                                                              
  14848 cory      20   0 3620276 609596 128140 S   7.4   1.9  37:39.68 Isolated Web Co                                                                                                      
   6652 cory      20   0 3799240 794104 135144 S   5.7   2.4  56:57.30 Isolated Web Co                                                                                                      
   4035 cory      20   0 5876356 901872 144540 S   4.7   2.8  24:07.79 gnome-shell                                                                                                          
   1446 cory      20   0   82924  60892   7272 S   3.0   0.2  20:35.21 pipewire-pulse                                                                                                       
   3881 cory      20   0   24.3g 143520  74904 S   3.0   0.4   6:01.80 Xorg                                                                                                                 
 178765 cory      20   0  757072  74852  44924 S   2.7   0.2   0:23.85 gnome-terminal-                                                                                                      
 320240 cory      20   0 1952116  59856  32256 S   2.7   0.2   1:25.19 ckg_server                                                                                                           
  14803 cory      20   0 3470116 568028 136488 S   2.0   1.7   9:30.47 Isolated Web Co                                                                                                      
 298922 cory      20   0 3189452 413908 124716 S   1.7   1.3   4:31.35 Isolated Web Co                                                                                                      
   1443 cory      20   0  124916  22392  10828 S   1.0   0.1  12:02.90 pipewire                                                                                                             
   1149 root      20   0       0      0      0 S   0.7   0.0   5:16.99 nvidia-modeset/kthread_q                                                                                             
   1349 root      20   0 1323656  64176  25220 S   0.7   0.2   1:23.58 tailscaled                                                                                                           
 275800 cory      20   0 2760420 216048  99424 S   0.7   0.7   0:48.73 Isolated Web Co                                                                                                      
 319494 cory      20   0 1395.5g   1.0g 116732 S   0.7   3.3   1:08.79 code                                                                                                                 
     47 root      rt   0       0      0      0 S   0.3   0.0   0:09.58 migration/10                                                                                                         
   4348 cory      20   0 1401712 108300  71008 S   0.3   0.3   0:13.22 xdg-desktop-por                                                                                                      
   6235 cory      20   0  457732  45752  35060 S   0.3   0.1   0:36.13 Socket Process                                                                                                       
   6283 cory      20   0 2884704 267152 107924 S   0.3   0.8   1:29.12 Privileged Cont                                                                                                      
 319168 cory      20   0   49.0g 263956 156904 S   0.3   0.8   2:07.47 code                                                                                                            top - 03:42:26 up 14:12,  1 user,  load average: 1.00, 1.07, 1.27
Tasks: 497 total,   1 running, 496 sleeping,   0 stopped,   0 zombie
%Cpu(s):  3.1 us,  1.3 sy,  0.0 ni, 95.5 id,  0.0 wa,  0.0 hi,  0.1 si,  0.0 st
MiB Mem :  31909.7 total,   7775.0 free,  12089.0 used,  12045.8 buff/cache
MiB Swap:  15954.9 total,  15953.9 free,      1.0 used.  20809.7 avail Mem 

    PID USER      PR  NI    VIRT    RES    SHR S  %CPU  %MEM     TIME+ COMMAND                                                                                                         
   5942 cory      20   0   13.1g   1.6g 426404 S   9.0   5.1  88:12.93 firefox                                                                                                         
  14848 cory      20   0 3620276 609596 128140 S   7.3   1.9  37:39.90 Isolated Web Co                                                                                                 
   6652 cory      20   0 3799240 794104 135144 S   5.3   2.4  56:57.46 Isolated Web Co                                                                                                 
   1446 cory      20   0   82924  60892   7272 S   2.7   0.2  20:35.29 pipewire-pulse                                                                                                  
 320240 cory      20   0 1952116  59856  32256 S   2.7   0.2   1:25.27 ckg_server                                                                                                      
  14803 cory      20   0 3470116 568160 136488 S   2.3   1.7   9:30.54 Isolated Web Co                                                                                                 
 298922 cory      20   0 3189452 413908 124716 S   2.0   1.3   4:31.41 Isolated Web Co                                                                                                 
   4035 cory      20   0 5876356 901880 144540 S   1.7   2.8  24:07.84 gnome-shell                                                                                                     
 319494 cory      20   0 1395.5g   1.0g 116732 S   1.3   3.3   1:08.83 code                                                                                                            
 320241 cory      20   0 2959124  59608  41680 S   1.3   0.2   0:31.03 ai-agent                                                                                                        
   3881 cory      20   0   24.3g 143520  74904 S   1.0   0.4   6:01.85 Xorg                                                                                                            
   1443 cory      20   0  124916  22392  10828 S   0.7   0.1  12:02.92 pipewire                                                                                                        
 178765 cory      20   0  757072  74936  44924 S   0.7   0.2   0:23.87 gnome-terminal-                                                                                                 
 364373 root      20   0       0      0      0 I   0.7   0.0   0:00.17 kworker/u32:2-events_unbound                                                                                    
     29 root      rt   0       0      0      0 S   0.3   0.0   0:17.76 migration/4                                                                                                     
    536 root      19  -1  297532 201684 199652 S   0.3   0.6   0:32.90 systemd-journal                                                                                                 
   1047 root     -51   0       0      0      0 S   0.3   0.0   1:40.24 irq/94-rtw89_pci                                                                                                
   1128 syslog    20   0  222428   6524   4500 S   0.3   0.0   0:10.67 rsyslogd                                                                                                        
   1149 root      20   0       0      0      0 S   0.3   0.0   5:17.00 nvidia-modeset/kthread_q                                                                                        
   1334 root      20   0  402976  23308  11308 S   0.3   0.1   0:16.95 fail2ban-server                                                                                                 
   1349 root      20   0 1323656  64176  25220 S   0.3   0.2   1:23.59 tailscaled                                                                                                      
   1355 root      20   0 2829408  54500  32220 S   0.3   0.2   1:08.84 containerd                                                                                                      
   1383 cory      20   0   18584  11368   8236 S   0.3   0.0   0:28.96 systemd                                                                                                         
   2211 root      20   0  373148  53468  19108 S   0.3   0.2   0:08.80 packagekitd                                                                                                     
   2622 root      20   0 5651784 126428  68620 S   0.3   0.4   0:42.46 dockerd                                                                                                         
   3499 root      20   0 1359544 148320  36308 S   0.3   0.5   1:36.55 uvicorn                                                                                                         
   4281 cory      20   0  623904  14672  12012 S   0.3   0.0   0:02.92 xdg-desktop-por                                                                                                 
   4461 cory      20   0  907168 199736  51296 S   0.3   0.6   0:07.30 snap-store                                                                                                      
  14855 cory      20   0 2650332 132120  92128 S   0.3   0.4   0:12.13 Isolated Web Co                                                                                                 
 220418 cory      20   0 2925660 297968 116540 S   0.3   0.9   0:19.54 Isolated Web Co                                                                                                 
 319906 cory      20   0  462628  84964  58164 S   0.3   0.3   0:11.03 codex                                                                                                           
 320174 cory      20   0 1396.9g 264136  80924 S   0.3   0.8   0:09.83 code                                                                                                            
 354805 root      20   0       0      0      0 I   0.3   0.0   0:00.06 kworker/6:0-events                                                                                              
 356073 root      20   0 1569120 162036  38032 S   0.3   0.5   0:06.17 uvicorn                                                                                                         
 368038 cory      20   0   13648   4648   3368 R   0.3   0.0   0:00.04 top                                                                                                             
      1 root      20   0  169008  14492   8380 S   0.0   0.0   0:12.62 systemd                                                                                                         
      2 root      20   0       0      0      0 S   0.0   0.0   0:00.02 kthreadd                                                                                                        
      3 root      20   0       0      0      0 S   0.0   0.0   0:00.00 pool_workqueue_release                                                                                          
      4 root       0 -20       0      0      0 I   0.0   0.0   0:00.00 kworker/R-rcu_g                                                                                                 
      5 root       0 -20       0      0      0 I   0.0   0.0   0:00.00 kworker/R-rcu_p                                                                                                 
Filesystem      Size  Used Avail Use% Mounted on
tmpfs           3.2G  3.2M  3.2G   1% /run
/dev/nvme0n1p2  938G  623G  268G  70% /
tmpfs            16G   64M   16G   1% /dev/shm
tmpfs           5.0M  4.0K  5.0M   1% /run/lock
efivarfs        128K   56K   68K  46% /sys/firmware/efi/efivars
/dev/nvme1n1p1  256M   73M  184M  29% /boot/efi
tmpfs           3.2G  188K  3.2G   1% /run/user/1000
Mar 12 13:30:09 roku kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.GPP2.WWAN], AE_NOT_FOUND (20230628/dswload2-162)
Mar 12 13:30:09 roku kernel: ACPI Error: AE_NOT_FOUND, During name lookup/catalog (20230628/psobject-220)
Mar 12 13:30:09 roku kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.GPP5.RTL8], AE_NOT_FOUND (20230628/dswload2-162)
Mar 12 13:30:09 roku kernel: ACPI Error: AE_NOT_FOUND, During name lookup/catalog (20230628/psobject-220)
Mar 12 13:30:09 roku kernel: ACPI BIOS Error (bug): Failure creating named object [\_SB.PCI0.GPP6.WLAN._S0W], AE_ALREADY_EXISTS (20230628/dswload2-326)
Mar 12 13:30:09 roku kernel: ACPI Error: AE_ALREADY_EXISTS, During name lookup/catalog (20230628/psobject-220)
Mar 12 13:30:09 roku kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_SB.PCI0.GPP7.DEV0], AE_NOT_FOUND (20230628/dswload2-162)
Mar 12 13:30:09 roku kernel: ACPI Error: AE_NOT_FOUND, During name lookup/catalog (20230628/psobject-220)
Mar 12 13:30:09 roku kernel: ACPI BIOS Error (bug): Could not resolve symbol [\_TZ.THRM._SCP.CTYP], AE_NOT_FOUND (20230628/psargs-332)
Mar 12 13:30:09 roku kernel: ACPI Error: Aborting method \_TZ.THRM._SCP due to previous error (AE_NOT_FOUND) (20230628/psparse-529)
Mar 12 13:30:09 roku kernel: hub 6-0:1.0: config failed, hub doesn't have any ports! (err -19)
Mar 12 13:30:10 roku kernel: 
Mar 12 13:30:10 roku kernel: Bluetooth: hci0: Failed to read codec capabilities (-22)
Mar 12 13:30:13 roku kernel: ucsi_acpi USBC000:00: error -ETIMEDOUT: PPM init failed
Mar 12 13:30:13 roku gnome-session-binary[2155]: GLib-GIO-CRITICAL: g_bus_get_sync: assertion 'error == NULL || *error == NULL' failed
Mar 12 13:30:13 roku gnome-session-binary[2155]: GLib-GIO-CRITICAL: g_bus_get_sync: assertion 'error == NULL || *error == NULL' failed
Mar 12 13:30:36 roku gdm-password][3859]: gkr-pam: unable to locate daemon control file
Mar 12 13:30:38 roku systemd[1383]: Failed to start Application launched by gnome-session-binary.
░░ Subject: A start job for unit UNIT has failed
░░ Defined-By: systemd
░░ Support: http://www.ubuntu.com/support
░░ 
░░ A start job for unit UNIT has finished with a failure.
░░ 
░░ The job identifier is 327 and the job result is failed.
Mar 12 13:30:41 roku gdm-launch-environment][1954]: GLib-GObject: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
Mar 12 13:30:43 roku systemd[1383]: Failed to start Notification regarding a crash report.
░░ Subject: A start job for unit UNIT has failed
░░ Defined-By: systemd
░░ Support: http://www.ubuntu.com/support
░░ 
░░ A start job for unit UNIT has finished with a failure.
░░ 
░░ The job identifier is 641 and the job result is failed.
Mar 12 13:30:45 roku systemd[1383]: Failed to start Notification regarding a crash report.
░░ Subject: A start job for unit UNIT has failed
░░ Defined-By: systemd
░░ Support: http://www.ubuntu.com/support
░░ 
░░ A start job for unit UNIT has finished with a failure.
░░ 
░░ The job identifier is 681 and the job result is failed.
Mar 13 01:09:19 roku systemd[1383]: Failed to start Notification regarding a crash report.
░░ Subject: A start job for unit UNIT has failed
░░ Defined-By: systemd
░░ Support: http://www.ubuntu.com/support
░░ 
░░ A start job for unit UNIT has finished with a failure.
░░ 
░░ The job identifier is 146618 and the job result is failed.
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/common/log/log.c:1728:38
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'uint32_t [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:383:33
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'page *[1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:577:45
Mar 13 02:18:53 roku kernel: index 3 is out of range for type 'page *[1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:1943:44
Mar 13 02:18:53 roku kernel: index 2 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:891:43
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:1379:24
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:1388:13
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:1447:35
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:1448:35
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:1449:5
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:1451:16
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:1452:16
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:1478:5
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:1444:40
Mar 13 02:18:53 roku kernel: index 2 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:4156:42
Mar 13 02:18:53 roku kernel: index 2 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:4193:46
Mar 13 02:18:53 roku kernel: index 15 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:4240:33
Mar 13 02:18:53 roku kernel: index 15 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:169:24
Mar 13 02:18:53 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:4028:33
Mar 13 02:18:53 roku kernel: index 15 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:4261:52
Mar 13 02:18:53 roku kernel: index 2 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:3984:53
Mar 13 02:18:53 roku kernel: index 3 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/common/log/logrel.c:99:43
Mar 13 02:18:53 roku kernel: index 307 is out of range for type 'uint32_t [1]'
Mar 13 02:18:53 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/common/log/log.c:2949:31
Mar 13 02:18:53 roku kernel: index 307 is out of range for type 'uint32_t [1]'
Mar 13 02:32:03 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:1807:78
Mar 13 02:32:03 roku kernel: index 1 is out of range for type 'page *[1]'
Mar 13 02:32:03 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/include/VBox/sup.h:708:36
Mar 13 02:32:03 roku kernel: index 6 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:600:51
Mar 13 02:32:04 roku kernel: index 4 is out of range for type 'VTGDESCARG [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:607:36
Mar 13 02:32:04 roku kernel: index 4 is out of range for type 'VTGDESCARG [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:622:17
Mar 13 02:32:04 roku kernel: index 4 is out of range for type 'VTGDESCARG [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:625:13
Mar 13 02:32:04 roku kernel: index 4 is out of range for type 'VTGDESCARG [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:625:13
Mar 13 02:32:04 roku kernel: index 4 is out of range for type 'VTGDESCARG [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:622:17
Mar 13 02:32:04 roku kernel: index 2 is out of range for type 'VTGDESCARG [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:622:17
Mar 13 02:32:04 roku kernel: index 2 is out of range for type 'VTGDESCARG [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:969:57
Mar 13 02:32:04 roku kernel: index 24 is out of range for type 'char [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:988:83
Mar 13 02:32:04 roku kernel: index 23 is out of range for type 'SUPDRVPROBELOC [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:396:29
Mar 13 02:32:04 roku kernel: index 1 is out of range for type 'page *[1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:397:17
Mar 13 02:32:04 roku kernel: index 1 is out of range for type 'page *[1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrv.c:1853:68
Mar 13 02:32:04 roku kernel: index 2093224 is out of range for type 'uint8_t [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrv.c:1860:21
Mar 13 02:32:04 roku kernel: index 2103528 is out of range for type 'uint8_t [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrv.c:1868:68
Mar 13 02:32:04 roku kernel: index 2132544 is out of range for type 'uint8_t [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrv.c:5449:42
Mar 13 02:32:04 roku kernel: index 2132544 is out of range for type 'uint8_t [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrv.c:5519:42
Mar 13 02:32:04 roku kernel: index 2103528 is out of range for type 'uint8_t [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrv.c:5529:45
Mar 13 02:32:04 roku kernel: index 2093224 is out of range for type 'uint8_t [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:545:19
Mar 13 02:32:04 roku kernel: index 1 is out of range for type 'page *[1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:545:19
Mar 13 02:32:04 roku kernel: index 77 is out of range for type 'page *[1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:610:40
Mar 13 02:32:04 roku kernel: index 2 is out of range for type 'VTGDESCARG [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvTracer.c:622:17
Mar 13 02:32:04 roku kernel: index 2 is out of range for type 'VTGDESCARG [1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:1986:16
Mar 13 02:32:04 roku kernel: index 1 is out of range for type 'page *[1]'
Mar 13 02:32:04 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/r0drv/linux/memobj-r0drv-linux.c:504:17
Mar 13 02:32:04 roku kernel: index 2 is out of range for type 'page *[1]'
Mar 13 02:34:00 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:637:59
Mar 13 02:34:00 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:34:00 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:636:59
Mar 13 02:34:00 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 02:58:14 roku systemd[1383]: Failed to start Notification regarding a crash report.
░░ Subject: A start job for unit UNIT has failed
░░ Defined-By: systemd
░░ Support: http://www.ubuntu.com/support
░░ 
░░ A start job for unit UNIT has finished with a failure.
░░ 
░░ The job identifier is 169241 and the job result is failed.
Mar 13 03:01:29 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:2191:20
Mar 13 03:01:29 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 03:01:29 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:2192:20
Mar 13 03:01:29 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 03:01:29 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:2193:20
Mar 13 03:01:29 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 03:01:29 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:2194:20
Mar 13 03:01:29 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 03:01:29 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/SUPDrvGip.c:2195:20
Mar 13 03:01:29 roku kernel: index 1 is out of range for type 'SUPGIPCPU [1]'
Mar 13 03:01:29 roku kernel: UBSAN: array-index-out-of-bounds in /var/lib/dkms/virtualbox/6.1.50/build/vboxdrv/common/log/log.c:1098:26
Mar 13 03:01:29 roku kernel: index 373 is out of range for type 'uint32_t [1]'
dmesg: read kernel buffer failed: Operation not permitted
➜  ~ sudo ss -tulpn
sudo ufw status verbose
sudo iptables -L -n -v
[sudo] password for cory: 
Netid       State         Recv-Q        Send-Q                             Local Address:Port                Peer Address:Port       Process                                           
udp         UNCONN        0             0                                        0.0.0.0:39693                    0.0.0.0:*           users:(("avahi-daemon",pid=1086,fd=14))          
udp         UNCONN        0             0                                        0.0.0.0:41641                    0.0.0.0:*           users:(("tailscaled",pid=1349,fd=18))            
udp         UNCONN        0             0                                  127.0.0.53%lo:53                       0.0.0.0:*           users:(("systemd-resolve",pid=918,fd=13))        
udp         UNCONN        0             0                                    224.0.0.251:5353                     0.0.0.0:*           users:(("chrome",pid=153112,fd=287))             
udp         UNCONN        0             0                                    224.0.0.251:5353                     0.0.0.0:*           users:(("chrome",pid=153112,fd=238))             
udp         UNCONN        0             0                                    224.0.0.251:5353                     0.0.0.0:*           users:(("chrome",pid=153112,fd=232))             
udp         UNCONN        0             0                                    224.0.0.251:5353                     0.0.0.0:*           users:(("chrome",pid=153112,fd=225))             
udp         UNCONN        0             0                                    224.0.0.251:5353                     0.0.0.0:*           users:(("chrome",pid=153112,fd=201))             
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("clawdbot-gatewa",pid=1488,fd=27))       
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("adb",pid=257845,fd=28))                 
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("adb",pid=257845,fd=27))                 
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("adb",pid=257845,fd=26))                 
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("adb",pid=257845,fd=25))                 
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("adb",pid=257845,fd=24))                 
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("adb",pid=257845,fd=22))                 
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("adb",pid=257845,fd=20))                 
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("adb",pid=257845,fd=18))                 
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("adb",pid=257845,fd=16))                 
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("adb",pid=257845,fd=14))                 
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("clawdbot-gatewa",pid=1488,fd=33))       
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("clawdbot-gatewa",pid=1488,fd=28))       
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("clawdbot-gatewa",pid=1488,fd=26))       
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("clawdbot-gatewa",pid=1488,fd=24))       
udp         UNCONN        0             0                                        0.0.0.0:5353                     0.0.0.0:*           users:(("avahi-daemon",pid=1086,fd=12))          
udp         UNCONN        0             0                                              *:39631                          *:*           users:(("firefox",pid=5942,fd=617))              
udp         UNCONN        0             0                                           [::]:41641                       [::]:*           users:(("tailscaled",pid=1349,fd=17))            
udp         UNCONN        0             0                                              *:59209                          *:*           users:(("firefox",pid=5942,fd=560))              
udp         UNCONN        0             0                                           [::]:33809                       [::]:*           users:(("avahi-daemon",pid=1086,fd=15))          
udp         UNCONN        0             0                                              *:5353                           *:*           users:(("adb",pid=257845,fd=32))                 
udp         UNCONN        0             0                                              *:5353                           *:*           users:(("adb",pid=257845,fd=31))                 
udp         UNCONN        0             0                                              *:5353                           *:*           users:(("adb",pid=257845,fd=30))                 
udp         UNCONN        0             0                                              *:5353                           *:*           users:(("adb",pid=257845,fd=29))                 
udp         UNCONN        0             0                                              *:5353                           *:*           users:(("adb",pid=257845,fd=23))                 
udp         UNCONN        0             0                                              *:5353                           *:*           users:(("adb",pid=257845,fd=21))                 
udp         UNCONN        0             0                                              *:5353                           *:*           users:(("adb",pid=257845,fd=19))                 
udp         UNCONN        0             0                                              *:5353                           *:*           users:(("adb",pid=257845,fd=17))                 
udp         UNCONN        0             0                                              *:5353                           *:*           users:(("adb",pid=257845,fd=15))                 
udp         UNCONN        0             0                                           [::]:5353                        [::]:*           users:(("avahi-daemon",pid=1086,fd=13))          
tcp         LISTEN        0             511                                    127.0.0.1:46177                    0.0.0.0:*           users:(("code",pid=319494,fd=71))                
tcp         LISTEN        0             511                                    127.0.0.1:46695                    0.0.0.0:*           users:(("code",pid=319494,fd=114))               
tcp         LISTEN        0             511                                    127.0.0.1:22236                    0.0.0.0:*           users:(("code",pid=319494,fd=82))                
tcp         LISTEN        0             128                                    127.0.0.1:5037                     0.0.0.0:*           users:(("adb",pid=257845,fd=11))                 
tcp         LISTEN        0             4096                                     0.0.0.0:38333                    0.0.0.0:*           users:(("docker-proxy",pid=356130,fd=7))         
tcp         LISTEN        0             4096                                     0.0.0.0:38100                    0.0.0.0:*           users:(("docker-proxy",pid=3624,fd=7))           
tcp         LISTEN        0             4096                               127.0.0.53%lo:53                       0.0.0.0:*           users:(("systemd-resolve",pid=918,fd=14))        
tcp         LISTEN        0             4096                               100.84.158.99:51208                    0.0.0.0:*           users:(("tailscaled",pid=1349,fd=22))            
tcp         LISTEN        0             511                                    127.0.0.1:18792                    0.0.0.0:*           users:(("clawdbot-gatewa",pid=1488,fd=31))       
tcp         LISTEN        0             511                                    127.0.0.1:18789                    0.0.0.0:*           users:(("clawdbot-gatewa",pid=1488,fd=21))       
tcp         LISTEN        0             511                                    127.0.0.1:18791                    0.0.0.0:*           users:(("clawdbot-gatewa",pid=1488,fd=30))       
tcp         LISTEN        0             4096                                   127.0.0.1:35753                    0.0.0.0:*           users:(("ckg_server",pid=320240,fd=7))           
tcp         LISTEN        0             4096                                     0.0.0.0:33333                    0.0.0.0:*           users:(("docker-proxy",pid=356553,fd=7))         
tcp         LISTEN        0             4096                                     0.0.0.0:33100                    0.0.0.0:*           users:(("docker-proxy",pid=3566,fd=7))           
tcp         LISTEN        0             128                                    127.0.0.1:631                      0.0.0.0:*           users:(("cupsd",pid=163606,fd=7))                
tcp         LISTEN        0             511                                        [::1]:18789                       [::]:*           users:(("clawdbot-gatewa",pid=1488,fd=23))       
tcp         LISTEN        0             4096                 [fd7a:115c:a1e0::4001:9e95]:62330                       [::]:*           users:(("tailscaled",pid=1349,fd=23))            
tcp         LISTEN        0             128                                        [::1]:631                         [::]:*           users:(("cupsd",pid=163606,fd=6))                
tcp         LISTEN        0             4096                                        [::]:38333                       [::]:*           users:(("docker-proxy",pid=356137,fd=7))         
tcp         LISTEN        0             4096                                        [::]:38100                       [::]:*           users:(("docker-proxy",pid=3631,fd=7))           
tcp         LISTEN        0             4096                                        [::]:33333                       [::]:*           users:(("docker-proxy",pid=356559,fd=7))         
tcp         LISTEN        0             4096                                        [::]:33100                       [::]:*           users:(("docker-proxy",pid=3575,fd=7))           
Status: active
Logging: on (medium)
Default: deny (incoming), allow (outgoing), deny (routed)
New profiles: skip

To                         Action      From
--                         ------      ----
Anywhere on lo             ALLOW IN    Anywhere                  
Anywhere (v6) on lo        ALLOW IN    Anywhere (v6)             

Chain INPUT (policy DROP 32731 packets, 14M bytes)
 pkts bytes target     prot opt in     out     source               destination         
 293K  220M ts-input   all  --  *      *       0.0.0.0/0            0.0.0.0/0           
 271K  218M ufw-before-logging-input  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
 271K  218M ufw-before-input  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
39824   14M ufw-after-input  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
32731   14M ufw-after-logging-input  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
32731   14M ufw-reject-input  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
32731   14M ufw-track-input  all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain FORWARD (policy DROP 0 packets, 0 bytes)
 pkts bytes target     prot opt in     out     source               destination         
97201   38M DOCKER-USER  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
97201   38M DOCKER-FORWARD  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
   31  3557 ts-forward  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
    7   589 ufw-before-logging-forward  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
    7   589 ufw-before-forward  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
    0     0 ufw-after-forward  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
    0     0 ufw-after-logging-forward  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
    0     0 ufw-reject-forward  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
    0     0 ufw-track-forward  all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain OUTPUT (policy ACCEPT 338 packets, 15944 bytes)
 pkts bytes target     prot opt in     out     source               destination         
 234K  130M ufw-before-logging-output  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
 234K  130M ufw-before-output  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
71181 5784K ufw-after-output  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
71181 5784K ufw-after-logging-output  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
71181 5784K ufw-reject-output  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
71181 5784K ufw-track-output  all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain DOCKER (7 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 ACCEPT     tcp  --  !br-ed51d4f8c484 br-ed51d4f8c484  0.0.0.0/0            172.22.0.3           tcp dpt:3000
    0     0 ACCEPT     tcp  --  !br-ed51d4f8c484 br-ed51d4f8c484  0.0.0.0/0            172.22.0.2           tcp dpt:8000
    0     0 ACCEPT     tcp  --  !br-27f6323121a4 br-27f6323121a4  0.0.0.0/0            172.19.0.3           tcp dpt:8000
    0     0 ACCEPT     tcp  --  !br-27f6323121a4 br-27f6323121a4  0.0.0.0/0            172.19.0.2           tcp dpt:3000
    0     0 DROP       all  --  !br-27f6323121a4 br-27f6323121a4  0.0.0.0/0            0.0.0.0/0           
    0     0 DROP       all  --  !br-4cec80a6696d br-4cec80a6696d  0.0.0.0/0            0.0.0.0/0           
    0     0 DROP       all  --  !br-7a931e4c06e9 br-7a931e4c06e9  0.0.0.0/0            0.0.0.0/0           
    0     0 DROP       all  --  !br-82145f6fa750 br-82145f6fa750  0.0.0.0/0            0.0.0.0/0           
    0     0 DROP       all  --  !br-978fc03c515c br-978fc03c515c  0.0.0.0/0            0.0.0.0/0           
    0     0 DROP       all  --  !docker0 docker0  0.0.0.0/0            0.0.0.0/0           
    0     0 DROP       all  --  !br-ed51d4f8c484 br-ed51d4f8c484  0.0.0.0/0            0.0.0.0/0           

Chain DOCKER-BRIDGE (1 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 DOCKER     all  --  *      br-27f6323121a4  0.0.0.0/0            0.0.0.0/0           
    0     0 DOCKER     all  --  *      br-4cec80a6696d  0.0.0.0/0            0.0.0.0/0           
    0     0 DOCKER     all  --  *      br-7a931e4c06e9  0.0.0.0/0            0.0.0.0/0           
    0     0 DOCKER     all  --  *      br-82145f6fa750  0.0.0.0/0            0.0.0.0/0           
    0     0 DOCKER     all  --  *      br-978fc03c515c  0.0.0.0/0            0.0.0.0/0           
    0     0 DOCKER     all  --  *      docker0  0.0.0.0/0            0.0.0.0/0           
    0     0 DOCKER     all  --  *      br-ed51d4f8c484  0.0.0.0/0            0.0.0.0/0           

Chain DOCKER-CT (1 references)
 pkts bytes target     prot opt in     out     source               destination         
11472 4095K ACCEPT     all  --  *      br-27f6323121a4  0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED
    0     0 ACCEPT     all  --  *      br-4cec80a6696d  0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED
    0     0 ACCEPT     all  --  *      br-7a931e4c06e9  0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED
    0     0 ACCEPT     all  --  *      br-82145f6fa750  0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED
    0     0 ACCEPT     all  --  *      br-978fc03c515c  0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED
    0     0 ACCEPT     all  --  *      docker0  0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED
 1283  501K ACCEPT     all  --  *      br-ed51d4f8c484  0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED

Chain DOCKER-FORWARD (1 references)
 pkts bytes target     prot opt in     out     source               destination         
97201   38M DOCKER-CT  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
54919 9137K DOCKER-INTERNAL  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
54919 9137K DOCKER-BRIDGE  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
16545 1162K ACCEPT     all  --  br-27f6323121a4 *       0.0.0.0/0            0.0.0.0/0           
    0     0 ACCEPT     all  --  br-4cec80a6696d *       0.0.0.0/0            0.0.0.0/0           
    0     0 ACCEPT     all  --  br-7a931e4c06e9 *       0.0.0.0/0            0.0.0.0/0           
    0     0 ACCEPT     all  --  br-82145f6fa750 *       0.0.0.0/0            0.0.0.0/0           
    0     0 ACCEPT     all  --  br-978fc03c515c *       0.0.0.0/0            0.0.0.0/0           
    0     0 ACCEPT     all  --  docker0 *       0.0.0.0/0            0.0.0.0/0           
 2378  591K ACCEPT     all  --  br-ed51d4f8c484 *       0.0.0.0/0            0.0.0.0/0           

Chain DOCKER-INTERNAL (1 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain DOCKER-USER (1 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ts-forward (1 references)
 pkts bytes target     prot opt in     out     source               destination         
   24  2968 MARK       all  --  tailscale0 *       0.0.0.0/0            0.0.0.0/0            MARK xset 0x40000/0xff0000
   24  2968 ACCEPT     all  --  *      *       0.0.0.0/0            0.0.0.0/0            mark match 0x40000/0xff0000
    0     0 DROP       all  --  *      tailscale0  100.64.0.0/10        0.0.0.0/0           
    0     0 ACCEPT     all  --  *      tailscale0  0.0.0.0/0            0.0.0.0/0           

Chain ts-input (1 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 ACCEPT     all  --  lo     *       100.84.158.99        0.0.0.0/0           
    0     0 RETURN     all  --  !tailscale0 *       100.115.92.0/23      0.0.0.0/0           
    0     0 DROP       all  --  !tailscale0 *       100.64.0.0/10        0.0.0.0/0           
  470  118K ACCEPT     all  --  tailscale0 *       0.0.0.0/0            0.0.0.0/0           
21857 1970K ACCEPT     udp  --  *      *       0.0.0.0/0            0.0.0.0/0            udp dpt:41641

Chain ufw-after-forward (1 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-after-input (1 references)
 pkts bytes target     prot opt in     out     source               destination         
 1497  118K ufw-skip-to-policy-input  udp  --  *      *       0.0.0.0/0            0.0.0.0/0            udp dpt:137
  295 68275 ufw-skip-to-policy-input  udp  --  *      *       0.0.0.0/0            0.0.0.0/0            udp dpt:138
    0     0 ufw-skip-to-policy-input  tcp  --  *      *       0.0.0.0/0            0.0.0.0/0            tcp dpt:139
    0     0 ufw-skip-to-policy-input  tcp  --  *      *       0.0.0.0/0            0.0.0.0/0            tcp dpt:445
  103 41450 ufw-skip-to-policy-input  udp  --  *      *       0.0.0.0/0            0.0.0.0/0            udp dpt:67
    0     0 ufw-skip-to-policy-input  udp  --  *      *       0.0.0.0/0            0.0.0.0/0            udp dpt:68
 5198  366K ufw-skip-to-policy-input  all  --  *      *       0.0.0.0/0            0.0.0.0/0            ADDRTYPE match dst-type BROADCAST

Chain ufw-after-logging-forward (1 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 LOG        all  --  *      *       0.0.0.0/0            0.0.0.0/0            limit: avg 3/min burst 10 LOG flags 0 level 4 prefix "[UFW BLOCK] "

Chain ufw-after-logging-input (1 references)
 pkts bytes target     prot opt in     out     source               destination         
 2568 1126K LOG        all  --  *      *       0.0.0.0/0            0.0.0.0/0            limit: avg 3/min burst 10 LOG flags 0 level 4 prefix "[UFW BLOCK] "

Chain ufw-after-logging-output (1 references)
 pkts bytes target     prot opt in     out     source               destination         
 2569  171K LOG        all  --  *      *       0.0.0.0/0            0.0.0.0/0            limit: avg 3/min burst 10 LOG flags 0 level 4 prefix "[UFW ALLOW] "

Chain ufw-after-output (1 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-before-forward (1 references)
 pkts bytes target     prot opt in     out     source               destination         
    7   589 ACCEPT     all  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED
    0     0 ACCEPT     icmp --  *      *       0.0.0.0/0            0.0.0.0/0            icmptype 3
    0     0 ACCEPT     icmp --  *      *       0.0.0.0/0            0.0.0.0/0            icmptype 11
    0     0 ACCEPT     icmp --  *      *       0.0.0.0/0            0.0.0.0/0            icmptype 12
    0     0 ACCEPT     icmp --  *      *       0.0.0.0/0            0.0.0.0/0            icmptype 8
    0     0 ufw-user-forward  all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain ufw-before-input (1 references)
 pkts bytes target     prot opt in     out     source               destination         
36949 8072K ACCEPT     all  --  lo     *       0.0.0.0/0            0.0.0.0/0           
 165K  182M ACCEPT     all  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED
   38  3386 ufw-logging-deny  all  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate INVALID
   38  3386 DROP       all  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate INVALID
    0     0 ACCEPT     icmp --  *      *       0.0.0.0/0            0.0.0.0/0            icmptype 3
    0     0 ACCEPT     icmp --  *      *       0.0.0.0/0            0.0.0.0/0            icmptype 11
    0     0 ACCEPT     icmp --  *      *       0.0.0.0/0            0.0.0.0/0            icmptype 12
    3   104 ACCEPT     icmp --  *      *       0.0.0.0/0            0.0.0.0/0            icmptype 8
    0     0 ACCEPT     udp  --  *      *       0.0.0.0/0            0.0.0.0/0            udp spt:67 dpt:68
69107   28M ufw-not-local  all  --  *      *       0.0.0.0/0            0.0.0.0/0           
25841   13M ACCEPT     udp  --  *      *       0.0.0.0/0            224.0.0.251          udp dpt:5353
 3442  641K ACCEPT     udp  --  *      *       0.0.0.0/0            239.255.255.250      udp dpt:1900
39824   14M ufw-user-input  all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain ufw-before-logging-forward (1 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 LOG        all  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate NEW limit: avg 3/min burst 10 LOG flags 0 level 4 prefix "[UFW AUDIT] "

Chain ufw-before-logging-input (1 references)
 pkts bytes target     prot opt in     out     source               destination         
 2569  710K LOG        all  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate NEW limit: avg 3/min burst 10 LOG flags 0 level 4 prefix "[UFW AUDIT] "

Chain ufw-before-logging-output (1 references)
 pkts bytes target     prot opt in     out     source               destination         
 2569  142K LOG        all  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate NEW limit: avg 3/min burst 10 LOG flags 0 level 4 prefix "[UFW AUDIT] "

Chain ufw-before-output (1 references)
 pkts bytes target     prot opt in     out     source               destination         
42477 8912K ACCEPT     all  --  *      lo      0.0.0.0/0            0.0.0.0/0           
 121K  115M ACCEPT     all  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate RELATED,ESTABLISHED
71181 5784K ufw-user-output  all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain ufw-logging-allow (0 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 LOG        all  --  *      *       0.0.0.0/0            0.0.0.0/0            limit: avg 3/min burst 10 LOG flags 0 level 4 prefix "[UFW ALLOW] "

Chain ufw-logging-deny (2 references)
 pkts bytes target     prot opt in     out     source               destination         
   23  1939 LOG        all  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate INVALID limit: avg 3/min burst 10 LOG flags 0 level 4 prefix "[UFW AUDIT INVALID] "
   23  1939 LOG        all  --  *      *       0.0.0.0/0            0.0.0.0/0            limit: avg 3/min burst 10 LOG flags 0 level 4 prefix "[UFW BLOCK] "

Chain ufw-not-local (1 references)
 pkts bytes target     prot opt in     out     source               destination         
32731   14M RETURN     all  --  *      *       0.0.0.0/0            0.0.0.0/0            ADDRTYPE match dst-type LOCAL
29283   13M RETURN     all  --  *      *       0.0.0.0/0            0.0.0.0/0            ADDRTYPE match dst-type MULTICAST
 7093  593K RETURN     all  --  *      *       0.0.0.0/0            0.0.0.0/0            ADDRTYPE match dst-type BROADCAST
    0     0 ufw-logging-deny  all  --  *      *       0.0.0.0/0            0.0.0.0/0            limit: avg 3/min burst 10
    0     0 DROP       all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain ufw-reject-forward (1 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-reject-input (1 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-reject-output (1 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-skip-to-policy-forward (0 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 DROP       all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain ufw-skip-to-policy-input (7 references)
 pkts bytes target     prot opt in     out     source               destination         
 7093  593K DROP       all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain ufw-skip-to-policy-output (0 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 ACCEPT     all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain ufw-track-forward (1 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-track-input (1 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-track-output (1 references)
 pkts bytes target     prot opt in     out     source               destination         
 3117  187K ACCEPT     tcp  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate NEW
67726 5581K ACCEPT     udp  --  *      *       0.0.0.0/0            0.0.0.0/0            ctstate NEW

Chain ufw-user-forward (1 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-user-input (1 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 ACCEPT     all  --  lo     *       0.0.0.0/0            0.0.0.0/0           

Chain ufw-user-limit (0 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 LOG        all  --  *      *       0.0.0.0/0            0.0.0.0/0            limit: avg 3/min burst 5 LOG flags 0 level 4 prefix "[UFW LIMIT BLOCK] "
    0     0 REJECT     all  --  *      *       0.0.0.0/0            0.0.0.0/0            reject-with icmp-port-unreachable

Chain ufw-user-limit-accept (0 references)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 ACCEPT     all  --  *      *       0.0.0.0/0            0.0.0.0/0           

Chain ufw-user-logging-forward (0 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-user-logging-input (0 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-user-logging-output (0 references)
 pkts bytes target     prot opt in     out     source               destination         

Chain ufw-user-output (1 references)
 pkts bytes target     prot opt in     out     source               destination         
➜  ~ 

