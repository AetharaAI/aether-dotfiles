  ~ time ssh -vvv ubuntu@100.87.16.38 exit
time ssh -vvv ubuntu@51.81.153.226 exit
OpenSSH_8.9p1 Ubuntu-3ubuntu0.13, OpenSSL 3.0.2 15 Mar 2022
debug1: Reading configuration data /home/cory/.ssh/config
debug1: Reading configuration data /etc/ssh/ssh_config
debug1: /etc/ssh/ssh_config line 19: include /etc/ssh/ssh_config.d/*.conf matched no files
debug1: /etc/ssh/ssh_config line 21: Applying options for *
debug2: resolve_canonicalize: hostname 100.87.16.38 is address
debug3: expanded UserKnownHostsFile '~/.ssh/known_hosts' -> '/home/cory/.ssh/known_hosts'
debug3: expanded UserKnownHostsFile '~/.ssh/known_hosts2' -> '/home/cory/.ssh/known_hosts2'
debug3: ssh_connect_direct: entering
debug1: Connecting to 100.87.16.38 [100.87.16.38] port 22.
debug3: set_sock_tos: set socket 3 IP_TOS 0x10
debug1: Connection established.
debug1: identity file /home/cory/.ssh/id_rsa type 0
debug1: identity file /home/cory/.ssh/id_rsa-cert type -1
debug1: identity file /home/cory/.ssh/id_ecdsa type -1
debug1: identity file /home/cory/.ssh/id_ecdsa-cert type -1
debug1: identity file /home/cory/.ssh/id_ecdsa_sk type -1
debug1: identity file /home/cory/.ssh/id_ecdsa_sk-cert type -1
debug1: identity file /home/cory/.ssh/id_ed25519 type 3
debug1: identity file /home/cory/.ssh/id_ed25519-cert type -1
debug1: identity file /home/cory/.ssh/id_ed25519_sk type -1
debug1: identity file /home/cory/.ssh/id_ed25519_sk-cert type -1
debug1: identity file /home/cory/.ssh/id_xmss type -1
debug1: identity file /home/cory/.ssh/id_xmss-cert type -1
debug1: identity file /home/cory/.ssh/id_dsa type -1
debug1: identity file /home/cory/.ssh/id_dsa-cert type -1
debug1: Local version string SSH-2.0-OpenSSH_8.9p1 Ubuntu-3ubuntu0.13
debug1: Remote protocol version 2.0, remote software version OpenSSH_9.6p1 Ubuntu-3ubuntu13.15
debug1: compat_banner: match: OpenSSH_9.6p1 Ubuntu-3ubuntu13.15 pat OpenSSH* compat 0x04000000
debug2: fd 3 setting O_NONBLOCK
debug1: Authenticating to 100.87.16.38:22 as 'ubuntu'
debug3: record_hostkey: found key type ED25519 in file /home/cory/.ssh/known_hosts:33
debug3: load_hostkeys_file: loaded 1 keys from 100.87.16.38
debug1: load_hostkeys: fopen /home/cory/.ssh/known_hosts2: No such file or directory
debug1: load_hostkeys: fopen /etc/ssh/ssh_known_hosts: No such file or directory
debug1: load_hostkeys: fopen /etc/ssh/ssh_known_hosts2: No such file or directory
debug3: order_hostkeyalgs: have matching best-preference key type ssh-ed25519-cert-v01@openssh.com, using HostkeyAlgorithms verbatim
debug3: send packet: type 20
debug1: SSH2_MSG_KEXINIT sent
debug3: receive packet: type 20
debug1: SSH2_MSG_KEXINIT received
debug2: local client KEXINIT proposal
debug2: KEX algorithms: curve25519-sha256,curve25519-sha256@libssh.org,ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,sntrup761x25519-sha512@openssh.com,diffie-hellman-group-exchange-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,diffie-hellman-group14-sha256,ext-info-c,kex-strict-c-v00@openssh.com
debug2: host key algorithms: ssh-ed25519-cert-v01@openssh.com,ecdsa-sha2-nistp256-cert-v01@openssh.com,ecdsa-sha2-nistp384-cert-v01@openssh.com,ecdsa-sha2-nistp521-cert-v01@openssh.com,sk-ssh-ed25519-cert-v01@openssh.com,sk-ecdsa-sha2-nistp256-cert-v01@openssh.com,rsa-sha2-512-cert-v01@openssh.com,rsa-sha2-256-cert-v01@openssh.com,ssh-ed25519,ecdsa-sha2-nistp256,ecdsa-sha2-nistp384,ecdsa-sha2-nistp521,sk-ssh-ed25519@openssh.com,sk-ecdsa-sha2-nistp256@openssh.com,rsa-sha2-512,rsa-sha2-256
debug2: ciphers ctos: chacha20-poly1305@openssh.com,aes128-ctr,aes192-ctr,aes256-ctr,aes128-gcm@openssh.com,aes256-gcm@openssh.com
debug2: ciphers stoc: chacha20-poly1305@openssh.com,aes128-ctr,aes192-ctr,aes256-ctr,aes128-gcm@openssh.com,aes256-gcm@openssh.com
debug2: MACs ctos: umac-64-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com,hmac-sha1-etm@openssh.com,umac-64@openssh.com,umac-128@openssh.com,hmac-sha2-256,hmac-sha2-512,hmac-sha1
debug2: MACs stoc: umac-64-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com,hmac-sha1-etm@openssh.com,umac-64@openssh.com,umac-128@openssh.com,hmac-sha2-256,hmac-sha2-512,hmac-sha1
debug2: compression ctos: none,zlib@openssh.com,zlib
debug2: compression stoc: none,zlib@openssh.com,zlib
debug2: languages ctos: 
debug2: languages stoc: 
debug2: first_kex_follows 0 
debug2: reserved 0 
debug2: peer server KEXINIT proposal
debug2: KEX algorithms: sntrup761x25519-sha512@openssh.com,curve25519-sha256,curve25519-sha256@libssh.org,ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,diffie-hellman-group-exchange-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,diffie-hellman-group14-sha256,ext-info-s,kex-strict-s-v00@openssh.com
debug2: host key algorithms: rsa-sha2-512,rsa-sha2-256,ecdsa-sha2-nistp256,ssh-ed25519
debug2: ciphers ctos: chacha20-poly1305@openssh.com,aes128-ctr,aes192-ctr,aes256-ctr,aes128-gcm@openssh.com,aes256-gcm@openssh.com
debug2: ciphers stoc: chacha20-poly1305@openssh.com,aes128-ctr,aes192-ctr,aes256-ctr,aes128-gcm@openssh.com,aes256-gcm@openssh.com
debug2: MACs ctos: umac-64-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com,hmac-sha1-etm@openssh.com,umac-64@openssh.com,umac-128@openssh.com,hmac-sha2-256,hmac-sha2-512,hmac-sha1
debug2: MACs stoc: umac-64-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com,hmac-sha1-etm@openssh.com,umac-64@openssh.com,umac-128@openssh.com,hmac-sha2-256,hmac-sha2-512,hmac-sha1
debug2: compression ctos: none,zlib@openssh.com
debug2: compression stoc: none,zlib@openssh.com
debug2: languages ctos: 
debug2: languages stoc: 
debug2: first_kex_follows 0 
debug2: reserved 0 
debug3: kex_choose_conf: will use strict KEX ordering
debug1: kex: algorithm: curve25519-sha256
debug1: kex: host key algorithm: ssh-ed25519
debug1: kex: server->client cipher: chacha20-poly1305@openssh.com MAC: <implicit> compression: none
debug1: kex: client->server cipher: chacha20-poly1305@openssh.com MAC: <implicit> compression: none
debug3: send packet: type 30
debug1: expecting SSH2_MSG_KEX_ECDH_REPLY
debug3: receive packet: type 31
debug1: SSH2_MSG_KEX_ECDH_REPLY received
debug1: Server host key: ssh-ed25519 SHA256:ugcZ/EfaUkm1Ad18MCK2PT8YQuBLmgBT4M711DmIiQo
debug3: record_hostkey: found key type ED25519 in file /home/cory/.ssh/known_hosts:33
debug3: load_hostkeys_file: loaded 1 keys from 100.87.16.38
debug1: load_hostkeys: fopen /home/cory/.ssh/known_hosts2: No such file or directory
debug1: load_hostkeys: fopen /etc/ssh/ssh_known_hosts: No such file or directory
debug1: load_hostkeys: fopen /etc/ssh/ssh_known_hosts2: No such file or directory
debug1: Host '100.87.16.38' is known and matches the ED25519 host key.
debug1: Found key in /home/cory/.ssh/known_hosts:33
debug3: send packet: type 21
debug1: ssh_packet_send2_wrapped: resetting send seqnr 3
debug2: ssh_set_newkeys: mode 1
debug1: rekey out after 134217728 blocks
debug1: SSH2_MSG_NEWKEYS sent
debug1: expecting SSH2_MSG_NEWKEYS
debug3: receive packet: type 21
debug1: ssh_packet_read_poll2: resetting read seqnr 3
debug1: SSH2_MSG_NEWKEYS received
debug2: ssh_set_newkeys: mode 0
debug1: rekey in after 134217728 blocks
debug1: get_agent_identities: bound agent to hostkey
debug1: get_agent_identities: agent returned 4 keys
debug1: Will attempt key: /home/cory/.ssh/id_ed25519 ED25519 SHA256:RC7ms6ryQlgY4R6okl/qaZhDyDRJucXZYY+HgDZgCV0 agent
debug1: Will attempt key: /home/cory/.ssh/id_rsa RSA SHA256:UzJS3xfrenNBjXGQvHSUSxNYjwFuzM/L701fg+vFj3Q agent
debug1: Will attempt key: passportalliance@github ED25519 SHA256:diIN2CivafqT1etyO8zG9sLPQ/ecqf9L+xnfL6296oo agent
debug1: Will attempt key: fleet@aetherpro ED25519 SHA256:oLbwHp54WB+Zc0AVEmo/KkeZgozngEdFtQ0TTn9l1S4 agent
debug1: Will attempt key: /home/cory/.ssh/id_ecdsa 
debug1: Will attempt key: /home/cory/.ssh/id_ecdsa_sk 
debug1: Will attempt key: /home/cory/.ssh/id_ed25519_sk 
debug1: Will attempt key: /home/cory/.ssh/id_xmss 
debug1: Will attempt key: /home/cory/.ssh/id_dsa 
debug2: pubkey_prepare: done
debug3: send packet: type 5
debug3: receive packet: type 7
debug1: SSH2_MSG_EXT_INFO received
debug1: kex_input_ext_info: server-sig-algs=<ssh-ed25519,ecdsa-sha2-nistp256,ecdsa-sha2-nistp384,ecdsa-sha2-nistp521,sk-ssh-ed25519@openssh.com,sk-ecdsa-sha2-nistp256@openssh.com,rsa-sha2-512,rsa-sha2-256>
debug1: kex_input_ext_info: publickey-hostbound@openssh.com=<0>
debug1: kex_input_ext_info: ping@openssh.com (unrecognised)
debug3: receive packet: type 6
debug2: service_accept: ssh-userauth
debug1: SSH2_MSG_SERVICE_ACCEPT received
debug3: send packet: type 50
debug3: receive packet: type 51
debug1: Authentications that can continue: publickey
debug3: start over, passed a different list publickey
debug3: preferred gssapi-with-mic,publickey,keyboard-interactive,password
debug3: authmethod_lookup publickey
debug3: remaining preferred: keyboard-interactive,password
debug3: authmethod_is_enabled publickey
debug1: Next authentication method: publickey
debug1: Offering public key: /home/cory/.ssh/id_ed25519 ED25519 SHA256:RC7ms6ryQlgY4R6okl/qaZhDyDRJucXZYY+HgDZgCV0 agent
debug3: send packet: type 50
debug2: we sent a publickey packet, wait for reply
debug3: receive packet: type 60
debug1: Server accepts key: /home/cory/.ssh/id_ed25519 ED25519 SHA256:RC7ms6ryQlgY4R6okl/qaZhDyDRJucXZYY+HgDZgCV0 agent
debug3: sign_and_send_pubkey: using publickey-hostbound-v00@openssh.com with ED25519 SHA256:RC7ms6ryQlgY4R6okl/qaZhDyDRJucXZYY+HgDZgCV0
debug3: sign_and_send_pubkey: signing using ssh-ed25519 SHA256:RC7ms6ryQlgY4R6okl/qaZhDyDRJucXZYY+HgDZgCV0
debug3: send packet: type 50
debug3: receive packet: type 52
Authenticated to 100.87.16.38 ([100.87.16.38]:22) using "publickey".
debug1: channel 0: new [client-session]
debug3: ssh_session2_open: channel_new: 0
debug2: channel 0: send open
debug3: send packet: type 90
debug1: Requesting no-more-sessions@openssh.com
debug3: send packet: type 80
debug1: Entering interactive session.
debug1: pledge: filesystem
debug3: receive packet: type 80
debug1: client_input_global_request: rtype hostkeys-00@openssh.com want_reply 0
debug3: client_input_hostkeys: received RSA key SHA256:/lIi2KcRGkheWhzzoEqnRA/t8ocYJrzcSTR7179AhjM
debug3: client_input_hostkeys: received ECDSA key SHA256:W98/065jufpSHYebsxvyi6lHeWuL94ozK3obE9lg424
debug3: client_input_hostkeys: received ED25519 key SHA256:ugcZ/EfaUkm1Ad18MCK2PT8YQuBLmgBT4M711DmIiQo
debug1: client_input_hostkeys: searching /home/cory/.ssh/known_hosts for 100.87.16.38 / (none)
debug3: hostkeys_foreach: reading file "/home/cory/.ssh/known_hosts"
debug3: hostkeys_find: found ssh-ed25519 key under different name/addr at /home/cory/.ssh/known_hosts:16
debug3: hostkeys_find: found ssh-rsa key under different name/addr at /home/cory/.ssh/known_hosts:17
debug3: hostkeys_find: found ecdsa-sha2-nistp256 key under different name/addr at /home/cory/.ssh/known_hosts:18
debug3: hostkeys_find: found ssh-ed25519 key under different name/addr at /home/cory/.ssh/known_hosts:19
debug3: hostkeys_find: found ssh-ed25519 key at /home/cory/.ssh/known_hosts:33
debug1: client_input_hostkeys: searching /home/cory/.ssh/known_hosts2 for 100.87.16.38 / (none)
debug1: client_input_hostkeys: hostkeys file /home/cory/.ssh/known_hosts2 does not exist
debug3: client_input_hostkeys: 3 server keys: 2 new, 18446744073709551615 retained, 2 incomplete match. 0 to remove
debug1: client_input_hostkeys: host key found matching a different name/address, skipping UserKnownHostsFile update
debug3: receive packet: type 4
debug1: Remote: /home/ubuntu/.ssh/authorized_keys:1: key options: agent-forwarding port-forwarding pty user-rc x11-forwarding
debug3: receive packet: type 4
debug1: Remote: /home/ubuntu/.ssh/authorized_keys:1: key options: agent-forwarding port-forwarding pty user-rc x11-forwarding
debug3: receive packet: type 91
debug2: channel_input_open_confirmation: channel 0: callback start
debug2: fd 3 setting TCP_NODELAY
debug3: set_sock_tos: set socket 3 IP_TOS 0x08
debug2: client_session2_setup: id 0
debug1: Sending environment.
debug3: Ignored env SYSTEMD_EXEC_PID
debug3: Ignored env SSH_AUTH_SOCK
debug3: Ignored env SESSION_MANAGER
debug3: Ignored env GNOME_TERMINAL_SCREEN
debug1: channel 0: setting env LANG = "en_US.UTF-8"
debug2: channel 0: request env confirm 0
debug3: send packet: type 98
debug3: Ignored env XDG_CURRENT_DESKTOP
debug3: Ignored env QT_IM_MODULE
debug3: Ignored env GPG_AGENT_INFO
debug3: Ignored env DESKTOP_SESSION
debug3: Ignored env USER
debug3: Ignored env XDG_MENU_PREFIX
debug3: Ignored env HOME
debug3: Ignored env DBUS_SESSION_BUS_ADDRESS
debug3: Ignored env SSH_AGENT_LAUNCHER
debug3: Ignored env GTK_MODULES
debug3: Ignored env XDG_CONFIG_DIRS
debug3: Ignored env GTK_IM_MODULE
debug3: Ignored env XDG_SESSION_DESKTOP
debug3: Ignored env WINDOWPATH
debug3: Ignored env GNOME_DESKTOP_SESSION_ID
debug3: Ignored env QT_ACCESSIBILITY
debug3: Ignored env LOGNAME
debug3: Ignored env GNOME_TERMINAL_SERVICE
debug3: Ignored env VTE_VERSION
debug3: Ignored env GNOME_SHELL_SESSION_MODE
debug3: Ignored env XDG_RUNTIME_DIR
debug3: Ignored env XMODIFIERS
debug3: Ignored env PATH
debug3: Ignored env XDG_SESSION_TYPE
debug3: Ignored env SHELL
debug3: Ignored env XDG_DATA_DIRS
debug3: Ignored env USERNAME
debug3: Ignored env COLORTERM
debug3: Ignored env XAUTHORITY
debug3: Ignored env PWD
debug3: Ignored env XDG_SESSION_CLASS
debug3: Ignored env TERM
debug3: Ignored env GDMSESSION
debug3: Ignored env DISPLAY
debug3: Ignored env SHLVL
debug3: Ignored env OLDPWD
debug3: Ignored env ZSH
debug3: Ignored env ANDROID_HOME
debug3: Ignored env PAGER
debug3: Ignored env LESS
debug3: Ignored env LSCOLORS
debug3: Ignored env LS_COLORS
debug3: Ignored env LD_LIBRARY_PATH
debug3: Ignored env CUDA_HOME
debug3: Ignored env CUDA_PATH
debug3: Ignored env CUDACXX
debug3: Ignored env SDKMAN_DIR
debug3: Ignored env SDKMAN_CANDIDATES_API
debug3: Ignored env SDKMAN_BROKER_API
debug3: Ignored env SDKMAN_PLATFORM
debug3: Ignored env SDKMAN_CANDIDATES_DIR
debug3: Ignored env JAVA_HOME
debug3: Ignored env PNPM_HOME
debug3: Ignored env NVM_DIR
debug3: Ignored env NVM_CD_FLAGS
debug3: Ignored env _
debug1: Sending command: exit
debug2: channel 0: request exec confirm 1
debug3: send packet: type 98
debug2: channel_input_open_confirmation: channel 0: callback done
debug2: channel 0: open confirm rwindow 0 rmax 32768
debug2: channel 0: rcvd adjust 2097152
debug3: receive packet: type 99
debug2: channel_input_status_confirm: type 99 id 0
debug2: exec request accepted on channel 0
debug3: receive packet: type 96
debug2: channel 0: rcvd eof
debug2: channel 0: output open -> drain
debug2: channel 0: obuf empty
debug2: chan_shutdown_write: channel 0: (i0 o1 sock -1 wfd 5 efd 6 [write])
debug2: channel 0: output drain -> closed
debug3: receive packet: type 98
debug1: client_input_channel_req: channel 0 rtype exit-status reply 0
debug3: receive packet: type 98
debug1: client_input_channel_req: channel 0 rtype eow@openssh.com reply 0
debug2: channel 0: rcvd eow
debug2: chan_shutdown_read: channel 0: (i0 o3 sock -1 wfd 4 efd 6 [write])
debug2: channel 0: input open -> closed
debug3: receive packet: type 97
debug2: channel 0: rcvd close
debug3: channel 0: will not send data after close
debug2: channel 0: almost dead
debug2: channel 0: gc: notify user
debug2: channel 0: gc: user detached
debug2: channel 0: send close
debug3: send packet: type 97
debug2: channel 0: is dead
debug2: channel 0: garbage collecting
debug1: channel 0: free: client-session, nchannels 1
debug3: channel 0: status: The following connections are open:
  #0 client-session (t4 r0 i3/0 o3/0 e[write]/0 fd -1/-1/6 sock -1 cc -1 io 0x00/0x00)

debug3: send packet: type 1
Transferred: sent 2328, received 2804 bytes, in 1.3 seconds
Bytes per second: sent 1771.3, received 2133.5
debug1: Exit status 0
ssh -vvv ubuntu@100.87.16.38 exit  0.01s user 0.01s system 0% cpu 5.140 total
OpenSSH_8.9p1 Ubuntu-3ubuntu0.13, OpenSSL 3.0.2 15 Mar 2022
debug1: Reading configuration data /home/cory/.ssh/config
debug1: Reading configuration data /etc/ssh/ssh_config
debug1: /etc/ssh/ssh_config line 19: include /etc/ssh/ssh_config.d/*.conf matched no files
debug1: /etc/ssh/ssh_config line 21: Applying options for *
debug2: resolve_canonicalize: hostname 51.81.153.226 is address
debug3: expanded UserKnownHostsFile '~/.ssh/known_hosts' -> '/home/cory/.ssh/known_hosts'
debug3: expanded UserKnownHostsFile '~/.ssh/known_hosts2' -> '/home/cory/.ssh/known_hosts2'
debug3: ssh_connect_direct: entering
debug1: Connecting to 51.81.153.226 [51.81.153.226] port 22.
debug3: set_sock_tos: set socket 3 IP_TOS 0x10
➜  ~ tailscale status
100.84.158.99   roku                      celectricg25@  linux    -                                                                      
100.126.30.48   b3-16-us-east-va-1        celectricg25@  linux    -                                                                      
100.126.206.81  b3-32-flex-us-east-va-1   celectricg25@  linux    -                                                                      
100.126.30.60   c3-32-us-west-or-1        celectricg25@  linux    -                                                                      
100.127.81.53   cjlaptop                  celectricg25@  windows  offline, last seen 9d ago                                              
100.83.254.6    l4-360-us-west-or-1       celectricg25@  linux    idle, tx 25708 rx 27164                                                
100.79.252.28   l40s-180-us-west-or-1     celectricg25@  linux    -                                                                      
100.94.41.113   l40s-90-us-west-or-1      celectricg25@  linux    -                                                                      
100.87.16.38    triad-r3-64-us-west-or-1  celectricg25@  linux    active; direct [2604:2dc0:202:200::c4c]:41641, tx 5452896 rx 17762240  
➜  ~ ss -tulpn
ss -s
sudo lsof -i -P -n
Netid State  Recv-Q Send-Q               Local Address:Port   Peer Address:Port Process                                                                         
udp   UNCONN 0      0                          0.0.0.0:39693       0.0.0.0:*                                                                                    
udp   UNCONN 0      0                          0.0.0.0:41641       0.0.0.0:*                                                                                    
udp   UNCONN 0      0                    127.0.0.53%lo:53          0.0.0.0:*                                                                                    
udp   UNCONN 0      0                      224.0.0.251:5353        0.0.0.0:*     users:(("chrome",pid=153112,fd=287))                                           
udp   UNCONN 0      0                      224.0.0.251:5353        0.0.0.0:*     users:(("chrome",pid=153112,fd=238))                                           
udp   UNCONN 0      0                      224.0.0.251:5353        0.0.0.0:*     users:(("chrome",pid=153112,fd=232))                                           
udp   UNCONN 0      0                      224.0.0.251:5353        0.0.0.0:*     users:(("chrome",pid=153112,fd=225))                                           
udp   UNCONN 0      0                      224.0.0.251:5353        0.0.0.0:*     users:(("chrome",pid=153112,fd=201))                                           
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("clawdbot-gatewa",pid=1488,fd=27))                                     
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("adb",pid=257845,fd=28))                                               
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("adb",pid=257845,fd=27))                                               
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("adb",pid=257845,fd=26))                                               
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("adb",pid=257845,fd=25))                                               
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("adb",pid=257845,fd=24))                                               
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("adb",pid=257845,fd=22))                                               
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("adb",pid=257845,fd=20))                                               
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("adb",pid=257845,fd=18))                                               
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("adb",pid=257845,fd=16))                                               
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("adb",pid=257845,fd=14))                                               
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("clawdbot-gatewa",pid=1488,fd=33))                                     
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("clawdbot-gatewa",pid=1488,fd=28))                                     
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("clawdbot-gatewa",pid=1488,fd=26))                                     
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*     users:(("clawdbot-gatewa",pid=1488,fd=24))                                     
udp   UNCONN 0      0                          0.0.0.0:5353        0.0.0.0:*                                                                                    
udp   UNCONN 0      0                             [::]:41641          [::]:*                                                                                    
udp   UNCONN 0      0                                *:42140             *:*     users:(("firefox",pid=5942,fd=615))                                            
udp   UNCONN 0      0                                *:59209             *:*     users:(("firefox",pid=5942,fd=560))                                            
udp   UNCONN 0      0                             [::]:33809          [::]:*                                                                                    
udp   UNCONN 0      0                                *:5353              *:*     users:(("adb",pid=257845,fd=32))                                               
udp   UNCONN 0      0                                *:5353              *:*     users:(("adb",pid=257845,fd=31))                                               
udp   UNCONN 0      0                                *:5353              *:*     users:(("adb",pid=257845,fd=30))                                               
udp   UNCONN 0      0                                *:5353              *:*     users:(("adb",pid=257845,fd=29))                                               
udp   UNCONN 0      0                                *:5353              *:*     users:(("adb",pid=257845,fd=23))                                               
udp   UNCONN 0      0                                *:5353              *:*     users:(("adb",pid=257845,fd=21))                                               
udp   UNCONN 0      0                                *:5353              *:*     users:(("adb",pid=257845,fd=19))                                               
udp   UNCONN 0      0                                *:5353              *:*     users:(("adb",pid=257845,fd=17))                                               
udp   UNCONN 0      0                                *:5353              *:*     users:(("adb",pid=257845,fd=15))                                               
udp   UNCONN 0      0                             [::]:5353           [::]:*                                                                                    
tcp   LISTEN 0      511                      127.0.0.1:46177       0.0.0.0:*     users:(("code",pid=319494,fd=71))                                              
tcp   LISTEN 0      511                      127.0.0.1:46695       0.0.0.0:*     users:(("code",pid=319494,fd=114))                                             
tcp   LISTEN 0      511                      127.0.0.1:22236       0.0.0.0:*     users:(("code",pid=319494,fd=82))                                              
tcp   LISTEN 0      128                      127.0.0.1:5037        0.0.0.0:*     users:(("adb",pid=257845,fd=11))                                               
tcp   LISTEN 0      4096                       0.0.0.0:38333       0.0.0.0:*                                                                                    
tcp   LISTEN 0      4096                       0.0.0.0:38100       0.0.0.0:*                                                                                    
tcp   LISTEN 0      4096                 127.0.0.53%lo:53          0.0.0.0:*                                                                                    
tcp   LISTEN 0      4096                 100.84.158.99:51208       0.0.0.0:*                                                                                    
tcp   LISTEN 0      511                      127.0.0.1:18792       0.0.0.0:*     users:(("clawdbot-gatewa",pid=1488,fd=31))                                     
tcp   LISTEN 0      511                      127.0.0.1:18789       0.0.0.0:*     users:(("clawdbot-gatewa",pid=1488,fd=21))                                     
tcp   LISTEN 0      511                      127.0.0.1:18791       0.0.0.0:*     users:(("clawdbot-gatewa",pid=1488,fd=30))                                     
tcp   LISTEN 0      4096                     127.0.0.1:35753       0.0.0.0:*     users:(("ckg_server",pid=320240,fd=7))                                         
tcp   LISTEN 0      4096                       0.0.0.0:33333       0.0.0.0:*                                                                                    
tcp   LISTEN 0      4096                       0.0.0.0:33100       0.0.0.0:*                                                                                    
tcp   LISTEN 0      128                      127.0.0.1:631         0.0.0.0:*                                                                                    
tcp   LISTEN 0      511                          [::1]:18789          [::]:*     users:(("clawdbot-gatewa",pid=1488,fd=23))                                     
tcp   LISTEN 0      4096   [fd7a:115c:a1e0::4001:9e95]:62330          [::]:*                                                                                    
tcp   LISTEN 0      128                          [::1]:631            [::]:*                                                                                    
tcp   LISTEN 0      4096                          [::]:38333          [::]:*                                                                                    
tcp   LISTEN 0      4096                          [::]:38100          [::]:*                                                                                    
tcp   LISTEN 0      4096                          [::]:33333          [::]:*                                                                                    
tcp   LISTEN 0      4096                          [::]:33100          [::]:*                                                                                    
Total: 1652
TCP:   95 (estab 39, closed 34, orphaned 1, timewait 10)

Transport Total     IP        IPv6
RAW	  2         0         2        
UDP	  43        26        17       
TCP	  61        33        28       
INET	  106       59        47       
FRAG	  0         0         0        

[sudo] password for cory: 
COMMAND      PID            USER   FD   TYPE  DEVICE SIZE/OFF NODE NAME
systemd-r    918 systemd-resolve   13u  IPv4   17158      0t0  UDP 127.0.0.53:53 
systemd-r    918 systemd-resolve   14u  IPv4   17159      0t0  TCP 127.0.0.53:53 (LISTEN)
avahi-dae   1086           avahi   12u  IPv4    4016      0t0  UDP *:5353 
avahi-dae   1086           avahi   13u  IPv6    4017      0t0  UDP *:5353 
avahi-dae   1086           avahi   14u  IPv4    4018      0t0  UDP *:39693 
avahi-dae   1086           avahi   15u  IPv6    4019      0t0  UDP *:33809 
NetworkMa   1236            root   28u  IPv4   25614      0t0  UDP 192.168.4.56:68->192.168.4.1:67 
NetworkMa   1236            root   34u  IPv4    7803      0t0  UDP 192.168.4.27:68->192.168.4.1:67 
tailscale   1349            root   17u  IPv6 1185751      0t0  UDP *:41641 
tailscale   1349            root   18u  IPv4 1185752      0t0  UDP *:41641 
tailscale   1349            root   19u  IPv6 1141667      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:43658->[2607:f740:14::40c]:443 (ESTABLISHED)
tailscale   1349            root   20u  IPv6   20043      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:42408->[2606:b740:49::109]:443 (ESTABLISHED)
tailscale   1349            root   21u  IPv4   15348      0t0  TCP 192.168.4.27:43872->209.177.158.15:443 (ESTABLISHED)
tailscale   1349            root   22u  IPv4   21774      0t0  TCP 100.84.158.99:51208 (LISTEN)
tailscale   1349            root   23u  IPv6   21776      0t0  TCP [fd7a:115c:a1e0::4001:9e95]:62330 (LISTEN)
tailscale   1349            root   24u  IPv6   37287      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:60348->[2606:b740:1:20::102]:443 (ESTABLISHED)
clawdbot-   1488            cory   21u  IPv4   28679      0t0  TCP 127.0.0.1:18789 (LISTEN)
clawdbot-   1488            cory   23u  IPv6   28680      0t0  TCP [::1]:18789 (LISTEN)
clawdbot-   1488            cory   24u  IPv4   28695      0t0  UDP *:5353 
clawdbot-   1488            cory   25u  IPv6 1250373      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:36870->[2001:67c:4e8:f004::9]:443 (ESTABLISHED)
clawdbot-   1488            cory   26u  IPv4   28696      0t0  UDP *:5353 
clawdbot-   1488            cory   27u  IPv4 1202272      0t0  UDP *:5353 
clawdbot-   1488            cory   28u  IPv4   28697      0t0  UDP *:5353 
clawdbot-   1488            cory   29u  IPv6  380125      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:52628->[2a03:2880:f275:1c7:face:b00c:0:167]:443 (ESTABLISHED)
clawdbot-   1488            cory   30u  IPv4   28688      0t0  TCP 127.0.0.1:18791 (LISTEN)
clawdbot-   1488            cory   31u  IPv4   28689      0t0  TCP 127.0.0.1:18792 (LISTEN)
clawdbot-   1488            cory   33u  IPv4   28698      0t0  UDP *:5353 
docker-pr   3566            root    7u  IPv4   27699      0t0  TCP *:33100 (LISTEN)
docker-pr   3575            root    7u  IPv6   27700      0t0  TCP *:33100 (LISTEN)
docker-pr   3624            root    7u  IPv4   21957      0t0  TCP *:38100 (LISTEN)
docker-pr   3631            root    7u  IPv6   21958      0t0  TCP *:38100 (LISTEN)
firefox     5942            cory   93u  IPv4 1205497      0t0  TCP 192.168.4.27:54054->108.159.227.42:443 (ESTABLISHED)
firefox     5942            cory  542u  IPv4 1200698      0t0  TCP 192.168.4.27:40040->18.97.36.79:443 (ESTABLISHED)
firefox     5942            cory  560u  IPv6 1248624      0t0  UDP *:59209 
firefox     5942            cory  568u  IPv4  752185      0t0  TCP 192.168.4.27:41160->15.204.78.99:443 (ESTABLISHED)
firefox     5942            cory  579u  IPv6 1248765      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:50708->[2a06:98c1:3108::ac40:94eb]:443 (ESTABLISHED)
firefox     5942            cory  593u  IPv6 1207482      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:42106->[2a06:98c1:3108::ac40:94eb]:443 (ESTABLISHED)
firefox     5942            cory  601u  IPv6 1192808      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:58128->[2a06:98c1:3108::ac40:94eb]:443 (ESTABLISHED)
firefox     5942            cory  612u  IPv4 1182955      0t0  TCP 192.168.4.27:39686->34.107.243.93:443 (ESTABLISHED)
firefox     5942            cory  615u  IPv6 1230686      0t0  UDP *:42140 
firefox     5942            cory  616u  IPv6 1246853      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:50720->[2a06:98c1:3108::ac40:94eb]:443 (ESTABLISHED)
firefox     5942            cory  617u  IPv6 1229935      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:33368->[2a06:98c1:3108::ac40:94eb]:443 (ESTABLISHED)
firefox     5942            cory  626u  IPv6 1191765      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:48948->[2a06:98c1:3108::ac40:94eb]:443 (ESTABLISHED)
firefox     5942            cory  634u  IPv4 1235178      0t0  TCP 192.168.4.27:41636->15.204.78.99:443 (ESTABLISHED)
firefox     5942            cory  673u  IPv4 1228267      0t0  TCP 192.168.4.27:45764->54.196.188.214:443 (ESTABLISHED)
chrome    153112            cory  201u  IPv4 1197440      0t0  UDP 224.0.0.251:5353 
chrome    153112            cory  225u  IPv4 1197442      0t0  UDP 224.0.0.251:5353 
chrome    153112            cory  232u  IPv4 1197444      0t0  UDP 224.0.0.251:5353 
chrome    153112            cory  238u  IPv4 1197446      0t0  UDP 224.0.0.251:5353 
chrome    153112            cory  287u  IPv4 1197450      0t0  UDP 224.0.0.251:5353 
chrome    153158            cory   19u  IPv6 1196541      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:46120->[2607:f8b0:4001:c62::bc]:5228 (ESTABLISHED)
chrome    153158            cory   21u  IPv4 1205301      0t0  TCP 192.168.4.27:44874->40.160.11.67:443 (ESTABLISHED)
chrome    153158            cory   29u  IPv6 1198810      0t0  TCP [::1]:51226->[::1]:38333 (ESTABLISHED)
chrome    153158            cory   31u  IPv6 1216507      0t0  TCP 192.168.4.27:34434->162.247.243.30:443 (ESTABLISHED)
chrome    153158            cory   33u  IPv6 1248885      0t0  TCP [::1]:45138->[::1]:38333 (ESTABLISHED)
chrome    153158            cory   36u  IPv6 1242049      0t0  TCP [::1]:49910->[::1]:38333 (ESTABLISHED)
chrome    153158            cory   38u  IPv6 1202913      0t0  UDP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:59764->[2607:f8b0:4009:80f::2003]:443 
chrome    153158            cory   59u  IPv4  649502      0t0  TCP 192.168.4.27:54714->40.160.11.67:443 (ESTABLISHED)
chrome    153158            cory  117u  IPv6  644873      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:39766->[2600:9000:24f4:5000:14:e419:a480:93a1]:443 (ESTABLISHED)
cupsd     163606            root    6u  IPv6  694663      0t0  TCP [::1]:631 (LISTEN)
cupsd     163606            root    7u  IPv4  694664      0t0  TCP 127.0.0.1:631 (LISTEN)
ssh       182895            cory    3u  IPv4  776433      0t0  TCP 100.84.158.99:51824->100.83.254.6:22 (ESTABLISHED)
adb       257845            cory   11u  IPv4  891483      0t0  TCP 127.0.0.1:5037 (LISTEN)
adb       257845            cory   14u  IPv4  891500      0t0  UDP *:5353 
adb       257845            cory   15u  IPv6  891501      0t0  UDP *:5353 
adb       257845            cory   16u  IPv4  891502      0t0  UDP *:5353 
adb       257845            cory   17u  IPv6  891503      0t0  UDP *:5353 
adb       257845            cory   18u  IPv4  891504      0t0  UDP *:5353 
adb       257845            cory   19u  IPv6  891505      0t0  UDP *:5353 
adb       257845            cory   20u  IPv4  891506      0t0  UDP *:5353 
adb       257845            cory   21u  IPv6  891507      0t0  UDP *:5353 
adb       257845            cory   22u  IPv4  891508      0t0  UDP *:5353 
adb       257845            cory   23u  IPv6  891509      0t0  UDP *:5353 
adb       257845            cory   24u  IPv4  891510      0t0  UDP *:5353 
adb       257845            cory   25u  IPv4  891511      0t0  UDP *:5353 
adb       257845            cory   26u  IPv4  891512      0t0  UDP *:5353 
adb       257845            cory   27u  IPv4  891513      0t0  UDP *:5353 
adb       257845            cory   28u  IPv4  891514      0t0  UDP *:5353 
adb       257845            cory   29u  IPv6  891515      0t0  UDP *:5353 
adb       257845            cory   30u  IPv6  891516      0t0  UDP *:5353 
adb       257845            cory   31u  IPv6  891517      0t0  UDP *:5353 
adb       257845            cory   32u  IPv6  891518      0t0  UDP *:5353 
code      319177            cory   21u  IPv6 1247428      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:36416->[2603:1061:14:b8::1]:443 (ESTABLISHED)
code      319494            cory   71u  IPv4 1068618      0t0  TCP 127.0.0.1:46177 (LISTEN)
code      319494            cory   82u  IPv4 1051501      0t0  TCP 127.0.0.1:22236 (LISTEN)
code      319494            cory  114u  IPv4 1051502      0t0  TCP 127.0.0.1:46695 (LISTEN)
codex     319906            cory   30u  IPv6 1089257      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:46342->[2a06:98c1:310b::ac40:9bd1]:443 (ESTABLISHED)
codex     319906            cory   32u  IPv6 1093174      0t0  TCP [2001:1960:2806:2a44:28b6:8bc1:d810:8340]:45164->[2a06:98c1:3100::6812:202f]:443 (ESTABLISHED)
ckg_serve 320240            cory    7u  IPv4 1079328      0t0  TCP 127.0.0.1:35753 (LISTEN)
ckg_serve 320240            cory   17u  IPv4 1077498      0t0  TCP 127.0.0.1:35753->127.0.0.1:49604 (ESTABLISHED)
ai-agent  320241            cory   67u  IPv4 1067783      0t0  TCP 127.0.0.1:49604->127.0.0.1:35753 (ESTABLISHED)
docker-pr 356130            root    7u  IPv4 1197357      0t0  TCP *:38333 (LISTEN)
docker-pr 356137            root    3u  IPv6 1228536      0t0  TCP [::1]:38333->[::1]:45138 (ESTABLISHED)
docker-pr 356137            root    4u  IPv4 1228538      0t0  TCP 172.22.0.1:59894->172.22.0.2:8000 (ESTABLISHED)
docker-pr 356137            root    7u  IPv6 1197358      0t0  TCP *:38333 (LISTEN)
docker-pr 356137            root    8u  IPv6 1196593      0t0  TCP [::1]:38333->[::1]:51226 (ESTABLISHED)
docker-pr 356137            root    9u  IPv4 1196595      0t0  TCP 172.22.0.1:43858->172.22.0.2:8000 (ESTABLISHED)
docker-pr 356137            root   20u  IPv6 1228541      0t0  TCP [::1]:38333->[::1]:49910 (ESTABLISHED)
docker-pr 356137            root   21u  IPv4 1230773      0t0  TCP 172.22.0.1:37390->172.22.0.2:8000 (ESTABLISHED)
docker-pr 356553            root    7u  IPv4 1203395      0t0  TCP *:33333 (LISTEN)
docker-pr 356559            root    7u  IPv6 1203396      0t0  TCP *:33333 (LISTEN)
ssh       360605            cory    3u  IPv4 1226670      0t0  TCP 100.84.158.99:57222->100.79.252.28:22 (ESTABLISHED)
ssh       361103            cory    3u  IPv4 1231027      0t0  TCP 100.84.158.99:45928->100.94.41.113:22 (ESTABLISHED)
ssh       362709            cory    3u  IPv4 1235307      0t0  TCP 192.168.4.27:45162->15.204.77.131:22 (ESTABLISHED)
ssh       365930            cory    3u  IPv4 1244831      0t0  TCP 192.168.4.27:32838->51.81.153.226:22 (SYN_SENT)
➜  ~ 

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
➜  ~ 
